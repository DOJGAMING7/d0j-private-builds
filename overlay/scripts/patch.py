#!/usr/bin/env python3
"""Apply the overlay-fallback patches to the decoded Phase 1 APK tree."""
from pathlib import Path
import sys

root = Path(__file__).resolve().parent.parent
base = root / "base"


def patch_manifest():
    path = base / "AndroidManifest.xml"
    text = path.read_text(encoding="utf-8")

    permission = '<uses-permission android:name="android.permission.SYSTEM_ALERT_WINDOW"/>'
    if permission not in text:
        anchor = '<uses-permission android:name="android.permission.INTERNET"/>'
        assert text.count(anchor) == 1, "manifest INTERNET anchor missing"
        text = text.replace(anchor, anchor + "\n    " + permission, 1)

    service = (
        '<service android:exported="false" android:foregroundServiceType="specialUse" '
        'android:name="com.d0j.engine.D0JOverlayService">'
        '<property android:name="android.app.PROPERTY_SPECIAL_USE_FGS_SUBTYPE" '
        'android:value="User-controlled floating mod menu"/>'
        '</service>'
    )
    if "D0JOverlayService" not in text or service not in text:
        assert text.count("</application>") == 1, "manifest application close missing"
        text = text.replace("</application>", "        " + service + "\n    </application>", 1)

    shiz_permission = '<uses-permission android:name="moe.shizuku.manager.permission.API_V23"/>'
    if shiz_permission not in text:
        anchor = '<uses-permission android:name="android.permission.POST_NOTIFICATIONS"/>'
        assert text.count(anchor) == 1, "manifest POST_NOTIFICATIONS anchor missing"
        text = text.replace(anchor, anchor + "\n    " + shiz_permission, 1)

    shiz_provider = (
        '<provider android:authorities="com.d0j.engine.shizuku" android:enabled="true" '
        'android:exported="true" android:multiprocess="false" '
        'android:name="rikka.shizuku.ShizukuProvider" '
        'android:permission="android.permission.INTERACT_ACROSS_USERS_FULL">'
        '<meta-data android:name="moe.shizuku.client.V3_SUPPORT" android:value="true"/>'
        '</provider>'
    )
    if "rikka.shizuku.ShizukuProvider" not in text:
        assert text.count("</application>") == 1, "manifest application close missing"
        text = text.replace("</application>", "        " + shiz_provider + "\n    </application>", 1)

    path.write_text(text, encoding="utf-8")
    print("manifest: overlay + Shizuku provider added")


def patch_smali():
    path = base / "smali_classes4" / "com" / "d0j" / "engine" / "D0JNativePlugin.smali"
    text = path.read_text(encoding="utf-8")
    marker = "D0JOverlayService"
    if marker in text:
        print("smali: overlay start already present")
        return

    method = ".method public launchGame(Lcom/getcapacitor/PluginCall;)V"
    assert text.count(method) == 1, "launchGame method missing"
    insert_at = text.find(method)
    annotation_end = text.find("    .end annotation", insert_at)
    assert annotation_end > insert_at, "launchGame annotation missing"
    insert_at = annotation_end + len("    .end annotation\n")

    injection = (
        "    .line 9001\n"
        "    :try_start_d0j_overlay\n"
        "    invoke-virtual {p0}, Lcom/d0j/engine/D0JNativePlugin;->getContext()Landroid/content/Context;\n"
        "    move-result-object v4\n"
        "    new-instance v5, Landroid/content/Intent;\n"
        "    const-class v0, Lcom/d0j/engine/D0JOverlayService;\n"
        "    invoke-direct {v5, v4, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V\n"
        "    invoke-virtual {v4, v5}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;\n"
        "    :try_end_d0j_overlay\n"
        "    .catch Ljava/lang/Throwable; {:try_start_d0j_overlay .. :try_end_d0j_overlay} :catch_d0j_overlay\n"
        "    :catch_d0j_overlay\n"
        "    nop\n"
    )
    text = text[:insert_at] + injection + text[insert_at:]
    path.write_text(text, encoding="utf-8")
    print("smali: launchGame starts overlay service")


def patch_app_shizuku():
    """Initialize the Shizuku binder listener before the overlay service starts."""
    path = base / "smali_classes4" / "com" / "d0j" / "engine" / "D0JApp.smali"
    text = path.read_text(encoding="utf-8")
    marker = "Lcom/d0j/engine/D0JShizuku;->init"
    if marker in text:
        print("smali: D0JApp Shizuku init already present")
        return

    anchor = "    .line 40\n    return-void\n.end method"
    assert text.count(anchor) == 1, "D0JApp onCreate tail anchor missing"
    injection = (
        "    :try_start_d0j_shizuku\n"
        "    invoke-static {p0}, Lcom/d0j/engine/D0JShizuku;->init(Landroid/content/Context;)V\n"
        "    :try_end_d0j_shizuku\n"
        "    .catch Ljava/lang/Throwable; {:try_start_d0j_shizuku .. :try_end_d0j_shizuku} :catch_d0j_shizuku\n"
        "    :catch_d0j_shizuku\n"
        "    nop\n"
    )
    text = text.replace(anchor, injection + anchor, 1)
    path.write_text(text, encoding="utf-8")
    print("smali: D0JApp initializes Shizuku")


