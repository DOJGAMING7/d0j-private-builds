.class final Lcom/d0j/engine/vm/VMGameHost$GameContext;
.super Landroid/content/ContextWrapper;
.source "VMGameHost.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d0j/engine/vm/VMGameHost;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "GameContext"
.end annotation


# instance fields
.field private application:Landroid/app/Application;

.field private final hostPackageName:Ljava/lang/String;

.field private final info:Landroid/content/pm/ApplicationInfo;

.field private final loader:Ljava/lang/ClassLoader;

.field private final resources:Landroid/content/res/Resources;

.field private theme:Landroid/content/res/Resources$Theme;

.field private themedContext:Landroid/content/Context;


# direct methods
.method static bridge synthetic -$$Nest$fputapplication(Lcom/d0j/engine/vm/VMGameHost$GameContext;Landroid/app/Application;)V
    .locals 0

    iput-object p1, p0, Lcom/d0j/engine/vm/VMGameHost$GameContext;->application:Landroid/app/Application;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/content/pm/ApplicationInfo;Ljava/lang/ClassLoader;Landroid/content/res/Resources;)V
    .locals 0
    .param p1, "base"    # Landroid/content/Context;
    .param p2, "hostPackageName"    # Ljava/lang/String;
    .param p3, "gamePackageName"    # Ljava/lang/String;
    .param p4, "info"    # Landroid/content/pm/ApplicationInfo;
    .param p5, "loader"    # Ljava/lang/ClassLoader;
    .param p6, "resources"    # Landroid/content/res/Resources;

    .line 402
    invoke-direct {p0, p1}, Landroid/content/ContextWrapper;-><init>(Landroid/content/Context;)V

    .line 405
    iput-object p2, p0, Lcom/d0j/engine/vm/VMGameHost$GameContext;->hostPackageName:Ljava/lang/String;

    .line 406
    iput-object p4, p0, Lcom/d0j/engine/vm/VMGameHost$GameContext;->info:Landroid/content/pm/ApplicationInfo;

    .line 407
    iput-object p5, p0, Lcom/d0j/engine/vm/VMGameHost$GameContext;->loader:Ljava/lang/ClassLoader;

    .line 408
    iput-object p6, p0, Lcom/d0j/engine/vm/VMGameHost$GameContext;->resources:Landroid/content/res/Resources;

    .line 409
    return-void
.end method


# virtual methods
.method public getApplicationContext()Landroid/content/Context;
    .locals 1

    .line 419
    iget-object v0, p0, Lcom/d0j/engine/vm/VMGameHost$GameContext;->application:Landroid/app/Application;

    if-nez v0, :cond_0

    move-object v0, p0

    :cond_0
    return-object v0
.end method

.method public getApplicationInfo()Landroid/content/pm/ApplicationInfo;
    .locals 1

    .line 417
    iget-object v0, p0, Lcom/d0j/engine/vm/VMGameHost$GameContext;->info:Landroid/content/pm/ApplicationInfo;

    return-object v0
.end method

.method public getAssets()Landroid/content/res/AssetManager;
    .locals 1

    .line 415
    iget-object v0, p0, Lcom/d0j/engine/vm/VMGameHost$GameContext;->resources:Landroid/content/res/Resources;

    invoke-virtual {v0}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    return-object v0
.end method

.method public getClassLoader()Ljava/lang/ClassLoader;
    .locals 1

    .line 418
    iget-object v0, p0, Lcom/d0j/engine/vm/VMGameHost$GameContext;->loader:Ljava/lang/ClassLoader;

    return-object v0
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 1

    .line 416
    iget-object v0, p0, Lcom/d0j/engine/vm/VMGameHost$GameContext;->hostPackageName:Ljava/lang/String;

    return-object v0
.end method

.method public getResources()Landroid/content/res/Resources;
    .locals 1

    .line 411
    iget-object v0, p0, Lcom/d0j/engine/vm/VMGameHost$GameContext;->resources:Landroid/content/res/Resources;

    return-object v0
.end method

.method public getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .param p1, "name"    # Ljava/lang/String;

    .line 423
    invoke-super {p0, p1}, Landroid/content/ContextWrapper;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 424
    .local v0, "service":Ljava/lang/Object;
    const-string v1, "layout_inflater"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    instance-of v1, v0, Landroid/view/LayoutInflater;

    if-eqz v1, :cond_1

    .line 425
    iget-object v1, p0, Lcom/d0j/engine/vm/VMGameHost$GameContext;->themedContext:Landroid/content/Context;

    if-nez v1, :cond_0

    move-object v1, p0

    .line 426
    .local v1, "target":Landroid/content/Context;
    :cond_0
    move-object v2, v0

    check-cast v2, Landroid/view/LayoutInflater;

    invoke-virtual {v2, v1}, Landroid/view/LayoutInflater;->cloneInContext(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    return-object v2

    .line 428
    .end local v1    # "target":Landroid/content/Context;
    :cond_1
    return-object v0
.end method

.method public getTheme()Landroid/content/res/Resources$Theme;
    .locals 1

    .line 413
    iget-object v0, p0, Lcom/d0j/engine/vm/VMGameHost$GameContext;->theme:Landroid/content/res/Resources$Theme;

    if-nez v0, :cond_0

    invoke-super {p0}, Landroid/content/ContextWrapper;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method setThemedContext(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .line 398
    iput-object p1, p0, Lcom/d0j/engine/vm/VMGameHost$GameContext;->themedContext:Landroid/content/Context;

    return-void
.end method
