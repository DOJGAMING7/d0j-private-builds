.class public abstract Lcom/d0j/engine/vm/VMProxyService;
.super Landroid/app/Service;
.source "VMProxyService.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1
    .param p1, "intent"    # Landroid/content/Intent;

    .line 14
    new-instance v0, Landroid/os/Binder;

    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    return-object v0
.end method

.method public onCreate()V
    .locals 2

    .line 18
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 19
    invoke-static {p0}, Lcom/d0j/engine/vm/VMCore;->get(Landroid/content/Context;)Lcom/d0j/engine/vm/VMCore;

    move-result-object v0

    invoke-virtual {p0}, Lcom/d0j/engine/vm/VMProxyService;->processIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/d0j/engine/vm/VMCore;->onChildProcessReady(I)V

    .line 20
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 2
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "flags"    # I
    .param p3, "startId"    # I

    .line 23
    invoke-static {p0}, Lcom/d0j/engine/vm/VMCore;->get(Landroid/content/Context;)Lcom/d0j/engine/vm/VMCore;

    move-result-object v0

    invoke-virtual {p0}, Lcom/d0j/engine/vm/VMProxyService;->processIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/d0j/engine/vm/VMCore;->onChildProcessReady(I)V

    .line 24
    const/4 v0, 0x1

    return v0
.end method

.method protected abstract processIndex()I
.end method
