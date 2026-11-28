.class public final Lcom/d0j/engine/vm/VMLifecycleMonitor;
.super Ljava/lang/Object;
.source "VMLifecycleMonitor.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# static fields
.field private static final INSTALLED:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final app:Landroid/content/Context;

.field private final process:I

.field private resumed:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 15
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 16
    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/d0j/engine/vm/VMLifecycleMonitor;->INSTALLED:Ljava/util/Set;

    .line 15
    return-void
.end method

.method private constructor <init>(Landroid/content/Context;I)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "process"    # I

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/d0j/engine/vm/VMLifecycleMonitor;->app:Landroid/content/Context;

    .line 24
    iput p2, p0, Lcom/d0j/engine/vm/VMLifecycleMonitor;->process:I

    .line 25
    return-void
.end method

.method public static install(Landroid/content/Context;I)V
    .locals 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "process"    # I

    .line 28
    const/4 v0, 0x3

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 29
    .local v0, "slot":I
    sget-object v1, Lcom/d0j/engine/vm/VMLifecycleMonitor;->INSTALLED:Ljava/util/Set;

    monitor-enter v1

    .line 30
    :try_start_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    monitor-exit v1

    return-void

    .line 31
    :cond_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 32
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 34
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    check-cast v1, Landroid/app/Application;

    .line 35
    .local v1, "application":Landroid/app/Application;
    new-instance v2, Lcom/d0j/engine/vm/VMLifecycleMonitor;

    invoke-direct {v2, v1, v0}, Lcom/d0j/engine/vm/VMLifecycleMonitor;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v1, v2}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 38
    .end local v1    # "application":Landroid/app/Application;
    goto :goto_0

    .line 36
    :catchall_0
    move-exception v1

    move-object v2, v1

    .line 37
    .local v2, "ignored":Ljava/lang/Throwable;
    sget-object v3, Lcom/d0j/engine/vm/VMLifecycleMonitor;->INSTALLED:Ljava/util/Set;

    monitor-enter v3

    :try_start_2
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    monitor-exit v3

    .line 39
    .end local v2    # "ignored":Ljava/lang/Throwable;
    :goto_0
    return-void

    .line 37
    .restart local v2    # "ignored":Ljava/lang/Throwable;
    :catchall_1
    move-exception v1

    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1

    .line 32
    .end local v2    # "ignored":Ljava/lang/Throwable;
    :catchall_2
    move-exception v2

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    throw v2
.end method

.method private report(Ljava/lang/String;Landroid/app/Activity;)V
    .locals 6
    .param p1, "event"    # Ljava/lang/String;
    .param p2, "activity"    # Landroid/app/Activity;

    .line 71
    const-string v0, ""

    if-nez p2, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-virtual {p2}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 74
    .local v1, "activityPackage":Ljava/lang/String;
    :goto_0
    iget v2, p0, Lcom/d0j/engine/vm/VMLifecycleMonitor;->process:I

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/d0j/engine/vm/VMLifecycleMonitor;->app:Landroid/content/Context;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-void

    .line 75
    :cond_1
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 76
    .local v2, "args":Landroid/os/Bundle;
    const-string v3, "op"

    const-string v4, "hostActivity"

    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    const-string v3, "event"

    invoke-virtual {v2, v3, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    const-string v3, "packageName"

    invoke-virtual {v2, v3, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    const-string v3, "activityName"

    if-nez p2, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-virtual {v2, v3, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    const-string v0, "process"

    iget v3, p0, Lcom/d0j/engine/vm/VMLifecycleMonitor;->process:I

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 81
    const-string v0, "resumed"

    iget v3, p0, Lcom/d0j/engine/vm/VMLifecycleMonitor;->resumed:I

    const/4 v4, 0x0

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 82
    iget-object v0, p0, Lcom/d0j/engine/vm/VMLifecycleMonitor;->app:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 83
    .local v0, "resolver":Landroid/content/ContentResolver;
    if-eqz v0, :cond_3

    iget-object v3, p0, Lcom/d0j/engine/vm/VMLifecycleMonitor;->app:Landroid/content/Context;

    invoke-static {v3}, Lcom/d0j/engine/vm/SystemCallProvider;->uri(Landroid/content/Context;)Landroid/net/Uri;

    move-result-object v3

    const-string v4, "VM"

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v4, v5, v2}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 84
    .end local v0    # "resolver":Landroid/content/ContentResolver;
    .end local v1    # "activityPackage":Ljava/lang/String;
    .end local v2    # "args":Landroid/os/Bundle;
    :catchall_0
    move-exception v0

    :cond_3
    :goto_2
    nop

    .line 85
    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 1
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "savedInstanceState"    # Landroid/os/Bundle;

    .line 42
    const-string v0, "create"

    invoke-direct {p0, v0, p1}, Lcom/d0j/engine/vm/VMLifecycleMonitor;->report(Ljava/lang/String;Landroid/app/Activity;)V

    .line 43
    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 1
    .param p1, "activity"    # Landroid/app/Activity;

    .line 66
    const-string v0, "destroy"

    invoke-direct {p0, v0, p1}, Lcom/d0j/engine/vm/VMLifecycleMonitor;->report(Ljava/lang/String;Landroid/app/Activity;)V

    .line 67
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;

    .line 55
    iget v0, p0, Lcom/d0j/engine/vm/VMLifecycleMonitor;->resumed:I

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/d0j/engine/vm/VMLifecycleMonitor;->resumed:I

    .line 56
    const-string v0, "pause"

    invoke-direct {p0, v0, p1}, Lcom/d0j/engine/vm/VMLifecycleMonitor;->report(Ljava/lang/String;Landroid/app/Activity;)V

    .line 57
    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;

    .line 50
    const/4 v0, 0x0

    iget v1, p0, Lcom/d0j/engine/vm/VMLifecycleMonitor;->resumed:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/d0j/engine/vm/VMLifecycleMonitor;->resumed:I

    .line 51
    const-string v0, "resume"

    invoke-direct {p0, v0, p1}, Lcom/d0j/engine/vm/VMLifecycleMonitor;->report(Ljava/lang/String;Landroid/app/Activity;)V

    .line 52
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "outState"    # Landroid/os/Bundle;

    .line 63
    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 1
    .param p1, "activity"    # Landroid/app/Activity;

    .line 46
    const-string v0, "start"

    invoke-direct {p0, v0, p1}, Lcom/d0j/engine/vm/VMLifecycleMonitor;->report(Ljava/lang/String;Landroid/app/Activity;)V

    .line 47
    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 1
    .param p1, "activity"    # Landroid/app/Activity;

    .line 60
    const-string v0, "stop"

    invoke-direct {p0, v0, p1}, Lcom/d0j/engine/vm/VMLifecycleMonitor;->report(Ljava/lang/String;Landroid/app/Activity;)V

    .line 61
    return-void
.end method
