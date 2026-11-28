.class public final Lcom/d0j/engine/vm/AttachedInstrumentation;
.super Ljava/lang/Object;
.source "AttachedInstrumentation.java"

# interfaces
.implements Lcom/d0j/engine/vm/VMInstrumentation;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isReady()Z
    .locals 1

    .line 9
    const/4 v0, 0x1

    return v0
.end method

.method public missingReason()Ljava/lang/String;
    .locals 1

    .line 11
    const-string v0, ""

    return-object v0
.end method

.method public startActivity(Landroid/content/Context;Lcom/d0j/engine/vm/VMRegisteredApp;Ljava/lang/String;I)Z
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "app"    # Lcom/d0j/engine/vm/VMRegisteredApp;
    .param p3, "activityName"    # Ljava/lang/String;
    .param p4, "processIndex"    # I

    .line 14
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 15
    .local v0, "intent":Landroid/content/Intent;
    new-instance v1, Landroid/content/ComponentName;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-static {p4}, Lcom/d0j/engine/vm/VMHookInstaller;->proxyActivity(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 16
    const-string v1, "vmPackage"

    iget-object v2, p2, Lcom/d0j/engine/vm/VMRegisteredApp;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 17
    const-string v1, "vmActivity"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 18
    const-string v1, "processIndex"

    invoke-virtual {v0, v1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 19
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 21
    :try_start_0
    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 22
    const/4 v1, 0x1

    return v1

    .line 23
    :catch_0
    move-exception v1

    .line 24
    .local v1, "ignored":Ljava/lang/Exception;
    const/4 v2, 0x0

    return v2
.end method

.method public stop(Ljava/lang/String;)V
    .locals 0
    .param p1, "packageName"    # Ljava/lang/String;

    .line 28
    return-void
.end method
