.class Lcom/d0j/engine/vm/VMActivityInputInjector$2;
.super Ljava/lang/Object;
.source "VMActivityInputInjector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d0j/engine/vm/VMActivityInputInjector;->swipe(FFFFJ)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d0j/engine/vm/VMActivityInputInjector;

.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$duration:J

.field final synthetic val$x1:F

.field final synthetic val$x2:F

.field final synthetic val$y1:F

.field final synthetic val$y2:F


# direct methods
.method constructor <init>(Lcom/d0j/engine/vm/VMActivityInputInjector;Landroid/app/Activity;FFJFF)V
    .locals 0
    .param p1, "this$0"    # Lcom/d0j/engine/vm/VMActivityInputInjector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 61
    iput-object p1, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2;->this$0:Lcom/d0j/engine/vm/VMActivityInputInjector;

    iput-object p2, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2;->val$activity:Landroid/app/Activity;

    iput p3, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2;->val$x1:F

    iput p4, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2;->val$y1:F

    iput-wide p5, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2;->val$duration:J

    iput p7, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2;->val$x2:F

    iput p8, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2;->val$y2:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 63
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    .line 64
    .local v8, "start":J
    iget-object v10, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2;->val$activity:Landroid/app/Activity;

    const/4 v3, 0x0

    iget v4, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2;->val$x1:F

    iget v5, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2;->val$y1:F

    move-object v0, v10

    move-wide v1, v8

    move-wide v6, v8

    invoke-static/range {v0 .. v7}, Lcom/d0j/engine/vm/VMActivityInputInjector;->-$$Nest$smevent(Landroid/app/Activity;JIFFJ)Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 65
    const/4 v0, 0x1

    .local v0, "i":I
    :goto_0
    const/4 v1, 0x6

    if-gt v0, v1, :cond_0

    .line 66
    move v1, v0

    .line 67
    .local v1, "step":I
    iget-object v2, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2;->this$0:Lcom/d0j/engine/vm/VMActivityInputInjector;

    invoke-static {v2}, Lcom/d0j/engine/vm/VMActivityInputInjector;->-$$Nest$fgethandler(Lcom/d0j/engine/vm/VMActivityInputInjector;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/d0j/engine/vm/VMActivityInputInjector$2$1;

    invoke-direct {v3, p0, v1, v8, v9}, Lcom/d0j/engine/vm/VMActivityInputInjector$2$1;-><init>(Lcom/d0j/engine/vm/VMActivityInputInjector$2;IJ)V

    iget-wide v4, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2;->val$duration:J

    int-to-long v6, v1

    mul-long v4, v4, v6

    const-wide/16 v6, 0x6

    div-long/2addr v4, v6

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 65
    .end local v1    # "step":I
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 76
    .end local v0    # "i":I
    :cond_0
    iget-object v0, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2;->this$0:Lcom/d0j/engine/vm/VMActivityInputInjector;

    invoke-static {v0}, Lcom/d0j/engine/vm/VMActivityInputInjector;->-$$Nest$fgethandler(Lcom/d0j/engine/vm/VMActivityInputInjector;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/d0j/engine/vm/VMActivityInputInjector$2$2;

    invoke-direct {v1, p0, v8, v9}, Lcom/d0j/engine/vm/VMActivityInputInjector$2$2;-><init>(Lcom/d0j/engine/vm/VMActivityInputInjector$2;J)V

    iget-wide v2, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2;->val$duration:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 81
    return-void
.end method
