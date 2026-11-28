.class Lcom/d0j/engine/vm/VMActivityInputInjector$2$1;
.super Ljava/lang/Object;
.source "VMActivityInputInjector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d0j/engine/vm/VMActivityInputInjector$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/d0j/engine/vm/VMActivityInputInjector$2;

.field final synthetic val$start:J

.field final synthetic val$step:I


# direct methods
.method constructor <init>(Lcom/d0j/engine/vm/VMActivityInputInjector$2;IJ)V
    .locals 0
    .param p1, "this$1"    # Lcom/d0j/engine/vm/VMActivityInputInjector$2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 67
    iput-object p1, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2$1;->this$1:Lcom/d0j/engine/vm/VMActivityInputInjector$2;

    iput p2, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2$1;->val$step:I

    iput-wide p3, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2$1;->val$start:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 13

    .line 69
    iget v0, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2$1;->val$step:I

    int-to-float v0, v0

    const/high16 v1, 0x40c00000    # 6.0f

    div-float/2addr v0, v1

    .line 70
    .local v0, "t":F
    iget-wide v1, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2$1;->val$start:J

    iget-object v3, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2$1;->this$1:Lcom/d0j/engine/vm/VMActivityInputInjector$2;

    iget-wide v3, v3, Lcom/d0j/engine/vm/VMActivityInputInjector$2;->val$duration:J

    iget v5, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2$1;->val$step:I

    int-to-long v5, v5

    mul-long v3, v3, v5

    const-wide/16 v5, 0x6

    div-long/2addr v3, v5

    add-long/2addr v1, v3

    .line 71
    .local v1, "at":J
    iget-object v3, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2$1;->this$1:Lcom/d0j/engine/vm/VMActivityInputInjector$2;

    iget-object v3, v3, Lcom/d0j/engine/vm/VMActivityInputInjector$2;->val$activity:Landroid/app/Activity;

    iget-object v4, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2$1;->this$1:Lcom/d0j/engine/vm/VMActivityInputInjector$2;

    iget-object v5, v4, Lcom/d0j/engine/vm/VMActivityInputInjector$2;->val$activity:Landroid/app/Activity;

    iget-wide v6, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2$1;->val$start:J

    const/4 v8, 0x2

    iget-object v4, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2$1;->this$1:Lcom/d0j/engine/vm/VMActivityInputInjector$2;

    iget v4, v4, Lcom/d0j/engine/vm/VMActivityInputInjector$2;->val$x1:F

    iget-object v9, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2$1;->this$1:Lcom/d0j/engine/vm/VMActivityInputInjector$2;

    iget v9, v9, Lcom/d0j/engine/vm/VMActivityInputInjector$2;->val$x2:F

    iget-object v10, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2$1;->this$1:Lcom/d0j/engine/vm/VMActivityInputInjector$2;

    iget v10, v10, Lcom/d0j/engine/vm/VMActivityInputInjector$2;->val$x1:F

    sub-float/2addr v9, v10

    mul-float v9, v9, v0

    add-float/2addr v9, v4

    iget-object v4, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2$1;->this$1:Lcom/d0j/engine/vm/VMActivityInputInjector$2;

    iget v4, v4, Lcom/d0j/engine/vm/VMActivityInputInjector$2;->val$y1:F

    iget-object v10, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2$1;->this$1:Lcom/d0j/engine/vm/VMActivityInputInjector$2;

    iget v10, v10, Lcom/d0j/engine/vm/VMActivityInputInjector$2;->val$y2:F

    iget-object v11, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2$1;->this$1:Lcom/d0j/engine/vm/VMActivityInputInjector$2;

    iget v11, v11, Lcom/d0j/engine/vm/VMActivityInputInjector$2;->val$y1:F

    sub-float/2addr v10, v11

    mul-float v10, v10, v0

    add-float/2addr v10, v4

    move-wide v11, v1

    invoke-static/range {v5 .. v12}, Lcom/d0j/engine/vm/VMActivityInputInjector;->-$$Nest$smevent(Landroid/app/Activity;JIFFJ)Landroid/view/MotionEvent;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 73
    return-void
.end method
