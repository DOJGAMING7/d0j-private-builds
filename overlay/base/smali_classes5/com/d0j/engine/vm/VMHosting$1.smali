.class Lcom/d0j/engine/vm/VMHosting$1;
.super Ljava/lang/Object;
.source "VMHosting.java"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d0j/engine/vm/VMHosting;->installCrashRecorder(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$previous:Ljava/lang/Thread$UncaughtExceptionHandler;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/Thread$UncaughtExceptionHandler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 36
    iput-object p1, p0, Lcom/d0j/engine/vm/VMHosting$1;->val$app:Landroid/content/Context;

    iput-object p2, p0, Lcom/d0j/engine/vm/VMHosting$1;->val$previous:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 3
    .param p1, "thread"    # Ljava/lang/Thread;
    .param p2, "error"    # Ljava/lang/Throwable;

    .line 38
    const/4 v0, 0x1

    .line 40
    .local v0, "fatal":Z
    :try_start_0
    iget-object v1, p0, Lcom/d0j/engine/vm/VMHosting$1;->val$app:Landroid/content/Context;

    invoke-static {v1, p1, p2}, Lcom/d0j/engine/vm/HookInstrumentation;->recordUncaught(Landroid/content/Context;Ljava/lang/Thread;Ljava/lang/Throwable;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v0, v1

    goto :goto_0

    .line 41
    :catchall_0
    move-exception v1

    :goto_0
    nop

    .line 42
    if-nez v0, :cond_0

    return-void

    .line 43
    :cond_0
    iget-object v1, p0, Lcom/d0j/engine/vm/VMHosting$1;->val$previous:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v1, :cond_1

    invoke-interface {v1, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    goto :goto_1

    .line 44
    :cond_1
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/Runtime;->halt(I)V

    .line 45
    :goto_1
    return-void
.end method
