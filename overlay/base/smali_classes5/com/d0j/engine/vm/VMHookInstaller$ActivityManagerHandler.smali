.class final Lcom/d0j/engine/vm/VMHookInstaller$ActivityManagerHandler;
.super Ljava/lang/Object;
.source "VMHookInstaller.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d0j/engine/vm/VMHookInstaller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ActivityManagerHandler"
.end annotation


# instance fields
.field private final base:Ljava/lang/Object;

.field private final context:Landroid/content/Context;


# direct methods
.method constructor <init>(Ljava/lang/Object;Landroid/content/Context;)V
    .locals 0
    .param p1, "base"    # Ljava/lang/Object;
    .param p2, "context"    # Landroid/content/Context;

    .line 238
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 239
    iput-object p1, p0, Lcom/d0j/engine/vm/VMHookInstaller$ActivityManagerHandler;->base:Ljava/lang/Object;

    .line 240
    iput-object p2, p0, Lcom/d0j/engine/vm/VMHookInstaller$ActivityManagerHandler;->context:Landroid/content/Context;

    .line 241
    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10
    .param p1, "proxy"    # Ljava/lang/Object;
    .param p2, "method"    # Ljava/lang/reflect/Method;
    .param p3, "args"    # [Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 244
    if-eqz p3, :cond_4

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "startActivity"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 245
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v1, p3

    if-ge v0, v1, :cond_4

    .line 246
    aget-object v1, p3, v0

    instance-of v1, v1, Landroid/content/Intent;

    if-nez v1, :cond_0

    goto :goto_2

    .line 247
    :cond_0
    aget-object v1, p3, v0

    check-cast v1, Landroid/content/Intent;

    .line 248
    .local v1, "incoming":Landroid/content/Intent;
    invoke-static {v1}, Lcom/d0j/engine/vm/VMHookInstaller;->-$$Nest$smtargetPackage(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v2

    .line 249
    .local v2, "pkg":Ljava/lang/String;
    if-nez v2, :cond_1

    const/4 v3, 0x0

    goto :goto_1

    :cond_1
    iget-object v3, p0, Lcom/d0j/engine/vm/VMHookInstaller$ActivityManagerHandler;->context:Landroid/content/Context;

    invoke-static {v3}, Lcom/d0j/engine/vm/VMCore;->get(Landroid/content/Context;)Lcom/d0j/engine/vm/VMCore;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/d0j/engine/vm/VMCore;->getApp(Ljava/lang/String;)Lcom/d0j/engine/vm/VMRegisteredApp;

    move-result-object v3

    .line 250
    .local v3, "app":Lcom/d0j/engine/vm/VMRegisteredApp;
    :goto_1
    if-nez v3, :cond_2

    .line 245
    .end local v1    # "incoming":Landroid/content/Intent;
    .end local v2    # "pkg":Ljava/lang/String;
    .end local v3    # "app":Lcom/d0j/engine/vm/VMRegisteredApp;
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 252
    .restart local v1    # "incoming":Landroid/content/Intent;
    .restart local v2    # "pkg":Ljava/lang/String;
    .restart local v3    # "app":Lcom/d0j/engine/vm/VMRegisteredApp;
    :cond_2
    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4, v1}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    .line 253
    .local v4, "redirected":Landroid/content/Intent;
    invoke-virtual {v1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v5

    .line 254
    .local v5, "component":Landroid/content/ComponentName;
    if-nez v5, :cond_3

    const-string v6, ""

    goto :goto_3

    :cond_3
    invoke-virtual {v5}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v6

    .line 255
    .local v6, "activity":Ljava/lang/String;
    :goto_3
    new-instance v7, Landroid/content/ComponentName;

    iget-object v8, p0, Lcom/d0j/engine/vm/VMHookInstaller$ActivityManagerHandler;->context:Landroid/content/Context;

    .line 256
    invoke-virtual {v8}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v8

    iget v9, v3, Lcom/d0j/engine/vm/VMRegisteredApp;->processIndex:I

    invoke-static {v9}, Lcom/d0j/engine/vm/VMHookInstaller;->proxyActivity(I)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 255
    invoke-virtual {v4, v7}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 257
    const-string v7, "vmPackage"

    iget-object v8, v3, Lcom/d0j/engine/vm/VMRegisteredApp;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v7, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 258
    const-string v7, "vmActivity"

    invoke-virtual {v4, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 259
    const-string v7, "processIndex"

    iget v8, v3, Lcom/d0j/engine/vm/VMRegisteredApp;->processIndex:I

    invoke-virtual {v4, v7, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 260
    aput-object v4, p3, v0

    .line 261
    nop

    .line 265
    .end local v0    # "i":I
    .end local v1    # "incoming":Landroid/content/Intent;
    .end local v2    # "pkg":Ljava/lang/String;
    .end local v3    # "app":Lcom/d0j/engine/vm/VMRegisteredApp;
    .end local v4    # "redirected":Landroid/content/Intent;
    .end local v5    # "component":Landroid/content/ComponentName;
    .end local v6    # "activity":Ljava/lang/String;
    :cond_4
    :try_start_0
    iget-object v0, p0, Lcom/d0j/engine/vm/VMHookInstaller$ActivityManagerHandler;->base:Ljava/lang/Object;

    invoke-virtual {p2, v0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 266
    :catch_0
    move-exception v0

    .line 267
    .local v0, "e":Ljava/lang/reflect/InvocationTargetException;
    invoke-virtual {v0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    throw v1
.end method
