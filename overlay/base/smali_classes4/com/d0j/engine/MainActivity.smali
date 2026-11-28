.class public Lcom/d0j/engine/MainActivity;
.super Lcom/getcapacitor/BridgeActivity;
.source "MainActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Lcom/getcapacitor/BridgeActivity;-><init>()V

    return-void
.end method

.method private consumeOpenMenuIntent()V
    .locals 4

    .line 35
    invoke-virtual {p0}, Lcom/d0j/engine/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 36
    .local v0, "intent":Landroid/content/Intent;
    if-eqz v0, :cond_2

    const/4 v1, 0x0

    const-string v2, "openMenu"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 37
    :cond_0
    invoke-virtual {v0, v2}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 39
    :try_start_0
    invoke-virtual {p0}, Lcom/d0j/engine/MainActivity;->getBridge()Lcom/getcapacitor/Bridge;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 40
    invoke-virtual {p0}, Lcom/d0j/engine/MainActivity;->getBridge()Lcom/getcapacitor/Bridge;

    move-result-object v1

    const-string v2, "if (window.__d0jOpenModMenu) window.__d0jOpenModMenu();"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/getcapacitor/Bridge;->eval(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 42
    :catch_0
    move-exception v1

    :cond_1
    :goto_0
    nop

    .line 43
    return-void

    .line 36
    :cond_2
    :goto_1
    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 1
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 14
    const-class v0, Lcom/d0j/engine/D0JNativePlugin;

    invoke-virtual {p0, v0}, Lcom/d0j/engine/MainActivity;->registerPlugin(Ljava/lang/Class;)V

    .line 15
    invoke-super {p0, p1}, Lcom/getcapacitor/BridgeActivity;->onCreate(Landroid/os/Bundle;)V

    .line 17
    const/4 v0, 0x0

    :try_start_0
    invoke-static {v0}, Landroid/webkit/WebView;->setWebContentsDebuggingEnabled(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 18
    :goto_0
    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    .line 19
    :goto_1
    invoke-direct {p0}, Lcom/d0j/engine/MainActivity;->consumeOpenMenuIntent()V

    .line 20
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 0
    .param p1, "intent"    # Landroid/content/Intent;

    .line 24
    invoke-super {p0, p1}, Lcom/getcapacitor/BridgeActivity;->onNewIntent(Landroid/content/Intent;)V

    .line 25
    invoke-virtual {p0, p1}, Lcom/d0j/engine/MainActivity;->setIntent(Landroid/content/Intent;)V

    .line 26
    return-void
.end method

.method public onResume()V
    .locals 0

    .line 30
    invoke-super {p0}, Lcom/getcapacitor/BridgeActivity;->onResume()V

    .line 31
    invoke-direct {p0}, Lcom/d0j/engine/MainActivity;->consumeOpenMenuIntent()V

    .line 32
    return-void
.end method
