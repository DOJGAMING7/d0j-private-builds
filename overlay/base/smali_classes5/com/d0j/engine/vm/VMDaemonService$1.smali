.class Lcom/d0j/engine/vm/VMDaemonService$1;
.super Ljava/lang/Object;
.source "VMDaemonService.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d0j/engine/vm/VMDaemonService;->bindChildren()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d0j/engine/vm/VMDaemonService;

.field final synthetic val$index:I


# direct methods
.method constructor <init>(Lcom/d0j/engine/vm/VMDaemonService;I)V
    .locals 0
    .param p1, "this$0"    # Lcom/d0j/engine/vm/VMDaemonService;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 65
    iput-object p1, p0, Lcom/d0j/engine/vm/VMDaemonService$1;->this$0:Lcom/d0j/engine/vm/VMDaemonService;

    iput p2, p0, Lcom/d0j/engine/vm/VMDaemonService$1;->val$index:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 2
    .param p1, "name"    # Landroid/content/ComponentName;
    .param p2, "service"    # Landroid/os/IBinder;

    .line 67
    iget-object v0, p0, Lcom/d0j/engine/vm/VMDaemonService$1;->this$0:Lcom/d0j/engine/vm/VMDaemonService;

    invoke-static {v0}, Lcom/d0j/engine/vm/VMCore;->get(Landroid/content/Context;)Lcom/d0j/engine/vm/VMCore;

    move-result-object v0

    iget v1, p0, Lcom/d0j/engine/vm/VMDaemonService$1;->val$index:I

    invoke-virtual {v0, v1}, Lcom/d0j/engine/vm/VMCore;->onChildProcessReady(I)V

    .line 68
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 2
    .param p1, "name"    # Landroid/content/ComponentName;

    .line 71
    iget-object v0, p0, Lcom/d0j/engine/vm/VMDaemonService$1;->this$0:Lcom/d0j/engine/vm/VMDaemonService;

    invoke-static {v0}, Lcom/d0j/engine/vm/VMCore;->get(Landroid/content/Context;)Lcom/d0j/engine/vm/VMCore;

    move-result-object v0

    iget v1, p0, Lcom/d0j/engine/vm/VMDaemonService$1;->val$index:I

    invoke-virtual {v0, v1}, Lcom/d0j/engine/vm/VMCore;->onChildProcessLost(I)V

    .line 72
    return-void
.end method
