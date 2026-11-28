.class Lcom/d0j/engine/vm/VMActivityInputInjector$1;
.super Ljava/lang/Object;
.source "VMActivityInputInjector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d0j/engine/vm/VMActivityInputInjector;->tap(FF)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d0j/engine/vm/VMActivityInputInjector;

.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$x:F

.field final synthetic val$y:F


# direct methods
.method constructor <init>(Lcom/d0j/engine/vm/VMActivityInputInjector;Landroid/app/Activity;FF)V
    .locals 0
    .param p1, "this$0"    # Lcom/d0j/engine/vm/VMActivityInputInjector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 47
    iput-object p1, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$1;->this$0:Lcom/d0j/engine/vm/VMActivityInputInjector;

    iput-object p2, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$1;->val$activity:Landroid/app/Activity;

    iput p3, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$1;->val$x:F

    iput p4, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$1;->val$y:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 49
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    .line 50
    .local v8, "now":J
    iget-object v10, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$1;->val$activity:Landroid/app/Activity;

    const/4 v3, 0x0

    iget v4, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$1;->val$x:F

    iget v5, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$1;->val$y:F

    move-object v0, v10

    move-wide v1, v8

    move-wide v6, v8

    invoke-static/range {v0 .. v7}, Lcom/d0j/engine/vm/VMActivityInputInjector;->-$$Nest$smevent(Landroid/app/Activity;JIFFJ)Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 51
    iget-object v10, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$1;->val$activity:Landroid/app/Activity;

    const/4 v3, 0x1

    iget v4, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$1;->val$x:F

    iget v5, p0, Lcom/d0j/engine/vm/VMActivityInputInjector$1;->val$y:F

    const-wide/16 v0, 0x2d

    add-long v6, v8, v0

    move-object v0, v10

    move-wide v1, v8

    invoke-static/range {v0 .. v7}, Lcom/d0j/engine/vm/VMActivityInputInjector;->-$$Nest$smevent(Landroid/app/Activity;JIFFJ)Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 52
    return-void
.end method