def patch_js():
    path = base / "assets" / "public" / "assets" / "index-CKjWSdhI.js"
    text = path.read_text(encoding="utf-8")
    if "$d0jOverlayFallback" in text:
        print("js: overlay fallback already present")
        return

    start = text.find("$d0jP1Sum=")
    end = text.find(",vs=async()=>{", start)
    assert start > 0 and end > start, "launch block markers missing"

    new_block = (
        '$d0jP1Sum=o=>[o&&o.code,o&&o.state,o&&o.stage,o&&o.status,'
        'o&&o.started===true?"started:true":o&&o.started===false?"started:false":"",'
        'o&&o.ok===true?"ok":o&&o.ok===false?"ok:false":"",o&&o.reason,o&&o.message]'
        '.filter(Boolean).map(String).join(" · ")||"unknown",'
        '$d0jP1Diag=async()=>{const[S,Ee]=await Promise.all(['
        'D.vmHostingStage().catch(()=>({})),D.getLastCrash().catch(()=>({text:""}))]);'
        'return{stage:String((S&&S.stage)||""),reason:String((S&&S.reason)||""),'
        'error:String((S&&S.error)||(Ee&&Ee.text)||"")}},'
        '$d0jOverlayFallback=async(A,Nm,O,Rsn)=>{'
        'const J=await D.launchGame(A).catch(we=>({ok:!1,error:String((we&&we.message)||we)})),'
        'ok=J&&J.ok===!0,'
        'msg=ok?"OVERLAY MODE ACTIVE · "+Nm+" launched externally · SNAKE menu floating above game":'
        '"OVERLAY MODE FAILED · "+((J&&(J.error||J.reason))||"launch failed")+" · in-window: "+Rsn;'
        'ie(msg,ok?"ready":"error");await Fn();'
        'return{...J,hosted:!1,overlay:!0,discovery:O,reason:Rsn}},'
        'Er=async(E=ft.eightBallPool)=>{'
        'const A=String(E||ft.eightBallPool),S=iN.find(we=>we.packageName===A),Nm=(S&&S.name)||A;'
        'cn("starting","Starting "+Nm+" session...");'
        'if(D.isNative()&&(await D.hasNotificationPermission().catch(()=>({granted:!0}))).granted!==!0){'
        'const Zt=await D.requestNotificationPermission().catch(()=>({granted:!1}));'
        'if(!Zt||Zt.granted!==!0)ie("Notification permission not granted · session status will be limited","starting")}'
        'const O=await D.discoverGame(A).catch(we=>({ok:!1,error:String((we&&we.message)||we)}));'
        'if(D.isNative()&&(!O||O.installed!==!0)){'
        'const why=(O&&(O.reason||O.error))||"unknown";'
        'ie(Nm+" not installed: "+why,"error");return{ok:!1,error:"GAME_NOT_INSTALLED"}}'
        'const _=await D.startSession({packageName:A,launchGame:!1})'
        '.catch(we=>({ok:!1,error:String((we&&we.message)||we)}));'
        'if(_&&_.ok)o(we=>({...we,sessionActive:!0}));'
        'return await $d0jOverlayFallback(A,Nm,O,"in-window hosting unavailable on this Android")'
        '}'
    )
    text = text[:start] + new_block + text[end:]
    path.write_text(text, encoding="utf-8")
    print("js: overlay-mode launch flow installed")


def patch_client_pockets():
    """Make the pocket highlight independent of the SHOW LINES toggle."""
    path = base / "assets" / "public" / "assets" / "index-CKjWSdhI.js"
    text = path.read_text(encoding="utf-8")
    marker = "/*$d0jPocketFix*/"
    if marker in text:
        print("js: independent pocket display already present")
        return

    text = text.replace(
        "e.targetPreview!==!1&&C.pocket&&(",
        "e.showPockets!==!1&&C.pocket&&(", 1)
    text = text.replace(
        "e.targetPreview!==!1&&h.pocket&&(",
        "e.showPockets!==!1&&h.pocket&&(", 1)
    text = text.replace(
        "[n.table,n.lines,h,e.showLines,e.targetPreview,e.lineOpacity,e.guideOpacity,g,d]",
        "[n.table,n.lines,h,e.showLines,e.showPockets,e.targetPreview,e.lineOpacity,e.guideOpacity,g,d]", 1)

    anchor = 'k.stroke()}}for(const X of[...u.balls||[],{...u.cue,id:"CUE",color:"#F5FFF5"}])'
    assert text.count(anchor) == 1, "canvas pocket insertion anchor missing"
    pocket_only = (
        marker
        + "if(e.showPockets!==!1&&e.showLines===!1){"
        + "k.save(),k.globalAlpha=Q;"
        + "y.length?y.forEach((C,M)=>{if(!C.pocket)return;const Tj=M%2?\"#B6FF9E\":\"#39FF14\";"
        + "k.beginPath(),k.arc(C.pocket.x,C.pocket.y,u.pocketRadius+12,0,Math.PI*2),"
        + "k.strokeStyle=Tj,k.lineWidth=2,k.stroke()}):"
        + "h&&h.pocket&&(k.beginPath(),k.arc(h.pocket.x,h.pocket.y,u.pocketRadius+12,0,Math.PI*2),"
        + "k.strokeStyle=\"#39FF14\",k.lineWidth=2,k.stroke(),k.fillStyle=\"#B6FF9E\","
        + "k.font=\"600 12px system-ui, sans-serif\",k.fillText(h.pocket.id,h.pocket.x+24,h.pocket.y+4)),"
        + "k.restore()}"
    )
    text = text.replace(anchor, "k.stroke()}}" + pocket_only + "for(const X of[...u.balls||[],{...u.cue,id:\"CUE\",color:\"#F5FFF5\"}])", 1)
    path.write_text(text, encoding="utf-8")
    print("js: pocket highlight no longer tied to showLines")


if __name__ == "__main__":
    if not (base / "AndroidManifest.xml").exists():
        sys.exit("base decoded APK tree missing")
    patch_manifest()
    patch_smali()
    patch_app_shizuku()
    patch_js()
    patch_client_pockets()
    print("PATCH_OK")
