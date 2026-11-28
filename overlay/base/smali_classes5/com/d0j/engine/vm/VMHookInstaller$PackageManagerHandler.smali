.class final Lcom/d0j/engine/vm/VMHookInstaller$PackageManagerHandler;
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
    name = "PackageManagerHandler"
.end annotation


# instance fields
.field private final base:Ljava/lang/Object;

.field private final context:Landroid/content/Context;


# direct methods
.method constructor <init>(Ljava/lang/Object;Landroid/content/Context;)V
    .locals 0
    .param p1, "base"    # Ljava/lang/Object;
    .param p2, "context"    # Landroid/content/Context;

    .line 283
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 284
    iput-object p1, p0, Lcom/d0j/engine/vm/VMHookInstaller$PackageManagerHandler;->base:Ljava/lang/Object;

    .line 285
    iput-object p2, p0, Lcom/d0j/engine/vm/VMHookInstaller$PackageManagerHandler;->context:Landroid/content/Context;

    .line 286
    return-void
.end method

.method private activityInfo(Lcom/d0j/engine/vm/VMRegisteredApp;[Ljava/lang/Object;)Landroid/content/pm/ActivityInfo;
    .locals 3
    .param p1, "app"    # Lcom/d0j/engine/vm/VMRegisteredApp;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 347
    new-instance v0, Landroid/content/pm/ActivityInfo;

    invoke-direct {v0}, Landroid/content/pm/ActivityInfo;-><init>()V

    .line 348
    .local v0, "info":Landroid/content/pm/ActivityInfo;
    iget-object v1, p1, Lcom/d0j/engine/vm/VMRegisteredApp;->packageName:Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 349
    invoke-direct {p0, p1}, Lcom/d0j/engine/vm/VMHookInstaller$PackageManagerHandler;->applicationInfo(Lcom/d0j/engine/vm/VMRegisteredApp;)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iput-object v1, v0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 350
    const/4 v1, 0x1

    iput-boolean v1, v0, Landroid/content/pm/ActivityInfo;->exported:Z

    .line 351
    const/4 v2, 0x2

    iput v2, v0, Landroid/content/pm/ActivityInfo;->launchMode:I

    .line 352
    iput v1, v0, Landroid/content/pm/ActivityInfo;->screenOrientation:I

    .line 353
    if-eqz p2, :cond_0

    array-length v1, p2

    if-lez v1, :cond_0

    const/4 v1, 0x0

    aget-object v2, p2, v1

    instance-of v2, v2, Landroid/content/ComponentName;

    if-eqz v2, :cond_0

    .line 354
    aget-object v1, p2, v1

    check-cast v1, Landroid/content/ComponentName;

    invoke-virtual {v1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    goto :goto_0

    .line 356
    :cond_0
    iget-object v1, p1, Lcom/d0j/engine/vm/VMRegisteredApp;->launchActivity:Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    .line 358
    :goto_0
    return-object v0
.end method

.method private applicationInfo(Lcom/d0j/engine/vm/VMRegisteredApp;)Landroid/content/pm/ApplicationInfo;
    .locals 5
    .param p1, "app"    # Lcom/d0j/engine/vm/VMRegisteredApp;

    .line 334
    new-instance v0, Landroid/content/pm/ApplicationInfo;

    invoke-direct {v0}, Landroid/content/pm/ApplicationInfo;-><init>()V

    .line 335
    .local v0, "info":Landroid/content/pm/ApplicationInfo;
    iget-object v1, p1, Lcom/d0j/engine/vm/VMRegisteredApp;->packageName:Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 336
    iget-object v1, p1, Lcom/d0j/engine/vm/VMRegisteredApp;->apkPath:Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    .line 337
    iget-object v1, p1, Lcom/d0j/engine/vm/VMRegisteredApp;->apkPath:Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->publicSourceDir:Ljava/lang/String;

    .line 338
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/d0j/engine/vm/VMHookInstaller$PackageManagerHandler;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "vm/libs/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p1, Lcom/d0j/engine/vm/VMRegisteredApp;->packageName:Ljava/lang/String;

    .line 339
    invoke-static {v4}, Lcom/d0j/engine/vm/VMHookInstaller;->-$$Nest$smsafe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    .line 340
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    iput v1, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 341
    const/4 v1, 0x1

    iput-boolean v1, v0, Landroid/content/pm/ApplicationInfo;->enabled:Z

    .line 342
    iget-object v1, p1, Lcom/d0j/engine/vm/VMRegisteredApp;->label:Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/ApplicationInfo;->nonLocalizedLabel:Ljava/lang/CharSequence;

    .line 343
    return-object v0
.end method

.method private lookup([Ljava/lang/Object;)Lcom/d0j/engine/vm/VMRegisteredApp;
    .locals 5
    .param p1, "args"    # [Ljava/lang/Object;

    .line 306
    const/4 v0, 0x0

    if-eqz p1, :cond_6

    array-length v1, p1

    if-nez v1, :cond_0

    goto :goto_2

    .line 307
    :cond_0
    const/4 v1, 0x0

    aget-object v1, p1, v1

    .line 308
    .local v1, "first":Ljava/lang/Object;
    const/4 v2, 0x0

    .line 309
    .local v2, "pkg":Ljava/lang/String;
    instance-of v3, v1, Ljava/lang/String;

    if-eqz v3, :cond_1

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    goto :goto_0

    .line 310
    :cond_1
    instance-of v3, v1, Landroid/content/ComponentName;

    if-eqz v3, :cond_2

    move-object v3, v1

    check-cast v3, Landroid/content/ComponentName;

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 311
    :cond_2
    instance-of v3, v1, Landroid/content/Intent;

    if-eqz v3, :cond_4

    .line 312
    move-object v3, v1

    check-cast v3, Landroid/content/Intent;

    invoke-virtual {v3}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v3

    .line 313
    .local v3, "explicit":Ljava/lang/String;
    if-nez v3, :cond_3

    move-object v4, v1

    check-cast v4, Landroid/content/Intent;

    invoke-virtual {v4}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 314
    move-object v4, v1

    check-cast v4, Landroid/content/Intent;

    invoke-virtual {v4}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 316
    :cond_3
    move-object v2, v3

    .line 318
    .end local v3    # "explicit":Ljava/lang/String;
    :cond_4
    :goto_0
    if-nez v2, :cond_5

    goto :goto_1

    :cond_5
    iget-object v0, p0, Lcom/d0j/engine/vm/VMHookInstaller$PackageManagerHandler;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/d0j/engine/vm/VMCore;->get(Landroid/content/Context;)Lcom/d0j/engine/vm/VMCore;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/d0j/engine/vm/VMCore;->getApp(Ljava/lang/String;)Lcom/d0j/engine/vm/VMRegisteredApp;

    move-result-object v0

    :goto_1
    return-object v0

    .line 306
    .end local v1    # "first":Ljava/lang/Object;
    .end local v2    # "pkg":Ljava/lang/String;
    :cond_6
    :goto_2
    return-object v0
.end method

.method private packageInfo(Lcom/d0j/engine/vm/VMRegisteredApp;)Landroid/content/pm/PackageInfo;
    .locals 5
    .param p1, "app"    # Lcom/d0j/engine/vm/VMRegisteredApp;

    .line 362
    new-instance v0, Landroid/content/pm/PackageInfo;

    invoke-direct {v0}, Landroid/content/pm/PackageInfo;-><init>()V

    .line 363
    .local v0, "info":Landroid/content/pm/PackageInfo;
    iget-object v1, p1, Lcom/d0j/engine/vm/VMRegisteredApp;->packageName:Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 364
    iget-object v1, p1, Lcom/d0j/engine/vm/VMRegisteredApp;->versionName:Ljava/lang/String;

    iput-object v1, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 365
    iget-wide v1, p1, Lcom/d0j/engine/vm/VMRegisteredApp;->versionCode:J

    long-to-int v2, v1

    iput v2, v0, Landroid/content/pm/PackageInfo;->versionCode:I

    .line 366
    invoke-direct {p0, p1}, Lcom/d0j/engine/vm/VMHookInstaller$PackageManagerHandler;->applicationInfo(Lcom/d0j/engine/vm/VMRegisteredApp;)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iput-object v1, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 367
    iget-object v1, p1, Lcom/d0j/engine/vm/VMRegisteredApp;->activities:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Landroid/content/pm/ActivityInfo;

    .line 368
    .local v1, "activities":[Landroid/content/pm/ActivityInfo;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_0

    .line 369
    new-instance v3, Landroid/content/pm/ActivityInfo;

    invoke-direct {v3}, Landroid/content/pm/ActivityInfo;-><init>()V

    .line 370
    .local v3, "activity":Landroid/content/pm/ActivityInfo;
    iget-object v4, p1, Lcom/d0j/engine/vm/VMRegisteredApp;->packageName:Ljava/lang/String;

    iput-object v4, v3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 371
    iget-object v4, p1, Lcom/d0j/engine/vm/VMRegisteredApp;->activities:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    iput-object v4, v3, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    .line 372
    iget-object v4, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iput-object v4, v3, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 373
    const/4 v4, 0x1

    iput-boolean v4, v3, Landroid/content/pm/ActivityInfo;->exported:Z

    .line 374
    aput-object v3, v1, v2

    .line 368
    .end local v3    # "activity":Landroid/content/pm/ActivityInfo;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 376
    .end local v2    # "i":I
    :cond_0
    iput-object v1, v0, Landroid/content/pm/PackageInfo;->activities:[Landroid/content/pm/ActivityInfo;

    .line 377
    return-object v0
.end method

.method private synthesize(Ljava/lang/String;Lcom/d0j/engine/vm/VMRegisteredApp;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "app"    # Lcom/d0j/engine/vm/VMRegisteredApp;
    .param p3, "args"    # [Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 322
    const-string v0, "getApplicationInfo"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p2}, Lcom/d0j/engine/vm/VMHookInstaller$PackageManagerHandler;->applicationInfo(Lcom/d0j/engine/vm/VMRegisteredApp;)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    return-object v0

    .line 323
    :cond_0
    const-string v0, "getActivityInfo"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0, p2, p3}, Lcom/d0j/engine/vm/VMHookInstaller$PackageManagerHandler;->activityInfo(Lcom/d0j/engine/vm/VMRegisteredApp;[Ljava/lang/Object;)Landroid/content/pm/ActivityInfo;

    move-result-object v0

    return-object v0

    .line 324
    :cond_1
    const-string v0, "getPackageInfo"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0, p2}, Lcom/d0j/engine/vm/VMHookInstaller$PackageManagerHandler;->packageInfo(Lcom/d0j/engine/vm/VMRegisteredApp;)Landroid/content/pm/PackageInfo;

    move-result-object v0

    return-object v0

    .line 325
    :cond_2
    const-string v0, "resolveActivity"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 326
    new-instance v0, Landroid/content/pm/ResolveInfo;

    invoke-direct {v0}, Landroid/content/pm/ResolveInfo;-><init>()V

    .line 327
    .local v0, "info":Landroid/content/pm/ResolveInfo;
    invoke-direct {p0, p2, p3}, Lcom/d0j/engine/vm/VMHookInstaller$PackageManagerHandler;->activityInfo(Lcom/d0j/engine/vm/VMRegisteredApp;[Ljava/lang/Object;)Landroid/content/pm/ActivityInfo;

    move-result-object v1

    iput-object v1, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 328
    return-object v0

    .line 330
    .end local v0    # "info":Landroid/content/pm/ResolveInfo;
    :cond_3
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p1, "proxy"    # Ljava/lang/Object;
    .param p2, "method"    # Ljava/lang/reflect/Method;
    .param p3, "args"    # [Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 289
    invoke-direct {p0, p3}, Lcom/d0j/engine/vm/VMHookInstaller$PackageManagerHandler;->lookup([Ljava/lang/Object;)Lcom/d0j/engine/vm/VMRegisteredApp;

    move-result-object v0

    .line 290
    .local v0, "app":Lcom/d0j/engine/vm/VMRegisteredApp;
    if-eqz v0, :cond_1

    .line 292
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, v0, p3}, Lcom/d0j/engine/vm/VMHookInstaller$PackageManagerHandler;->synthesize(Ljava/lang/String;Lcom/d0j/engine/vm/VMRegisteredApp;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 293
    .local v1, "synthetic":Ljava/lang/Object;
    if-eqz v1, :cond_0

    return-object v1

    .line 296
    .end local v1    # "synthetic":Ljava/lang/Object;
    :cond_0
    goto :goto_0

    .line 294
    :catchall_0
    move-exception v1

    .line 299
    :cond_1
    :goto_0
    :try_start_1
    iget-object v1, p0, Lcom/d0j/engine/vm/VMHookInstaller$PackageManagerHandler;->base:Ljava/lang/Object;

    invoke-virtual {p2, v1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v1

    .line 300
    :catch_0
    move-exception v1

    .line 301
    .local v1, "e":Ljava/lang/reflect/InvocationTargetException;
    invoke-virtual {v1}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    throw v2
.end method
