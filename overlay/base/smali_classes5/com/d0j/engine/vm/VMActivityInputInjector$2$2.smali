.class Lcom/d0j/engine/vm/VMActivityInputInjector$2$2;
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


# direct methods
.method constructor <init>(Lcom/d0j/engine/vm/VMActivityInputInjector$2;J)V
    .locals 0
    .param p1, "this$1"    # Lcom/d0j/engine/vm/VMActivityInputInjector$2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 76
    iput-object p1, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2$2;->this$1:Lcom/d0j/engine/vm/VMActivityInputInjector$2;

    iput-wide p2, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2$2;->val$start:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    .line 78
    iget-object v0, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2$2;->this$1:Lcom/d0j/engine/vm/VMActivityInputInjector$2;

    iget-object v0, v0, Lcom/d0j/engine/vm/VMActivityInputInjector$2;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2$2;->this$1:Lcom/d0j/engine/vm/VMActivityInputInjector$2;

    iget-object v2, v1, Lcom/d0j/engine/vm/VMActivityInputInjector$2;->val$activity:Landroid/app/Activity;

    iget-wide v3, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2$2;->val$start:J

    const/4 v5, 0x1

    iget-object v1, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2$2;->this$1:Lcom/d0j/engine/vm/VMActivityInputInjector$2;

    iget v6, v1, Lcom/d0j/engine/vm/VMActivityInputInjector$2;->val$x2:F

    iget-object v1, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2$2;->this$1:Lcom/d0j/engine/vm/VMActivityInputInjector$2;

    iget v7, v1, Lcom/d0j/engine/vm/VMActivityInputInjector$2;->val$y2:F

    iget-wide v8, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2$2;->val$start:J

    iget-object v1, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$2$2;->this$1:Lcom/d0j/engine/vm/VMActivityInputInjector$2;

    iget-wide v10, v1, Lcom/d0j/engine/vm/VMActivityInputInjector$2;->val$duration:J

    add-long/2addr v8, v10

    invoke-static/range {v2 .. v9}, Lcom/d0j/engine/vm/VMActivityInputInjector;->-$$Nest$smevent(Landroid/app/Activity;JIFFJ)Landroid/view/MotionEvent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 79
    return-void
.end method
