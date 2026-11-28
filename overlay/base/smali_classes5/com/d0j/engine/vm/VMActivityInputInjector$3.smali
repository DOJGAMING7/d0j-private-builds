.class Lcom/d0j/engine/vm/VMActivityInputInjector$3;
.super Ljava/lang/Object;
.source "VMActivityInputInjector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d0j/engine/vm/VMActivityInputInjector;->path(Ljava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d0j/engine/vm/VMActivityInputInjector;

.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$count:I

.field final synthetic val$downAt:[J

.field final synthetic val$index:I

.field final synthetic val$pressure:[F

.field final synthetic val$size:[F

.field final synthetic val$xs:[F

.field final synthetic val$ys:[F


# direct methods
.method constructor <init>(Lcom/d0j/engine/vm/VMActivityInputInjector;Landroid/app/Activity;II[J[F[F[F[F)V
    .locals 0
    .param p1, "this$0"    # Lcom/d0j/engine/vm/VMActivityInputInjector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 116
    iput-object p1, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$3;->this$0:Lcom/d0j/engine/vm/VMActivityInputInjector;

    iput-object p2, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$3;->val$activity:Landroid/app/Activity;

    iput p3, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$3;->val$index:I

    iput p4, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$3;->val$count:I

    iput-object p5, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$3;->val$downAt:[J

    iput-object p6, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$3;->val$xs:[F

    iput-object p7, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$3;->val$ys:[F

    iput-object p8, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$3;->val$pressure:[F

    iput-object p9, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$3;->val$size:[F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 23

    .line 118
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/d0j/engine/vm/VMActivityInputInjector$3;->val$activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 119
    :cond_0
    iget v1, v0, Lcom/d0j/engine/vm/VMActivityInputInjector$3;->val$index:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    .line 120
    :cond_1
    iget v4, v0, Lcom/d0j/engine/vm/VMActivityInputInjector$3;->val$count:I

    sub-int/2addr v4, v2

    if-ne v1, v4, :cond_2

    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    const/4 v1, 0x2

    :goto_0
    nop

    .line 121
    .local v1, "action":I
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v20

    .line 122
    .local v20, "now":J
    if-nez v1, :cond_3

    iget-object v4, v0, Lcom/d0j/engine/vm/VMActivityInputInjector$3;->val$downAt:[J

    aput-wide v20, v4, v3

    .line 123
    :cond_3
    new-instance v4, Landroid/view/MotionEvent$PointerProperties;

    invoke-direct {v4}, Landroid/view/MotionEvent$PointerProperties;-><init>()V

    move-object v15, v4

    .line 124
    .local v15, "props":Landroid/view/MotionEvent$PointerProperties;
    iput v3, v15, Landroid/view/MotionEvent$PointerProperties;->id:I

    .line 125
    iput v2, v15, Landroid/view/MotionEvent$PointerProperties;->toolType:I

    .line 126
    new-instance v4, Landroid/view/MotionEvent$PointerCoords;

    invoke-direct {v4}, Landroid/view/MotionEvent$PointerCoords;-><init>()V

    move-object v14, v4

    .line 127
    .local v14, "coords":Landroid/view/MotionEvent$PointerCoords;
    iget-object v4, v0, Lcom/d0j/engine/vm/VMActivityInputInjector$3;->val$xs:[F

    iget v5, v0, Lcom/d0j/engine/vm/VMActivityInputInjector$3;->val$index:I

    aget v4, v4, v5

    iput v4, v14, Landroid/view/MotionEvent$PointerCoords;->x:F

    .line 128
    iget-object v4, v0, Lcom/d0j/engine/vm/VMActivityInputInjector$3;->val$ys:[F

    iget v5, v0, Lcom/d0j/engine/vm/VMActivityInputInjector$3;->val$index:I

    aget v4, v4, v5

    iput v4, v14, Landroid/view/MotionEvent$PointerCoords;->y:F

    .line 129
    iget-object v4, v0, Lcom/d0j/engine/vm/VMActivityInputInjector$3;->val$pressure:[F

    iget v5, v0, Lcom/d0j/engine/vm/VMActivityInputInjector$3;->val$index:I

    aget v4, v4, v5

    iput v4, v14, Landroid/view/MotionEvent$PointerCoords;->pressure:F

    .line 130
    iget-object v4, v0, Lcom/d0j/engine/vm/VMActivityInputInjector$3;->val$size:[F

    iget v5, v0, Lcom/d0j/engine/vm/VMActivityInputInjector$3;->val$index:I

    aget v4, v4, v5

    iput v4, v14, Landroid/view/MotionEvent$PointerCoords;->size:F

    .line 131
    iget-object v4, v0, Lcom/d0j/engine/vm/VMActivityInputInjector$3;->val$downAt:[J

    aget-wide v5, v4, v3

    const/4 v9, 0x1

    new-array v10, v2, [Landroid/view/MotionEvent$PointerProperties;

    aput-object v15, v10, v3

    new-array v11, v2, [Landroid/view/MotionEvent$PointerCoords;

    aput-object v14, v11, v3

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-wide v4, v5

    move-wide/from16 v6, v20

    move v8, v1

    move-object/from16 v22, v14

    .end local v14    # "coords":Landroid/view/MotionEvent$PointerCoords;
    .local v22, "coords":Landroid/view/MotionEvent$PointerCoords;
    move v14, v2

    move-object v2, v15

    .end local v15    # "props":Landroid/view/MotionEvent$PointerProperties;
    .local v2, "props":Landroid/view/MotionEvent$PointerProperties;
    move v15, v3

    invoke-static/range {v4 .. v19}, Landroid/view/MotionEvent;->obtain(JJII[Landroid/view/MotionEvent$PointerProperties;[Landroid/view/MotionEvent$PointerCoords;IIFFIIII)Landroid/view/MotionEvent;

    move-result-object v3

    .line 135
    .local v3, "event":Landroid/view/MotionEvent;
    iget-object v4, v0, Lcom/d0j/engine/vm/VMActivityInputInjector$3;->val$activity:Landroid/app/Activity;

    invoke-virtual {v4, v3}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 136
    return-void
.end method
