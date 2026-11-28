.class public final Lcom/d0j/engine/vm/VMActivityInputInjector;
.super Ljava/lang/Object;
.source "VMActivityInputInjector.java"

# interfaces
.implements Lcom/d0j/engine/vm/VMInputInjector;


# static fields
.field private static final STEPS:I = 0x6

.field private static boundActivity:Ljava/lang/String;

.field private static current:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final handler:Landroid/os/Handler;


# direct methods
.method static bridge synthetic -$$Nest$fgethandler(Lcom/d0j/engine/vm/VMActivityInputInjector;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/d0j/engine/vm/VMActivityInputInjector;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smevent(Landroid/app/Activity;JIFFJ)Landroid/view/MotionEvent;
    .locals 0

    invoke-static/range {p0 .. p7}, Lcom/d0j/engine/vm/VMActivityInputInjector;->event(Landroid/app/Activity;JIFFJ)Landroid/view/MotionEvent;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 20
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/d0j/engine/vm/VMActivityInputInjector;->current:Ljava/lang/ref/WeakReference;

    .line 21
    const-string v0, ""

    sput-object v0, Lcom/d0j/engine/vm/VMActivityInputInjector;->boundActivity:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/d0j/engine/vm/VMActivityInputInjector;->handler:Landroid/os/Handler;

    return-void
.end method

.method public static bind(Landroid/app/Activity;)V
    .locals 1
    .param p0, "activity"    # Landroid/app/Activity;

    .line 25
    if-nez p0, :cond_0

    return-void

    .line 26
    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/d0j/engine/vm/VMActivityInputInjector;->current:Ljava/lang/ref/WeakReference;

    .line 27
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d0j/engine/vm/VMActivityInputInjector;->boundActivity:Ljava/lang/String;

    .line 28
    return-void
.end method

.method public static boundActivity()Ljava/lang/String;
    .locals 1

    .line 31
    sget-object v0, Lcom/d0j/engine/vm/VMActivityInputInjector;->boundActivity:Ljava/lang/String;

    return-object v0
.end method

.method private static event(Landroid/app/Activity;JIFFJ)Landroid/view/MotionEvent;
    .locals 8
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "down"    # J
    .param p3, "action"    # I
    .param p4, "x"    # F
    .param p5, "y"    # F
    .param p6, "at"    # J

    .line 146
    const/4 v7, 0x0

    move-wide v0, p1

    move-wide v2, p6

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public isReady()Z
    .locals 2

    .line 35
    sget-object v0, Lcom/d0j/engine/vm/VMActivityInputInjector;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 36
    .local v0, "activity":Landroid/app/Activity;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public path(Ljava/lang/String;)Z
    .locals 27
    .param p1, "json"    # Ljava/lang/String;

    .line 87
    move-object/from16 v1, p1

    sget-object v0, Lcom/d0j/engine/vm/VMActivityInputInjector;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Landroid/app/Activity;

    .line 88
    .local v12, "activity":Landroid/app/Activity;
    if-eqz v12, :cond_6

    invoke-virtual {v12}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_6

    if-nez v1, :cond_0

    const/4 v2, 0x0

    goto/16 :goto_3

    .line 90
    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 91
    .local v0, "root":Lorg/json/JSONObject;
    const-string v2, "points"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    move-object v14, v2

    .line 92
    .local v14, "array":Lorg/json/JSONArray;
    if-eqz v14, :cond_5

    invoke-virtual {v14}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/4 v3, 0x2

    if-ge v2, v3, :cond_1

    move-object/from16 v24, v0

    move-object/from16 v23, v14

    goto/16 :goto_2

    .line 93
    :cond_1
    invoke-virtual {v14}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/16 v3, 0x60

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    move v15, v2

    .line 94
    .local v15, "count":I
    new-array v2, v15, [F

    move-object/from16 v16, v2

    .line 95
    .local v16, "xs":[F
    new-array v2, v15, [F

    move-object/from16 v17, v2

    .line 96
    .local v17, "ys":[F
    new-array v2, v15, [F

    move-object/from16 v18, v2

    .line 97
    .local v18, "pressure":[F
    new-array v2, v15, [F

    move-object/from16 v19, v2

    .line 98
    .local v19, "size":[F
    new-array v2, v15, [J

    move-object/from16 v20, v2

    .line 99
    .local v20, "delays":[J
    const-wide/16 v2, 0x0

    .line 100
    .local v2, "total":J
    const/4 v4, 0x0

    move-wide/from16 v21, v2

    .end local v2    # "total":J
    .local v4, "i":I
    .local v21, "total":J
    :goto_0
    if-ge v4, v15, :cond_2

    .line 101
    invoke-virtual {v14, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 102
    .local v2, "p":Lorg/json/JSONObject;
    const-string v3, "x"

    const-wide/16 v5, 0x0

    invoke-virtual {v2, v3, v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    double-to-float v3, v7

    aput v3, v16, v4

    .line 103
    const-string v3, "y"

    invoke-virtual {v2, v3, v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    double-to-float v3, v5

    aput v3, v17, v4

    .line 104
    const-string v3, "pressure"

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    invoke-virtual {v2, v3, v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->min(DD)D

    move-result-wide v7

    move-object/from16 v23, v14

    .end local v14    # "array":Lorg/json/JSONArray;
    .local v23, "array":Lorg/json/JSONArray;
    const-wide v13, 0x3fa999999999999aL    # 0.05

    invoke-static {v13, v14, v7, v8}, Ljava/lang/Math;->max(DD)D

    move-result-wide v7

    double-to-float v3, v7

    aput v3, v18, v4

    .line 105
    const-string v3, "size"

    invoke-virtual {v2, v3, v9, v10}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    const-wide/high16 v9, 0x3ff8000000000000L    # 1.5

    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->min(DD)D

    move-result-wide v7

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    double-to-float v3, v5

    aput v3, v19, v4

    .line 106
    const-string v3, "delay"

    const-wide/16 v5, 0x1e

    invoke-virtual {v2, v3, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    const-wide/16 v7, 0x1388

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    const-wide/16 v7, 0x8

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    aput-wide v5, v20, v4

    .line 107
    aget-wide v5, v20, v4

    add-long v21, v21, v5

    .line 100
    .end local v2    # "p":Lorg/json/JSONObject;
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v14, v23

    goto :goto_0

    .end local v23    # "array":Lorg/json/JSONArray;
    .restart local v14    # "array":Lorg/json/JSONArray;
    :cond_2
    move-object/from16 v23, v14

    .line 109
    .end local v4    # "i":I
    .end local v14    # "array":Lorg/json/JSONArray;
    .restart local v23    # "array":Lorg/json/JSONArray;
    const-wide/16 v2, 0x1770

    cmp-long v4, v21, v2

    if-lez v4, :cond_3

    const/4 v2, 0x0

    return v2

    .line 111
    :cond_3
    const/4 v13, 0x1

    new-array v7, v13, [J

    .line 112
    .local v7, "downAt":[J
    const-wide/16 v2, 0x0

    .line 113
    .local v2, "cumulative":J
    const/4 v4, 0x0

    move v14, v4

    .local v14, "i":I
    :goto_1
    if-ge v14, v15, :cond_4

    .line 114
    move v5, v14

    .line 115
    .local v5, "index":I
    aget-wide v8, v20, v14

    add-long v10, v2, v8

    .line 116
    .end local v2    # "cumulative":J
    .local v10, "cumulative":J
    move-object/from16 v9, p0

    iget-object v8, v9, Lcom/d0j/engine/vm/VMActivityInputInjector;->handler:Landroid/os/Handler;

    new-instance v6, Lcom/d0j/engine/vm/VMActivityInputInjector$3;

    move-object v2, v6

    move-object/from16 v3, p0

    move-object v4, v12

    move-object v13, v6

    move v6, v15

    move-object/from16 v24, v0

    move-object v0, v8

    .end local v0    # "root":Lorg/json/JSONObject;
    .local v24, "root":Lorg/json/JSONObject;
    move-object/from16 v8, v16

    move-object/from16 v9, v17

    move/from16 v26, v14

    move/from16 v25, v15

    move-wide v14, v10

    .end local v10    # "cumulative":J
    .end local v15    # "count":I
    .local v14, "cumulative":J
    .local v25, "count":I
    .local v26, "i":I
    move-object/from16 v10, v18

    move-object/from16 v11, v19

    invoke-direct/range {v2 .. v11}, Lcom/d0j/engine/vm/VMActivityInputInjector$3;-><init>(Lcom/d0j/engine/vm/VMActivityInputInjector;Landroid/app/Activity;II[J[F[F[F[F)V

    invoke-virtual {v0, v13, v14, v15}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 113
    nop

    .end local v5    # "index":I
    add-int/lit8 v0, v26, 0x1

    move-wide v2, v14

    move/from16 v15, v25

    const/4 v13, 0x1

    move v14, v0

    move-object/from16 v0, v24

    .end local v26    # "i":I
    .local v0, "i":I
    goto :goto_1

    .end local v24    # "root":Lorg/json/JSONObject;
    .end local v25    # "count":I
    .local v0, "root":Lorg/json/JSONObject;
    .restart local v2    # "cumulative":J
    .local v14, "i":I
    .restart local v15    # "count":I
    :cond_4
    move-object/from16 v24, v0

    .line 139
    .end local v0    # "root":Lorg/json/JSONObject;
    .end local v14    # "i":I
    .restart local v24    # "root":Lorg/json/JSONObject;
    const/4 v0, 0x1

    return v0

    .line 92
    .end local v2    # "cumulative":J
    .end local v7    # "downAt":[J
    .end local v15    # "count":I
    .end local v16    # "xs":[F
    .end local v17    # "ys":[F
    .end local v18    # "pressure":[F
    .end local v19    # "size":[F
    .end local v20    # "delays":[J
    .end local v21    # "total":J
    .end local v23    # "array":Lorg/json/JSONArray;
    .end local v24    # "root":Lorg/json/JSONObject;
    .restart local v0    # "root":Lorg/json/JSONObject;
    .local v14, "array":Lorg/json/JSONArray;
    :cond_5
    move-object/from16 v24, v0

    move-object/from16 v23, v14

    .end local v0    # "root":Lorg/json/JSONObject;
    .end local v14    # "array":Lorg/json/JSONArray;
    .restart local v23    # "array":Lorg/json/JSONArray;
    .restart local v24    # "root":Lorg/json/JSONObject;
    :goto_2
    const/4 v2, 0x0

    return v2

    .line 140
    .end local v23    # "array":Lorg/json/JSONArray;
    .end local v24    # "root":Lorg/json/JSONObject;
    :catch_0
    move-exception v0

    .line 141
    .local v0, "ignored":Ljava/lang/Exception;
    const/4 v2, 0x0

    return v2

    .line 88
    .end local v0    # "ignored":Ljava/lang/Exception;
    :cond_6
    const/4 v2, 0x0

    :goto_3
    return v2
.end method

.method public reason()Ljava/lang/String;
    .locals 1

    .line 40
    invoke-virtual {p0}, Lcom/d0j/engine/vm/VMActivityInputInjector;->isReady()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ""

    return-object v0

    .line 41
    :cond_0
    const-string v0, "NO_HOST_ACTIVITY"

    return-object v0
.end method

.method public swipe(FFFFJ)Z
    .locals 17
    .param p1, "x1"    # F
    .param p2, "y1"    # F
    .param p3, "x2"    # F
    .param p4, "y2"    # F
    .param p5, "durationMs"    # J

    .line 58
    sget-object v0, Lcom/d0j/engine/vm/VMActivityInputInjector;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 59
    .local v0, "activity":Landroid/app/Activity;
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_0

    move-object/from16 v14, p0

    move-wide/from16 v10, p5

    move-object/from16 v16, v0

    goto :goto_0

    .line 60
    :cond_0
    const-wide/16 v1, 0xbb8

    move-wide/from16 v10, p5

    invoke-static {v1, v2, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    const-wide/16 v3, 0x3c

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v12

    .line 61
    .local v12, "duration":J
    move-object/from16 v14, p0

    iget-object v15, v14, Lcom/d0j/engine/vm/VMActivityInputInjector;->handler:Landroid/os/Handler;

    new-instance v9, Lcom/d0j/engine/vm/VMActivityInputInjector$2;

    move-object v1, v9

    move-object/from16 v2, p0

    move-object v3, v0

    move/from16 v4, p1

    move/from16 v5, p2

    move-wide v6, v12

    move/from16 v8, p3

    move-object/from16 v16, v0

    move-object v0, v9

    .end local v0    # "activity":Landroid/app/Activity;
    .local v16, "activity":Landroid/app/Activity;
    move/from16 v9, p4

    invoke-direct/range {v1 .. v9}, Lcom/d0j/engine/vm/VMActivityInputInjector$2;-><init>(Lcom/d0j/engine/vm/VMActivityInputInjector;Landroid/app/Activity;FFJFF)V

    invoke-virtual {v15, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 83
    const/4 v0, 0x1

    return v0

    .line 59
    .end local v12    # "duration":J
    .end local v16    # "activity":Landroid/app/Activity;
    .restart local v0    # "activity":Landroid/app/Activity;
    :cond_1
    move-object/from16 v14, p0

    move-wide/from16 v10, p5

    move-object/from16 v16, v0

    .end local v0    # "activity":Landroid/app/Activity;
    .restart local v16    # "activity":Landroid/app/Activity;
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public tap(FF)Z
    .locals 3
    .param p1, "x"    # F
    .param p2, "y"    # F

    .line 45
    sget-object v0, Lcom/d0j/engine/vm/VMActivityInputInjector;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 46
    .local v0, "activity":Landroid/app/Activity;
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 47
    :cond_0
    iget-object v1, p0, Lcom/d0j/engine/vm/VMActivityInputInjector;->handler:Landroid/os/Handler;

    new-instance v2, Lcom/d0j/engine/vm/VMActivityInputInjector$1;

    invoke-direct {v2, p0, v0, p1, p2}, Lcom/d0j/engine/vm/VMActivityInputInjector$1;-><init>(Lcom/d0j/engine/vm/VMActivityInputInjector;Landroid/app/Activity;FF)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 54
    const/4 v1, 0x1

    return v1

    .line 46
    :cond_1
    :goto_0
    const/4 v1, 0x0

    return v1
.end method
