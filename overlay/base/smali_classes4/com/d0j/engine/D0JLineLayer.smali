.class public final Lcom/d0j/engine/D0JLineLayer;
.super Landroid/view/View;
.source "D0JLineLayer.java"


# instance fields
.field private final paint:Landroid/graphics/Paint;

.field private specs:Lorg/json/JSONArray;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .line 20
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 16
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d0j/engine/D0JLineLayer;->paint:Landroid/graphics/Paint;

    .line 17
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    iput-object v1, p0, Lcom/d0j/engine/D0JLineLayer;->specs:Lorg/json/JSONArray;

    .line 21
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 22
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 23
    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 24
    return-void
.end method

.method private static color(Ljava/lang/String;)I
    .locals 2
    .param p0, "value"    # Ljava/lang/String;

    .line 93
    :try_start_0
    invoke-static {p0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 94
    :catch_0
    move-exception v0

    .line 95
    .local v0, "ignored":Ljava/lang/Exception;
    const v1, -0xff0100

    return v1
.end method

.method private drawSpec(Landroid/graphics/Canvas;Lorg/json/JSONObject;)V
    .locals 19
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "item"    # Lorg/json/JSONObject;

    .line 51
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "type"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 52
    .local v3, "type":Ljava/lang/String;
    iget-object v5, v0, Lcom/d0j/engine/D0JLineLayer;->paint:Landroid/graphics/Paint;

    const-string v6, "text"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    sget-object v7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    goto :goto_0

    :cond_0
    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    :goto_0
    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 53
    iget-object v5, v0, Lcom/d0j/engine/D0JLineLayer;->paint:Landroid/graphics/Paint;

    const-string v7, "color"

    const-string v8, "#39FF14"

    invoke-virtual {v2, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/d0j/engine/D0JLineLayer;->color(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 54
    const-string v5, "alpha"

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v2, v5, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v9

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->min(DD)D

    move-result-wide v7

    const-wide/16 v9, 0x0

    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->max(DD)D

    move-result-wide v7

    .line 55
    .local v7, "alpha":D
    iget-object v5, v0, Lcom/d0j/engine/D0JLineLayer;->paint:Landroid/graphics/Paint;

    const-wide v11, 0x406fe00000000000L    # 255.0

    mul-double v11, v11, v7

    double-to-int v11, v11

    invoke-virtual {v5, v11}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 56
    iget-object v5, v0, Lcom/d0j/engine/D0JLineLayer;->paint:Landroid/graphics/Paint;

    const-string v11, "width"

    const-wide/high16 v12, 0x4000000000000000L    # 2.0

    invoke-virtual {v2, v11, v12, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v11

    double-to-float v11, v11

    invoke-virtual {v5, v11}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 57
    iget-object v5, v0, Lcom/d0j/engine/D0JLineLayer;->paint:Landroid/graphics/Paint;

    const-string v11, "glow"

    const/4 v12, 0x0

    invoke-virtual {v2, v11, v12}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v11

    const/4 v12, 0x0

    if-eqz v11, :cond_1

    const/high16 v11, 0x41200000    # 10.0f

    goto :goto_1

    :cond_1
    const/4 v11, 0x0

    :goto_1
    iget-object v13, v0, Lcom/d0j/engine/D0JLineLayer;->paint:Landroid/graphics/Paint;

    invoke-virtual {v13}, Landroid/graphics/Paint;->getColor()I

    move-result v13

    invoke-virtual {v5, v11, v12, v12, v13}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 59
    const-string v5, "dash"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    .line 60
    .local v5, "dash":Lorg/json/JSONArray;
    if-eqz v5, :cond_3

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-lez v11, :cond_3

    .line 61
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v11

    new-array v11, v11, [F

    .line 62
    .local v11, "intervals":[F
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_2
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v14

    if-ge v13, v14, :cond_2

    invoke-virtual {v5, v13, v9, v10}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v14

    double-to-float v14, v14

    aput v14, v11, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    .line 63
    .end local v13    # "i":I
    :cond_2
    iget-object v13, v0, Lcom/d0j/engine/D0JLineLayer;->paint:Landroid/graphics/Paint;

    new-instance v14, Landroid/graphics/DashPathEffect;

    invoke-direct {v14, v11, v12}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {v13, v14}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 64
    .end local v11    # "intervals":[F
    goto :goto_3

    .line 65
    :cond_3
    iget-object v11, v0, Lcom/d0j/engine/D0JLineLayer;->paint:Landroid/graphics/Paint;

    const/4 v12, 0x0

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 68
    :goto_3
    const-string v11, "path"

    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    const-string v12, "y"

    const-string v13, "x"

    if-eqz v11, :cond_9

    .line 69
    const-string v4, "points"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 70
    .local v4, "points":Lorg/json/JSONArray;
    if-eqz v4, :cond_8

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v6

    const/4 v11, 0x2

    if-ge v6, v11, :cond_4

    move-object/from16 v16, v4

    move-object v15, v5

    move-wide/from16 v17, v7

    goto :goto_6

    .line 71
    :cond_4
    new-instance v6, Landroid/graphics/Path;

    invoke-direct {v6}, Landroid/graphics/Path;-><init>()V

    .line 72
    .local v6, "path":Landroid/graphics/Path;
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_4
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v14

    if-ge v11, v14, :cond_7

    .line 73
    invoke-virtual {v4, v11}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    .line 74
    .local v14, "point":Lorg/json/JSONObject;
    if-nez v14, :cond_5

    move-object/from16 v16, v4

    move-object v15, v5

    move-wide/from16 v17, v7

    goto :goto_5

    .line 75
    :cond_5
    move-object/from16 v16, v4

    move-object v15, v5

    .end local v4    # "points":Lorg/json/JSONArray;
    .end local v5    # "dash":Lorg/json/JSONArray;
    .local v15, "dash":Lorg/json/JSONArray;
    .local v16, "points":Lorg/json/JSONArray;
    invoke-virtual {v14, v13, v9, v10}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    double-to-float v4, v4

    .line 76
    .local v4, "x":F
    move-wide/from16 v17, v7

    .end local v7    # "alpha":D
    .local v17, "alpha":D
    invoke-virtual {v14, v12, v9, v10}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    double-to-float v5, v7

    .line 77
    .local v5, "y":F
    if-nez v11, :cond_6

    invoke-virtual {v6, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_5

    .line 78
    :cond_6
    invoke-virtual {v6, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 72
    .end local v4    # "x":F
    .end local v5    # "y":F
    .end local v14    # "point":Lorg/json/JSONObject;
    :goto_5
    add-int/lit8 v11, v11, 0x1

    move-object v5, v15

    move-object/from16 v4, v16

    move-wide/from16 v7, v17

    goto :goto_4

    .end local v15    # "dash":Lorg/json/JSONArray;
    .end local v16    # "points":Lorg/json/JSONArray;
    .end local v17    # "alpha":D
    .local v4, "points":Lorg/json/JSONArray;
    .local v5, "dash":Lorg/json/JSONArray;
    .restart local v7    # "alpha":D
    :cond_7
    move-object/from16 v16, v4

    move-object v15, v5

    move-wide/from16 v17, v7

    .line 80
    .end local v4    # "points":Lorg/json/JSONArray;
    .end local v5    # "dash":Lorg/json/JSONArray;
    .end local v7    # "alpha":D
    .end local v11    # "i":I
    .restart local v15    # "dash":Lorg/json/JSONArray;
    .restart local v16    # "points":Lorg/json/JSONArray;
    .restart local v17    # "alpha":D
    iget-object v4, v0, Lcom/d0j/engine/D0JLineLayer;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 81
    .end local v6    # "path":Landroid/graphics/Path;
    .end local v16    # "points":Lorg/json/JSONArray;
    goto :goto_7

    .line 70
    .end local v15    # "dash":Lorg/json/JSONArray;
    .end local v17    # "alpha":D
    .restart local v4    # "points":Lorg/json/JSONArray;
    .restart local v5    # "dash":Lorg/json/JSONArray;
    .restart local v7    # "alpha":D
    :cond_8
    move-object/from16 v16, v4

    move-object v15, v5

    move-wide/from16 v17, v7

    .end local v4    # "points":Lorg/json/JSONArray;
    .end local v5    # "dash":Lorg/json/JSONArray;
    .end local v7    # "alpha":D
    .restart local v15    # "dash":Lorg/json/JSONArray;
    .restart local v16    # "points":Lorg/json/JSONArray;
    .restart local v17    # "alpha":D
    :goto_6
    return-void

    .line 81
    .end local v15    # "dash":Lorg/json/JSONArray;
    .end local v16    # "points":Lorg/json/JSONArray;
    .end local v17    # "alpha":D
    .restart local v5    # "dash":Lorg/json/JSONArray;
    .restart local v7    # "alpha":D
    :cond_9
    move-object v15, v5

    move-wide/from16 v17, v7

    .end local v5    # "dash":Lorg/json/JSONArray;
    .end local v7    # "alpha":D
    .restart local v15    # "dash":Lorg/json/JSONArray;
    .restart local v17    # "alpha":D
    const-string v5, "circle"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a

    .line 82
    invoke-virtual {v2, v13, v9, v10}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    double-to-float v4, v4

    invoke-virtual {v2, v12, v9, v10}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    double-to-float v5, v5

    .line 83
    const-string v6, "radius"

    const-wide/high16 v7, 0x4020000000000000L    # 8.0

    invoke-virtual {v2, v6, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    double-to-float v6, v6

    iget-object v7, v0, Lcom/d0j/engine/D0JLineLayer;->paint:Landroid/graphics/Paint;

    .line 82
    invoke-virtual {v1, v4, v5, v6, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_7

    .line 84
    :cond_a
    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 85
    iget-object v5, v0, Lcom/d0j/engine/D0JLineLayer;->paint:Landroid/graphics/Paint;

    const/high16 v7, 0x41d00000    # 26.0f

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 86
    invoke-virtual {v2, v6, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 87
    invoke-virtual {v2, v13, v9, v10}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    double-to-float v5, v5

    invoke-virtual {v2, v12, v9, v10}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    double-to-float v6, v6

    iget-object v7, v0, Lcom/d0j/engine/D0JLineLayer;->paint:Landroid/graphics/Paint;

    .line 86
    invoke-virtual {v1, v4, v5, v6, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 89
    :cond_b
    :goto_7
    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 38
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    iput-object v0, p0, Lcom/d0j/engine/D0JLineLayer;->specs:Lorg/json/JSONArray;

    .line 39
    invoke-virtual {p0}, Lcom/d0j/engine/D0JLineLayer;->invalidate()V

    .line 40
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 2
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 43
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 44
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/d0j/engine/D0JLineLayer;->specs:Lorg/json/JSONArray;

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 45
    iget-object v1, p0, Lcom/d0j/engine/D0JLineLayer;->specs:Lorg/json/JSONArray;

    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 46
    .local v1, "item":Lorg/json/JSONObject;
    if-eqz v1, :cond_0

    invoke-direct {p0, p1, v1}, Lcom/d0j/engine/D0JLineLayer;->drawSpec(Landroid/graphics/Canvas;Lorg/json/JSONObject;)V

    .line 44
    .end local v1    # "item":Lorg/json/JSONObject;
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 48
    .end local v0    # "i":I
    :cond_1
    return-void
.end method

.method public setSpecs(Ljava/lang/String;)V
    .locals 3
    .param p1, "lines"    # Ljava/lang/String;

    .line 27
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 29
    .local v0, "parsed":Lorg/json/JSONArray;
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    if-nez p1, :cond_0

    const-string v2, "{}"

    goto :goto_0

    :cond_0
    move-object v2, p1

    :goto_0
    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 30
    .local v1, "wrapper":Lorg/json/JSONObject;
    const-string v2, "lines"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    move-object v0, v2

    .line 31
    if-nez v0, :cond_1

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v2

    goto :goto_1

    .line 32
    .end local v1    # "wrapper":Lorg/json/JSONObject;
    :catch_0
    move-exception v1

    :cond_1
    :goto_1
    nop

    .line 33
    iput-object v0, p0, Lcom/d0j/engine/D0JLineLayer;->specs:Lorg/json/JSONArray;

    .line 34
    invoke-virtual {p0}, Lcom/d0j/engine/D0JLineLayer;->invalidate()V

    .line 35
    return-void
.end method
