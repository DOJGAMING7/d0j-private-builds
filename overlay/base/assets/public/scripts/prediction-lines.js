export default async function predictionLines(api, log) {
  const say = msg => { try { log(String(msg)) } catch {} }
  const num = value => {
    if (value === null || value === undefined || value === '') return NaN
    const n = Number(value)
    return Number.isFinite(n) ? n : NaN
  }
  const clamp = (v, lo, hi) => Math.max(lo, Math.min(hi, v))

  const cfg = await api.getConfig().catch(() => ({}))
  const basePower = clamp(num(cfg.power) || 74, 0, 100)
  const rawSpin = num(cfg.lineSpin ?? cfg.sideSpin ?? 0)
  const normSpin = Number.isFinite(rawSpin)
    ? (Math.abs(rawSpin) > 1 ? rawSpin / 100 : rawSpin)
    : 0
  const showPockets = cfg.showPockets !== false
  const keepLines = cfg.keepLines !== false
  const tableProfile = String(cfg.tableProfile || cfg.queueTable || 'London')

  // Auto-adjust geometry comes from the table snapshot when present. If a
  // calibration rect is supplied it is also used to map into screen space.
  let table = null
  if (typeof api.getTable === 'function') {
    table = await api.getTable().catch(() => null)
  }
  if (!table && typeof api.getState === 'function') {
    const s = await api.getState().catch(() => null)
    table = s && s.table ? s.table : null
  }
  table = table || {}

  const width = num(table.width) > 0 ? num(table.width) : 600
  const height = num(table.height) > 0 ? num(table.height) : 900
  const radius = num(table.ballRadius) > 0 ? num(table.ballRadius) : 11
  const pocketRadius = num(table.pocketRadius) > 0 ? num(table.pocketRadius) : 18
  const cue = table.cue && Number.isFinite(num(table.cue.x)) && Number.isFinite(num(table.cue.y))
    ? { x: num(table.cue.x), y: num(table.cue.y) }
    : { x: 300, y: 660 }

  const balls = Array.isArray(table.balls)
    ? table.balls
      .filter(b => b && b.active !== false && Number.isFinite(num(b.x)) && Number.isFinite(num(b.y)))
      .map(b => ({
        id: String(b.id || ''),
        x: num(b.x),
        y: num(b.y),
        color: typeof b.color === 'string' ? b.color : undefined
      }))
    : []

  const pockets = Array.isArray(table.pockets)
    ? table.pockets
      .filter(p => p && Number.isFinite(num(p.x)) && Number.isFinite(num(p.y)))
      .map(p => ({ id: String(p.id || ''), x: num(p.x), y: num(p.y) }))
    : []

  const report = {
    ok: false,
    version: '3.0.0',
    balls: balls.length,
    predictions: 0,
    lines: 0,
    shots: 0,
    power: basePower,
    spin: normSpin,
    showPockets,
    tableProfile,
    calibration: null,
    targets: [],
    error: null,
    simulated: true
  }

  say(`D0J LINE TEST v3: start power=${basePower} spin=${normSpin.toFixed(2)} balls=${balls.length} pockets=${pockets.length} table=${tableProfile}`)

  if (!balls.length) {
    report.error = 'BALLS_NOT_MEASURED'
    say(`D0J LINE TEST: FAILED ${report.error}`)
    return report
  }
  if (!pockets.length) {
    report.error = 'POCKETS_NOT_MEASURED'
    say(`D0J LINE TEST: FAILED ${report.error}`)
    return report
  }

  await api.setConfig({
    showLines: true,
    keepLines: keepLines,
    powerLock: true,
    power: basePower,
    showPockets,
    tableProfile,
    lineSpin: cfg.lineSpin ?? 0,
    sideSpin: cfg.sideSpin ?? 0
  }).catch(() => {})

  const plan = typeof api.planShots === 'function'
    ? await api.planShots({ power: basePower, spin: normSpin }).catch(() => null)
    : null

  const shots = Array.isArray(plan?.plans) && plan.plans.length
    ? plan.plans
    : balls.map(b => ({ ballId: b.id, aim: { x: b.x, y: b.y }, ghost: null, pocket: null, cutDeg: 0, cueClear: false, targetClear: false }))

  const calRaw = cfg.calibration || cfg.liveCalibration || null
  let rect = null
  if (calRaw) {
    const cx = num(calRaw.x)
    const cy = num(calRaw.y)
    const cw = num(calRaw.width)
    const ch = num(calRaw.height)
    if (Number.isFinite(cx) && Number.isFinite(cy) && cw > 0 && ch > 0) {
      rect = { x: cx, y: cy, width: cw, height: ch }
      report.calibration = rect
    }
  }

  const mapPoint = point => {
    if (!rect || !point) return point ? { x: num(point.x) || 0, y: num(point.y) || 0 } : null
    return {
      x: Math.round(rect.x + ((num(point.x) || 0) / width) * rect.width),
      y: Math.round(rect.y + ((num(point.y) || 0) / height) * rect.height)
    }
  }

  try {
    const lines = []

    for (let i = 0; i < shots.length; i++) {
      const shot = shots[i]
      const ball = balls.find(b => String(b.id) === String(shot.ballId)) || null
      const ghost = shot.ghost || shot.aim || (ball ? { x: ball.x, y: ball.y } : null)
      const pocket = shot.pocket || null
      if (!ghost || !ball) throw new Error(`missing geometry for ball ${shot.ballId}`)

      // Auto-adjust pocket choice: planShots already selected the best pocket;
      // fall back to nearest geometrically valid pocket if plan data is absent.
      const targetPocket = pocket || pockets.slice().sort((a, b) => {
        const da = Math.hypot(a.x - ball.x, a.y - ball.y)
        const db = Math.hypot(b.x - ball.x, b.y - ball.y)
        return da - db
      })[0]

      const cueDist = Math.hypot(ghost.x - cue.x, ghost.y - cue.y)
      const cutDeg = clamp(num(shot.cutDeg) || 0, 0, 90)
      const tableDiag = Math.hypot(width, height)

      // Auto-adjust power: shorter/thinner shots get less power; long straight
      // shots get a small boost. Always clamped to a safe local range.
      const shotPower = clamp(Math.round(basePower - cutDeg * 0.35
        - (cueDist / tableDiag) * 10 + 6), 25, 100)

      // Auto-adjust spin: follow the cut side, preserving the configured base.
      const cx = ghost.x - cue.x
      const cy = ghost.y - cue.y
      const px = targetPocket.x - ball.x
      const py = targetPocket.y - ball.y
      const cross = cx * py - cy * px
      const sideSign = cross > 0 ? 1 : cross < 0 ? -1 : 0
      const shotSpin = clamp(normSpin + sideSign * 0.12, -1, 1)

      const prediction = await api.predict({
        aim: ghost,
        targetId: shot.ballId,
        pocketId: targetPocket.id,
        power: shotPower,
        spin: shotSpin
      })

      const cuePath = Array.isArray(prediction.cuePath) ? prediction.cuePath : []
      const targetPath = Array.isArray(prediction.targetPath) ? prediction.targetPath : []
      if (!prediction.ok || cuePath.length < 2) {
        throw new Error(`prediction path empty for ball ${shot.ballId}`)
      }

      const chosenPocket = prediction.pocket || targetPocket
      const line = {
        ballId: shot.ballId,
        target: prediction.target || ball,
        // Always carry pocket geometry; visibility is decided by the renderer's
        // showPockets gate so the overlay chip can toggle it without a re-run.
        pocket: chosenPocket,
        ghost: prediction.ghost || ghost,
        cuePath,
        targetPath,
        cutDeg,
        cueClear: shot.cueClear === true,
        targetClear: shot.targetClear === true,
        autoPower: shotPower,
        autoSpin: Number(shotSpin.toFixed(2))
      }

      if (rect) {
        line.cuePath = cuePath.map(mapPoint)
        line.targetPath = targetPath.map(mapPoint)
        line.ghost = mapPoint(line.ghost)
        line.target = mapPoint(line.target)
        if (line.pocket) line.pocket = mapPoint(line.pocket)
      }

      lines.push(line)
      report.predictions++

      const pocketId = chosenPocket.id || 'none'
      say(`LINE ${i + 1}/${shots.length}: ball=${shot.ballId} pocket=${pocketId} cut=${cutDeg} power=${shotPower} spin=${line.autoSpin} clear=${line.cueClear && line.targetClear ? 'yes' : 'blocked'}`)
      report.targets.push({
        ballId: String(shot.ballId),
        target: String(prediction.target?.id || shot.ballId),
        pocket: String(pocketId),
        cutDeg,
        autoPower: shotPower,
        autoSpin: line.autoSpin,
        cuePoints: line.cuePath.length,
        targetPoints: line.targetPath.length,
        mapped: rect !== null
      })
    }

    if (typeof api.clearLines === 'function') await api.clearLines().catch(() => {})
    if (typeof api.setLines === 'function') await api.setLines(lines)
    report.lines = lines.length

    if (cfg.lineTestShoot === true) {
      const count = Math.min(3, lines.length)
      for (let i = 0; i < count; i++) {
        const line = lines[i]
        await api.shoot({
          aim: line.ghost,
          targetId: line.ballId,
          pocketId: line.pocket?.id,
          power: line.autoPower,
          spin: line.autoSpin
        })
        report.shots++
        if (typeof api.sleep === 'function') await api.sleep(80)
      }
    }

    const expectedShots = cfg.lineTestShoot === true ? Math.min(3, balls.length) : 0
    report.ok = report.lines === balls.length && report.shots === expectedShots
    say(`D0J LINE TEST: ${report.ok ? 'PASS' : 'FAIL'} (${report.lines}/${balls.length} lines, ${report.shots} shots, ${report.targets.length} targets, simulated)`)
    say('NOTE: local/simulated prediction. Auto-adjust uses table geometry only, not live 8BP memory.')
    return report
  } catch (e) {
    report.error = String(e?.message || e)
    say(`D0J LINE TEST: FAILED ${report.error}`)
    return report
  }
}
