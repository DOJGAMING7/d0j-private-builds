.class public Lcom/d0j/engine/vm/SystemCallProvider;
.super Landroid/content/ContentProvider;
.source "SystemCallProvider.java"


# static fields
.field public static final AUTHORITY_SUFFIX:Ljava/lang/String; = ".vmcall"

.field private static final HOST_LOCK:Ljava/lang/Object;

.field public static final METHOD:Ljava/lang/String; = "VM"

.field private static hostActivity:Ljava/lang/String;

.field private static hostEvent:Ljava/lang/String;

.field private static hostLastAt:J

.field private static hostPackage:Ljava/lang/String;

.field private static hostResumed:I

.field private static input:Lcom/d0j/engine/vm/VMInputInjector;

.field private static probe:Lcom/d0j/engine/vm/VMStateProbe;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 270
    new-instance v0, Lcom/d0j/engine/vm/VMNoopInputInjector;

    invoke-direct {v0}, Lcom/d0j/engine/vm/VMNoopInputInjector;-><init>()V

    sput-object v0, Lcom/d0j/engine/vm/SystemCallProvider;->input:Lcom/d0j/engine/vm/VMInputInjector;

    .line 275
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/d0j/engine/vm/SystemCallProvider;->HOST_LOCK:Ljava/lang/Object;

    .line 278
    const-string v0, ""

    sput-object v0, Lcom/d0j/engine/vm/SystemCallProvider;->hostPackage:Ljava/lang/String;

    .line 279
    sput-object v0, Lcom/d0j/engine/vm/SystemCallProvider;->hostActivity:Ljava/lang/String;

    .line 280
    const-string v0, "NONE"

    sput-object v0, Lcom/d0j/engine/vm/SystemCallProvider;->hostEvent:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    return-void
.end method

.method private activate(Landroid/os/Bundle;Lcom/d0j/engine/vm/VMCore;Landroid/os/Bundle;)V
    .locals 8
    .param p1, "out"    # Landroid/os/Bundle;
    .param p2, "core"    # Lcom/d0j/engine/vm/VMCore;
    .param p3, "args"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 232
    const-string v0, "packageName"

    const-string v1, ""

    invoke-virtual {p3, v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 233
    .local v2, "pkg":Ljava/lang/String;
    const-string v3, "processIndex"

    const/4 v4, 0x0

    invoke-virtual {p3, v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 234
    .local v3, "index":I
    invoke-static {}, Lcom/d0j/engine/vm/VMRuntime;->get()Lcom/d0j/engine/vm/VMInstrumentation;

    move-result-object v5

    .line 235
    .local v5, "instrumentation":Lcom/d0j/engine/vm/VMInstrumentation;
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 236
    .local v6, "value":Lorg/json/JSONObject;
    invoke-virtual {v6, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 237
    invoke-virtual {p2, v2}, Lcom/d0j/engine/vm/VMCore;->getApp(Ljava/lang/String;)Lcom/d0j/engine/vm/VMRegisteredApp;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v4, 0x1

    :cond_0
    const-string v0, "registered"

    invoke-virtual {v6, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 238
    const-string v0, "activityName"

    invoke-virtual {p3, v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "activity"

    invoke-virtual {v6, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 239
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ":p"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "process"

    invoke-virtual {v6, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 240
    invoke-interface {v5}, Lcom/d0j/engine/vm/VMInstrumentation;->isReady()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "HOOK_ATTACHED"

    goto :goto_0

    :cond_1
    const-string v0, "STUB_ONLY"

    :goto_0
    const-string v4, "state"

    invoke-virtual {v6, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 241
    invoke-interface {v5}, Lcom/d0j/engine/vm/VMInstrumentation;->isReady()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    invoke-interface {v5}, Lcom/d0j/engine/vm/VMInstrumentation;->missingReason()Ljava/lang/String;

    move-result-object v1

    :goto_1
    const-string v0, "reason"

    invoke-virtual {v6, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 242
    const-string v1, "json"

    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1, v1, v7}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 243
    invoke-virtual {v6, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v4, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 244
    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 245
    const-string v0, "ready"

    invoke-interface {v5}, Lcom/d0j/engine/vm/VMInstrumentation;->isReady()Z

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 246
    return-void
.end method

.method private daemon(Landroid/os/Bundle;Z)V
    .locals 4
    .param p1, "out"    # Landroid/os/Bundle;
    .param p2, "start"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 249
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/d0j/engine/vm/SystemCallProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/d0j/engine/vm/VMDaemonService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 250
    .local v0, "intent":Landroid/content/Intent;
    if-eqz p2, :cond_0

    const-string v1, "com.d0j.engine.vm.START_DAEMON"

    goto :goto_0

    :cond_0
    const-string v1, "com.d0j.engine.vm.STOP_DAEMON"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 251
    if-eqz p2, :cond_1

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_1

    .line 252
    invoke-virtual {p0}, Lcom/d0j/engine/vm/SystemCallProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_1

    .line 254
    :cond_1
    invoke-virtual {p0}, Lcom/d0j/engine/vm/SystemCallProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 256
    :goto_1
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 257
    .local v1, "value":Lorg/json/JSONObject;
    const-string v2, "started"

    invoke-virtual {v1, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 258
    if-eqz p2, :cond_2

    const-string v2, "DAEMON_STARTING"

    goto :goto_2

    :cond_2
    const-string v2, "DAEMON_STOPPING"

    :goto_2
    const-string v3, "state"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 259
    invoke-static {p1, v1}, Lcom/d0j/engine/vm/SystemCallProvider;->putJson(Landroid/os/Bundle;Lorg/json/JSONObject;)V

    .line 260
    return-void
.end method

.method private handleState(Landroid/os/Bundle;)V
    .locals 5
    .param p1, "out"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 391
    invoke-static {}, Lcom/d0j/engine/vm/VMStateHub;->get()Lcom/d0j/engine/vm/VMStateProvider;

    move-result-object v0

    .line 392
    .local v0, "provider":Lcom/d0j/engine/vm/VMStateProvider;
    invoke-interface {v0}, Lcom/d0j/engine/vm/VMStateProvider;->read()Lcom/d0j/engine/vm/VMStateSnapshot;

    move-result-object v1

    .line 393
    .local v1, "snapshot":Lcom/d0j/engine/vm/VMStateSnapshot;
    invoke-virtual {v1}, Lcom/d0j/engine/vm/VMStateSnapshot;->toJson()Lorg/json/JSONObject;

    move-result-object v2

    .line 394
    .local v2, "value":Lorg/json/JSONObject;
    const-string v3, "provider"

    invoke-interface {v0}, Lcom/d0j/engine/vm/VMStateProvider;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 395
    const-string v3, "providerReady"

    invoke-interface {v0}, Lcom/d0j/engine/vm/VMStateProvider;->isReady()Z

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 396
    const-string v3, "providerReason"

    invoke-interface {v0}, Lcom/d0j/engine/vm/VMStateProvider;->reason()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 397
    const-string v3, "json"

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v3, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 398
    invoke-virtual {v1}, Lcom/d0j/engine/vm/VMStateSnapshot;->isComplete()Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "STATE_COMPLETE"

    goto :goto_0

    :cond_0
    const-string v3, "STATE_INCOMPLETE"

    :goto_0
    const-string v4, "state"

    invoke-virtual {p1, v4, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 399
    const-string v3, "reason"

    invoke-interface {v0}, Lcom/d0j/engine/vm/VMStateProvider;->reason()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v3, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 400
    const-string v3, "ready"

    invoke-virtual {v1}, Lcom/d0j/engine/vm/VMStateSnapshot;->isComplete()Z

    move-result v4

    invoke-virtual {p1, v3, v4}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 401
    return-void
.end method

.method private static hasUsageAccess(Landroid/content/Context;)Z
    .locals 5
    .param p0, "context"    # Landroid/content/Context;

    .line 359
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "appops"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/AppOpsManager;

    .line 360
    .local v1, "ops":Landroid/app/AppOpsManager;
    if-nez v1, :cond_0

    return v0

    .line 361
    :cond_0
    const-string v2, "android:get_usage_stats"

    .line 362
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v3

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 361
    invoke-virtual {v1, v2, v3, v4}, Landroid/app/AppOpsManager;->checkOpNoThrow(Ljava/lang/String;ILjava/lang/String;)I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 363
    .local v2, "mode":I
    if-nez v2, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0

    .line 364
    .end local v1    # "ops":Landroid/app/AppOpsManager;
    .end local v2    # "mode":I
    :catchall_0
    move-exception v1

    .line 365
    .local v1, "ignored":Ljava/lang/Throwable;
    return v0
.end method

.method private noteHostActivity(Landroid/os/Bundle;)Lorg/json/JSONObject;
    .locals 5
    .param p1, "args"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 283
    const-string v0, "event"

    const-string v1, "unknown"

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 284
    .local v0, "event":Ljava/lang/String;
    const-string v1, "resumed"

    sget v2, Lcom/d0j/engine/vm/SystemCallProvider;->hostResumed:I

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 285
    .local v1, "resumed":I
    sget-object v2, Lcom/d0j/engine/vm/SystemCallProvider;->HOST_LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 286
    const/16 v3, 0x10

    :try_start_0
    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v4, 0x0

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    sput v3, Lcom/d0j/engine/vm/SystemCallProvider;->hostResumed:I

    .line 287
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sput-wide v3, Lcom/d0j/engine/vm/SystemCallProvider;->hostLastAt:J

    .line 288
    const-string v3, "packageName"

    sget-object v4, Lcom/d0j/engine/vm/SystemCallProvider;->hostPackage:Ljava/lang/String;

    invoke-virtual {p1, v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/d0j/engine/vm/SystemCallProvider;->hostPackage:Ljava/lang/String;

    .line 289
    const-string v3, "activityName"

    sget-object v4, Lcom/d0j/engine/vm/SystemCallProvider;->hostActivity:Ljava/lang/String;

    invoke-virtual {p1, v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/d0j/engine/vm/SystemCallProvider;->hostActivity:Ljava/lang/String;

    .line 290
    sput-object v0, Lcom/d0j/engine/vm/SystemCallProvider;->hostEvent:Ljava/lang/String;

    .line 291
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 292
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 293
    .local v2, "value":Lorg/json/JSONObject;
    const-string v3, "recorded"

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 294
    const-string v3, "event"

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 295
    const-string v3, "resumed"

    sget v4, Lcom/d0j/engine/vm/SystemCallProvider;->hostResumed:I

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 296
    const-string v3, "state"

    sget v4, Lcom/d0j/engine/vm/SystemCallProvider;->hostResumed:I

    if-lez v4, :cond_0

    const-string v4, "GAME_FOREGROUND"

    goto :goto_0

    :cond_0
    const-string v4, "GAME_BACKGROUND"

    :goto_0
    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 297
    return-object v2

    .line 291
    .end local v2    # "value":Lorg/json/JSONObject;
    :catchall_0
    move-exception v3

    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v3
.end method

.method private probe()Lcom/d0j/engine/vm/VMStateProbe;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/d0j/engine/vm/VMCore$VMException;
        }
    .end annotation

    .line 404
    sget-object v0, Lcom/d0j/engine/vm/SystemCallProvider;->probe:Lcom/d0j/engine/vm/VMStateProbe;

    if-nez v0, :cond_2

    .line 405
    invoke-static {}, Lcom/d0j/engine/vm/VMStateHub;->get()Lcom/d0j/engine/vm/VMStateProvider;

    move-result-object v0

    .line 406
    .local v0, "provider":Lcom/d0j/engine/vm/VMStateProvider;
    instance-of v1, v0, Lcom/d0j/engine/vm/VMProbeStateProvider;

    if-eqz v1, :cond_0

    .line 407
    move-object v1, v0

    check-cast v1, Lcom/d0j/engine/vm/VMProbeStateProvider;

    invoke-virtual {v1}, Lcom/d0j/engine/vm/VMProbeStateProvider;->reader()Lcom/d0j/engine/vm/VMMemoryReader;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 408
    .local v1, "reader":Lcom/d0j/engine/vm/VMMemoryReader;
    :goto_0
    if-eqz v1, :cond_1

    .line 412
    new-instance v2, Lcom/d0j/engine/vm/VMStateProbe;

    invoke-direct {v2, v1}, Lcom/d0j/engine/vm/VMStateProbe;-><init>(Lcom/d0j/engine/vm/VMMemoryReader;)V

    sput-object v2, Lcom/d0j/engine/vm/SystemCallProvider;->probe:Lcom/d0j/engine/vm/VMStateProbe;

    goto :goto_1

    .line 409
    :cond_1
    new-instance v2, Lcom/d0j/engine/vm/VMCore$VMException;

    const-string v3, "NO_MEMORY_READER"

    const-string v4, "Attach a VMMemoryReader before probing"

    invoke-direct {v2, v3, v4}, Lcom/d0j/engine/vm/VMCore$VMException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v2

    .line 414
    .end local v0    # "provider":Lcom/d0j/engine/vm/VMStateProvider;
    .end local v1    # "reader":Lcom/d0j/engine/vm/VMMemoryReader;
    :cond_2
    :goto_1
    sget-object v0, Lcom/d0j/engine/vm/SystemCallProvider;->probe:Lcom/d0j/engine/vm/VMStateProbe;

    return-object v0
.end method

.method private static putJson(Landroid/os/Bundle;Lorg/json/JSONObject;)V
    .locals 3
    .param p0, "out"    # Landroid/os/Bundle;
    .param p1, "value"    # Lorg/json/JSONObject;

    .line 263
    const-string v0, "json"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 264
    const-string v0, "state"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 265
    const-string v0, "reason"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 266
    const-string v0, "ready"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_0

    .line 267
    const-string v2, "instrumentationReady"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    const/4 v1, 0x1

    .line 266
    :cond_1
    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 268
    return-void
.end method

.method private sessionWatch()Lorg/json/JSONObject;
    .locals 28
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 301
    invoke-virtual/range {p0 .. p0}, Lcom/d0j/engine/vm/SystemCallProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 307
    .local v1, "context":Landroid/content/Context;
    sget-object v2, Lcom/d0j/engine/vm/SystemCallProvider;->HOST_LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 308
    :try_start_0
    sget v0, Lcom/d0j/engine/vm/SystemCallProvider;->hostResumed:I

    .line 309
    .local v0, "resumed":I
    sget-wide v3, Lcom/d0j/engine/vm/SystemCallProvider;->hostLastAt:J

    .line 310
    .local v3, "lastAt":J
    sget-object v5, Lcom/d0j/engine/vm/SystemCallProvider;->hostPackage:Ljava/lang/String;

    .line 311
    .local v5, "lastPackage":Ljava/lang/String;
    sget-object v6, Lcom/d0j/engine/vm/SystemCallProvider;->hostActivity:Ljava/lang/String;

    .line 312
    .local v6, "lastActivity":Ljava/lang/String;
    sget-object v7, Lcom/d0j/engine/vm/SystemCallProvider;->hostEvent:Ljava/lang/String;

    .line 313
    .local v7, "lastEvent":Ljava/lang/String;
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 315
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 316
    .local v8, "now":J
    const-wide/16 v10, 0x0

    cmp-long v2, v3, v10

    if-gtz v2, :cond_0

    const-wide/16 v12, -0x1

    goto :goto_0

    :cond_0
    sub-long v12, v8, v3

    .line 317
    .local v12, "age":J
    :goto_0
    invoke-static {v1}, Lcom/d0j/engine/vm/SystemCallProvider;->hasUsageAccess(Landroid/content/Context;)Z

    move-result v2

    .line 318
    .local v2, "usage":Z
    if-eqz v2, :cond_1

    invoke-static {v1}, Lcom/d0j/engine/vm/SystemCallProvider;->topForegroundPackage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v14

    goto :goto_1

    :cond_1
    const/4 v14, 0x0

    .line 319
    .local v14, "top":Ljava/lang/String;
    :goto_1
    const-string v15, "session_package"

    const-string v10, ""

    invoke-static {v1, v15, v10}, Lcom/d0j/engine/D0JPrefs;->getString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 320
    .local v10, "sessionPackage":Ljava/lang/String;
    if-eqz v1, :cond_2

    if-eqz v14, :cond_2

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v14, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_2

    const/4 v11, 0x1

    goto :goto_2

    :cond_2
    const/4 v11, 0x0

    .line 321
    .local v11, "ours":Z
    :goto_2
    if-lez v0, :cond_3

    const-wide/16 v16, 0x0

    cmp-long v19, v12, v16

    if-ltz v19, :cond_3

    const-wide/16 v19, 0x3a98

    cmp-long v21, v12, v19

    if-gez v21, :cond_3

    const/16 v19, 0x1

    goto :goto_3

    :cond_3
    const/16 v19, 0x0

    :goto_3
    move/from16 v20, v19

    .line 322
    .local v20, "foreground":Z
    const-wide/16 v16, 0x0

    cmp-long v19, v3, v16

    if-lez v19, :cond_5

    const-wide/16 v21, 0x7d0

    cmp-long v19, v12, v21

    if-ltz v19, :cond_5

    const-string v15, "stop"

    .line 323
    invoke-virtual {v15, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_4

    const-string v15, "destroy"

    invoke-virtual {v15, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_5

    :cond_4
    const/4 v15, 0x1

    goto :goto_4

    :cond_5
    const/4 v15, 0x0

    .line 324
    .local v15, "hostEvidence":Z
    :goto_4
    if-eqz v2, :cond_7

    if-eqz v14, :cond_7

    if-nez v11, :cond_7

    .line 325
    invoke-virtual {v14, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-nez v21, :cond_6

    move-wide/from16 v21, v3

    .end local v3    # "lastAt":J
    .local v21, "lastAt":J
    const-string v3, "com.miniclip.eightballpool"

    invoke-virtual {v3, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    const/16 v18, 0x1

    goto :goto_6

    .end local v21    # "lastAt":J
    .restart local v3    # "lastAt":J
    :cond_6
    move-wide/from16 v21, v3

    .end local v3    # "lastAt":J
    .restart local v21    # "lastAt":J
    goto :goto_5

    .line 324
    .end local v21    # "lastAt":J
    .restart local v3    # "lastAt":J
    :cond_7
    move-wide/from16 v21, v3

    .line 325
    .end local v3    # "lastAt":J
    .restart local v21    # "lastAt":J
    :cond_8
    :goto_5
    const/16 v18, 0x0

    :goto_6
    move/from16 v3, v18

    .line 327
    .local v3, "usageEvidence":Z
    const-string v4, "UNKNOWN"

    .line 328
    .local v4, "verdict":Ljava/lang/String;
    const-string v18, "NONE"

    .line 329
    .local v18, "evidence":Ljava/lang/String;
    move-object/from16 v23, v4

    move/from16 v4, v20

    .end local v20    # "foreground":Z
    .local v4, "foreground":Z
    .local v23, "verdict":Ljava/lang/String;
    if-eqz v4, :cond_9

    .line 330
    const-string v20, "GAME_ALIVE"

    .line 331
    .end local v23    # "verdict":Ljava/lang/String;
    .local v20, "verdict":Ljava/lang/String;
    const-string v18, "ACTIVITY"

    move-wide/from16 v23, v8

    move-object/from16 v8, v18

    move-object/from16 v27, v20

    move/from16 v20, v3

    move-object/from16 v3, v27

    goto :goto_7

    .line 332
    .end local v20    # "verdict":Ljava/lang/String;
    .restart local v23    # "verdict":Ljava/lang/String;
    :cond_9
    if-eqz v15, :cond_a

    .line 333
    const-string v20, "GAME_EXITED"

    .line 334
    .end local v23    # "verdict":Ljava/lang/String;
    .restart local v20    # "verdict":Ljava/lang/String;
    const-string v18, "ACTIVITY"

    move-wide/from16 v23, v8

    move-object/from16 v8, v18

    move-object/from16 v27, v20

    move/from16 v20, v3

    move-object/from16 v3, v27

    goto :goto_7

    .line 335
    .end local v20    # "verdict":Ljava/lang/String;
    .restart local v23    # "verdict":Ljava/lang/String;
    :cond_a
    if-eqz v3, :cond_b

    .line 336
    const-string v20, "GAME_EXITED"

    .line 337
    .end local v23    # "verdict":Ljava/lang/String;
    .restart local v20    # "verdict":Ljava/lang/String;
    const-string v18, "USAGE"

    move-wide/from16 v23, v8

    move-object/from16 v8, v18

    move-object/from16 v27, v20

    move/from16 v20, v3

    move-object/from16 v3, v27

    goto :goto_7

    .line 335
    .end local v20    # "verdict":Ljava/lang/String;
    .restart local v23    # "verdict":Ljava/lang/String;
    :cond_b
    move/from16 v20, v3

    move-object/from16 v3, v23

    move-wide/from16 v23, v8

    move-object/from16 v8, v18

    .line 340
    .end local v18    # "evidence":Ljava/lang/String;
    .local v3, "verdict":Ljava/lang/String;
    .local v8, "evidence":Ljava/lang/String;
    .local v20, "usageEvidence":Z
    .local v23, "now":J
    :goto_7
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    .line 341
    .local v9, "value":Lorg/json/JSONObject;
    move/from16 v18, v11

    .end local v11    # "ours":Z
    .local v18, "ours":Z
    const-string v11, "sessionActive"

    move/from16 v25, v15

    .end local v15    # "hostEvidence":Z
    .local v25, "hostEvidence":Z
    const-string v15, "session_active"

    move-object/from16 v26, v3

    const/4 v3, 0x0

    .end local v3    # "verdict":Ljava/lang/String;
    .local v26, "verdict":Ljava/lang/String;
    invoke-static {v1, v15, v3}, Lcom/d0j/engine/D0JPrefs;->getBoolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v9, v11, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 342
    const-string v3, "sessionPackage"

    invoke-virtual {v9, v3, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 343
    const-string v3, "gameForeground"

    invoke-virtual {v9, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 344
    const-string v3, "resumed"

    invoke-virtual {v9, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 345
    const-string v3, "lastEvent"

    invoke-virtual {v9, v3, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 346
    const-string v3, "lastPackage"

    invoke-virtual {v9, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 347
    const-string v3, "lastActivity"

    invoke-virtual {v9, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 348
    const-string v3, "ageMs"

    move v15, v0

    move-object v11, v1

    const-wide/16 v0, 0x0

    .end local v0    # "resumed":I
    .end local v1    # "context":Landroid/content/Context;
    .local v11, "context":Landroid/content/Context;
    .local v15, "resumed":I
    invoke-static {v0, v1, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-virtual {v9, v3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 349
    const-string v0, "usageAccess"

    invoke-virtual {v9, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 350
    const-string v0, "topPackage"

    if-nez v14, :cond_c

    sget-object v1, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    goto :goto_8

    :cond_c
    move-object v1, v14

    :goto_8
    invoke-virtual {v9, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 351
    const-string v0, "evidence"

    invoke-virtual {v9, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 352
    const-string v0, "verdict"

    move-object/from16 v1, v26

    .end local v26    # "verdict":Ljava/lang/String;
    .local v1, "verdict":Ljava/lang/String;
    invoke-virtual {v9, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 353
    const-string v0, "state"

    invoke-virtual {v9, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 354
    return-object v9

    .line 313
    .end local v2    # "usage":Z
    .end local v4    # "foreground":Z
    .end local v5    # "lastPackage":Ljava/lang/String;
    .end local v6    # "lastActivity":Ljava/lang/String;
    .end local v7    # "lastEvent":Ljava/lang/String;
    .end local v8    # "evidence":Ljava/lang/String;
    .end local v9    # "value":Lorg/json/JSONObject;
    .end local v10    # "sessionPackage":Ljava/lang/String;
    .end local v11    # "context":Landroid/content/Context;
    .end local v12    # "age":J
    .end local v14    # "top":Ljava/lang/String;
    .end local v15    # "resumed":I
    .end local v18    # "ours":Z
    .end local v20    # "usageEvidence":Z
    .end local v21    # "lastAt":J
    .end local v23    # "now":J
    .end local v25    # "hostEvidence":Z
    .local v1, "context":Landroid/content/Context;
    :catchall_0
    move-exception v0

    move-object v11, v1

    .end local v1    # "context":Landroid/content/Context;
    .restart local v11    # "context":Landroid/content/Context;
    :goto_9
    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw v0

    :catchall_1
    move-exception v0

    goto :goto_9
.end method

.method private static topForegroundPackage(Landroid/content/Context;)Ljava/lang/String;
    .locals 9
    .param p0, "context"    # Landroid/content/Context;

    .line 371
    nop

    .line 372
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "usagestats"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/usage/UsageStatsManager;

    .line 373
    .local v1, "usm":Landroid/app/usage/UsageStatsManager;
    if-nez v1, :cond_0

    return-object v0

    .line 374
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 375
    .local v2, "end":J
    const-wide/16 v4, 0x3a98

    sub-long v4, v2, v4

    invoke-virtual {v1, v4, v5, v2, v3}, Landroid/app/usage/UsageStatsManager;->queryEvents(JJ)Landroid/app/usage/UsageEvents;

    move-result-object v4

    .line 376
    .local v4, "events":Landroid/app/usage/UsageEvents;
    new-instance v5, Landroid/app/usage/UsageEvents$Event;

    invoke-direct {v5}, Landroid/app/usage/UsageEvents$Event;-><init>()V

    .line 377
    .local v5, "event":Landroid/app/usage/UsageEvents$Event;
    const/4 v6, 0x0

    .line 378
    .local v6, "last":Ljava/lang/String;
    :cond_1
    :goto_0
    if-eqz v4, :cond_2

    invoke-virtual {v4}, Landroid/app/usage/UsageEvents;->hasNextEvent()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 379
    invoke-virtual {v4, v5}, Landroid/app/usage/UsageEvents;->getNextEvent(Landroid/app/usage/UsageEvents$Event;)Z

    .line 380
    invoke-virtual {v5}, Landroid/app/usage/UsageEvents$Event;->getEventType()I

    move-result v7

    const/4 v8, 0x1

    if-ne v7, v8, :cond_1

    .line 381
    invoke-virtual {v5}, Landroid/app/usage/UsageEvents$Event;->getPackageName()Ljava/lang/String;

    move-result-object v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v6, v7

    goto :goto_0

    .line 384
    :cond_2
    return-object v6

    .line 385
    .end local v1    # "usm":Landroid/app/usage/UsageStatsManager;
    .end local v2    # "end":J
    .end local v4    # "events":Landroid/app/usage/UsageEvents;
    .end local v5    # "event":Landroid/app/usage/UsageEvents$Event;
    .end local v6    # "last":Ljava/lang/String;
    :catchall_0
    move-exception v1

    .line 386
    .local v1, "ignored":Ljava/lang/Throwable;
    return-object v0
.end method

.method public static uri(Landroid/content/Context;)Landroid/net/Uri;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    .line 26
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "content://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".vmcall"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 28
    .param p1, "method"    # Ljava/lang/String;
    .param p2, "arg"    # Ljava/lang/String;
    .param p3, "extras"    # Landroid/os/Bundle;

    .line 35
    move-object/from16 v1, p0

    const-string v2, "label"

    const-string v3, "reason"

    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    .line 36
    .local v4, "out":Landroid/os/Bundle;
    const-string v5, "VM"

    move-object/from16 v6, p1

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v7, "message"

    const-string v8, "code"

    const-string v9, "ok"

    const/4 v10, 0x0

    if-nez v5, :cond_0

    .line 37
    invoke-virtual {v4, v9, v10}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 38
    const-string v2, "UNSUPPORTED_METHOD"

    invoke-virtual {v4, v8, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 39
    const-string v2, "Only the VM method is supported"

    invoke-virtual {v4, v7, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    return-object v4

    .line 43
    :cond_0
    if-nez p3, :cond_1

    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    goto :goto_0

    :cond_1
    move-object/from16 v5, p3

    .line 44
    .local v5, "args":Landroid/os/Bundle;
    :goto_0
    const-string v11, "op"

    const-string v12, "status"

    invoke-virtual {v5, v11, v12}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 45
    .local v11, "op":Ljava/lang/String;
    if-nez v11, :cond_2

    const-string v11, "status"

    .line 47
    :cond_2
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Lcom/d0j/engine/vm/SystemCallProvider;->getContext()Landroid/content/Context;

    move-result-object v13
    :try_end_0
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_0 .. :try_end_0} :catch_e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_d

    :try_start_1
    invoke-static {v13}, Lcom/d0j/engine/vm/VMCore;->get(Landroid/content/Context;)Lcom/d0j/engine/vm/VMCore;

    move-result-object v13

    .line 48
    .local v13, "core":Lcom/d0j/engine/vm/VMCore;
    const-string v14, "discover"

    invoke-virtual {v14, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14
    :try_end_1
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_1 .. :try_end_1} :catch_c
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_d

    const-string v15, "packageName"

    const-string v10, ""

    if-eqz v14, :cond_3

    .line 49
    :try_start_2
    invoke-virtual {v5, v15, v10}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v13, v2}, Lcom/d0j/engine/vm/VMCore;->discoverInstalled(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v4, v2}, Lcom/d0j/engine/vm/SystemCallProvider;->putJson(Landroid/os/Bundle;Lorg/json/JSONObject;)V
    :try_end_2
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    move-object/from16 v18, v7

    move-object/from16 v19, v8

    move-object/from16 v20, v9

    move-object/from16 v17, v13

    goto/16 :goto_e

    .line 222
    .end local v13    # "core":Lcom/d0j/engine/vm/VMCore;
    :catch_0
    move-exception v0

    move-object v2, v0

    move-object/from16 v18, v7

    :goto_1
    move-object/from16 v19, v8

    move-object v1, v9

    goto/16 :goto_13

    .line 217
    :catch_1
    move-exception v0

    move-object v2, v0

    move-object v6, v8

    move-object v1, v9

    goto/16 :goto_14

    .line 50
    .restart local v13    # "core":Lcom/d0j/engine/vm/VMCore;
    :cond_3
    :try_start_3
    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12
    :try_end_3
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_3 .. :try_end_3} :catch_c
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_d

    if-eqz v12, :cond_4

    .line 51
    :try_start_4
    invoke-virtual {v13}, Lcom/d0j/engine/vm/VMCore;->status()Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v4, v2}, Lcom/d0j/engine/vm/SystemCallProvider;->putJson(Landroid/os/Bundle;Lorg/json/JSONObject;)V
    :try_end_4
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    move-object/from16 v18, v7

    move-object/from16 v19, v8

    move-object/from16 v20, v9

    move-object/from16 v17, v13

    goto/16 :goto_e

    .line 52
    :cond_4
    :try_start_5
    const-string v12, "list"

    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12
    :try_end_5
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_5 .. :try_end_5} :catch_c
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_d

    if-eqz v12, :cond_5

    .line 53
    :try_start_6
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 54
    .local v2, "listing":Lorg/json/JSONObject;
    const-string v10, "apps"

    invoke-virtual {v13}, Lcom/d0j/engine/vm/VMCore;->list()Lorg/json/JSONArray;

    move-result-object v12

    invoke-virtual {v2, v10, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 55
    invoke-static {v4, v2}, Lcom/d0j/engine/vm/SystemCallProvider;->putJson(Landroid/os/Bundle;Lorg/json/JSONObject;)V
    :try_end_6
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    .line 56
    .end local v2    # "listing":Lorg/json/JSONObject;
    move-object/from16 v18, v7

    move-object/from16 v19, v8

    move-object/from16 v20, v9

    move-object/from16 v17, v13

    goto/16 :goto_e

    :cond_5
    :try_start_7
    const-string v12, "install"

    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12
    :try_end_7
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_7 .. :try_end_7} :catch_c
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_d

    if-eqz v12, :cond_6

    .line 57
    :try_start_8
    const-string v2, "apkPath"

    invoke-virtual {v5, v2, v10}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v13, v2}, Lcom/d0j/engine/vm/VMCore;->install(Ljava/lang/String;)Lcom/d0j/engine/vm/VMRegisteredApp;

    move-result-object v2

    invoke-virtual {v2}, Lcom/d0j/engine/vm/VMRegisteredApp;->toJson()Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v4, v2}, Lcom/d0j/engine/vm/SystemCallProvider;->putJson(Landroid/os/Bundle;Lorg/json/JSONObject;)V
    :try_end_8
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_8 .. :try_end_8} :catch_1
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    move-object/from16 v18, v7

    move-object/from16 v19, v8

    move-object/from16 v20, v9

    move-object/from16 v17, v13

    goto/16 :goto_e

    .line 58
    :cond_6
    :try_start_9
    const-string v12, "registerInstalled"

    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12
    :try_end_9
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_9 .. :try_end_9} :catch_c
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_d

    if-eqz v12, :cond_7

    .line 59
    :try_start_a
    invoke-virtual {v5, v15, v10}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v13, v2}, Lcom/d0j/engine/vm/VMCore;->registerInstalled(Ljava/lang/String;)Lcom/d0j/engine/vm/VMRegisteredApp;

    move-result-object v2

    invoke-virtual {v2}, Lcom/d0j/engine/vm/VMRegisteredApp;->toJson()Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v4, v2}, Lcom/d0j/engine/vm/SystemCallProvider;->putJson(Landroid/os/Bundle;Lorg/json/JSONObject;)V
    :try_end_a
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_a .. :try_end_a} :catch_1
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_0

    move-object/from16 v18, v7

    move-object/from16 v19, v8

    move-object/from16 v20, v9

    move-object/from16 v17, v13

    goto/16 :goto_e

    .line 60
    :cond_7
    :try_start_b
    const-string v12, "launch"

    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12
    :try_end_b
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_b .. :try_end_b} :catch_c
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_d

    if-eqz v12, :cond_8

    .line 61
    :try_start_c
    invoke-virtual {v5, v15, v10}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v12, "activityName"

    invoke-virtual {v5, v12, v10}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v13, v2, v10}, Lcom/d0j/engine/vm/VMCore;->launch(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v4, v2}, Lcom/d0j/engine/vm/SystemCallProvider;->putJson(Landroid/os/Bundle;Lorg/json/JSONObject;)V
    :try_end_c
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_c .. :try_end_c} :catch_1
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_0

    move-object/from16 v18, v7

    move-object/from16 v19, v8

    move-object/from16 v20, v9

    move-object/from16 v17, v13

    goto/16 :goto_e

    .line 62
    :cond_8
    :try_start_d
    const-string v12, "stop"

    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12
    :try_end_d
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_d .. :try_end_d} :catch_c
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_d

    if-eqz v12, :cond_9

    .line 63
    :try_start_e
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 64
    .local v2, "value":Lorg/json/JSONObject;
    const-string v12, "stopped"

    invoke-virtual {v5, v15, v10}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v13, v10}, Lcom/d0j/engine/vm/VMCore;->stop(Ljava/lang/String;)Z

    move-result v10

    invoke-virtual {v2, v12, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 65
    invoke-static {v4, v2}, Lcom/d0j/engine/vm/SystemCallProvider;->putJson(Landroid/os/Bundle;Lorg/json/JSONObject;)V
    :try_end_e
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_e .. :try_end_e} :catch_1
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_0

    .line 66
    .end local v2    # "value":Lorg/json/JSONObject;
    move-object/from16 v18, v7

    move-object/from16 v19, v8

    move-object/from16 v20, v9

    move-object/from16 v17, v13

    goto/16 :goto_e

    :cond_9
    :try_start_f
    const-string v10, "activate"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10
    :try_end_f
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_f .. :try_end_f} :catch_c
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_d

    if-eqz v10, :cond_a

    .line 67
    :try_start_10
    invoke-direct {v1, v4, v13, v5}, Lcom/d0j/engine/vm/SystemCallProvider;->activate(Landroid/os/Bundle;Lcom/d0j/engine/vm/VMCore;Landroid/os/Bundle;)V
    :try_end_10
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_10 .. :try_end_10} :catch_1
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_0

    move-object/from16 v18, v7

    move-object/from16 v19, v8

    move-object/from16 v20, v9

    move-object/from16 v17, v13

    goto/16 :goto_e

    .line 68
    :cond_a
    :try_start_11
    const-string v10, "daemon"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10
    :try_end_11
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_11 .. :try_end_11} :catch_c
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_d

    if-eqz v10, :cond_b

    .line 69
    :try_start_12
    const-string v2, "start"

    const/4 v10, 0x1

    invoke-virtual {v5, v2, v10}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-direct {v1, v4, v2}, Lcom/d0j/engine/vm/SystemCallProvider;->daemon(Landroid/os/Bundle;Z)V
    :try_end_12
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_12 .. :try_end_12} :catch_1
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_0

    move-object/from16 v18, v7

    move-object/from16 v19, v8

    move-object/from16 v20, v9

    move-object/from16 v17, v13

    goto/16 :goto_e

    .line 70
    :cond_b
    :try_start_13
    const-string v10, "hostingStage"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10
    :try_end_13
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_13 .. :try_end_13} :catch_c
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_d

    const-string v12, "disabled"

    const-string v14, "state"

    if-eqz v10, :cond_c

    .line 71
    :try_start_14
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 72
    .restart local v2    # "value":Lorg/json/JSONObject;
    const-string v10, "HOSTING_STAGE_REPORTED"

    invoke-virtual {v2, v14, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 73
    const-string v10, "stage"

    invoke-virtual/range {p0 .. p0}, Lcom/d0j/engine/vm/SystemCallProvider;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-static {v14}, Lcom/d0j/engine/vm/VMHosting;->stage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v2, v10, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 74
    invoke-virtual/range {p0 .. p0}, Lcom/d0j/engine/vm/SystemCallProvider;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-static {v10}, Lcom/d0j/engine/vm/VMHosting;->isDisabled(Landroid/content/Context;)Z

    move-result v10

    invoke-virtual {v2, v12, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 75
    invoke-virtual/range {p0 .. p0}, Lcom/d0j/engine/vm/SystemCallProvider;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-static {v10}, Lcom/d0j/engine/vm/VMHosting;->reason(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v3, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 76
    const-string v10, "error"

    invoke-virtual/range {p0 .. p0}, Lcom/d0j/engine/vm/SystemCallProvider;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-static {v12}, Lcom/d0j/engine/vm/VMHosting;->error(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v2, v10, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 77
    invoke-static {v4, v2}, Lcom/d0j/engine/vm/SystemCallProvider;->putJson(Landroid/os/Bundle;Lorg/json/JSONObject;)V
    :try_end_14
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_14 .. :try_end_14} :catch_1
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_0

    .line 78
    .end local v2    # "value":Lorg/json/JSONObject;
    move-object/from16 v18, v7

    move-object/from16 v19, v8

    move-object/from16 v20, v9

    move-object/from16 v17, v13

    goto/16 :goto_e

    :cond_c
    :try_start_15
    const-string v10, "resetHosting"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10
    :try_end_15
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_15 .. :try_end_15} :catch_c
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_d

    if-eqz v10, :cond_d

    .line 79
    :try_start_16
    invoke-virtual/range {p0 .. p0}, Lcom/d0j/engine/vm/SystemCallProvider;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/d0j/engine/vm/VMHosting;->reset(Landroid/content/Context;)V

    .line 80
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v10, "HOSTING_RESET"

    .line 81
    invoke-virtual {v2, v14, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    .line 82
    const/4 v10, 0x0

    invoke-virtual {v2, v12, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v2

    .line 80
    invoke-static {v4, v2}, Lcom/d0j/engine/vm/SystemCallProvider;->putJson(Landroid/os/Bundle;Lorg/json/JSONObject;)V
    :try_end_16
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_16 .. :try_end_16} :catch_1
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_0

    move-object/from16 v18, v7

    move-object/from16 v19, v8

    move-object/from16 v20, v9

    move-object/from16 v17, v13

    goto/16 :goto_e

    .line 83
    :cond_d
    :try_start_17
    const-string v10, "hooks"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10
    :try_end_17
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_17 .. :try_end_17} :catch_c
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_d

    if-eqz v10, :cond_e

    .line 84
    :try_start_18
    invoke-static {}, Lcom/d0j/engine/vm/VMHookInstaller;->report()Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v4, v2}, Lcom/d0j/engine/vm/SystemCallProvider;->putJson(Landroid/os/Bundle;Lorg/json/JSONObject;)V
    :try_end_18
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_18 .. :try_end_18} :catch_1
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_18} :catch_0

    move-object/from16 v18, v7

    move-object/from16 v19, v8

    move-object/from16 v20, v9

    move-object/from16 v17, v13

    goto/16 :goto_e

    .line 85
    :cond_e
    :try_start_19
    const-string v10, "attach"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10
    :try_end_19
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_19 .. :try_end_19} :catch_c
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_19} :catch_d

    if-eqz v10, :cond_f

    .line 86
    :try_start_1a
    invoke-virtual/range {p0 .. p0}, Lcom/d0j/engine/vm/SystemCallProvider;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/d0j/engine/vm/VMHookInstaller;->attach(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v4, v2}, Lcom/d0j/engine/vm/SystemCallProvider;->putJson(Landroid/os/Bundle;Lorg/json/JSONObject;)V
    :try_end_1a
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_1a .. :try_end_1a} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1a} :catch_0

    move-object/from16 v18, v7

    move-object/from16 v19, v8

    move-object/from16 v20, v9

    move-object/from16 v17, v13

    goto/16 :goto_e

    .line 87
    :cond_f
    :try_start_1b
    invoke-virtual {v14, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10
    :try_end_1b
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_1b .. :try_end_1b} :catch_c
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1b} :catch_d

    if-eqz v10, :cond_10

    .line 88
    :try_start_1c
    invoke-direct {v1, v4}, Lcom/d0j/engine/vm/SystemCallProvider;->handleState(Landroid/os/Bundle;)V
    :try_end_1c
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_1c .. :try_end_1c} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_1c} :catch_0

    move-object/from16 v18, v7

    move-object/from16 v19, v8

    move-object/from16 v20, v9

    move-object/from16 v17, v13

    goto/16 :goto_e

    .line 89
    :cond_10
    :try_start_1d
    const-string v10, "stateProvider"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10
    :try_end_1d
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_1d .. :try_end_1d} :catch_c
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_1d} :catch_d

    const-string v12, "provider"

    const-string v15, "ready"

    const/16 v16, 0x0

    const-string v6, "json"

    if-eqz v10, :cond_12

    .line 90
    :try_start_1e
    const-string v2, "name"

    const-string v10, "demo"

    invoke-virtual {v5, v2, v10}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 91
    .local v2, "name":Ljava/lang/String;
    const-string v10, "probe"

    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_11

    invoke-virtual/range {p0 .. p0}, Lcom/d0j/engine/vm/SystemCallProvider;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-static {v10}, Lcom/d0j/engine/vm/VMStateHub;->useProbe(Landroid/content/Context;)V

    goto :goto_2

    .line 92
    :cond_11
    invoke-static {}, Lcom/d0j/engine/vm/VMStateHub;->useDemo()V

    .line 93
    :goto_2
    sput-object v16, Lcom/d0j/engine/vm/SystemCallProvider;->probe:Lcom/d0j/engine/vm/VMStateProbe;

    .line 94
    invoke-static {}, Lcom/d0j/engine/vm/VMStateHub;->get()Lcom/d0j/engine/vm/VMStateProvider;

    move-result-object v10

    .line 95
    .local v10, "provider":Lcom/d0j/engine/vm/VMStateProvider;
    new-instance v14, Lorg/json/JSONObject;

    invoke-direct {v14}, Lorg/json/JSONObject;-><init>()V

    .line 96
    .local v14, "value":Lorg/json/JSONObject;
    move-object/from16 v17, v2

    .end local v2    # "name":Ljava/lang/String;
    .local v17, "name":Ljava/lang/String;
    invoke-interface {v10}, Lcom/d0j/engine/vm/VMStateProvider;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v12, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 97
    invoke-interface {v10}, Lcom/d0j/engine/vm/VMStateProvider;->isReady()Z

    move-result v2

    invoke-virtual {v14, v15, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 98
    invoke-interface {v10}, Lcom/d0j/engine/vm/VMStateProvider;->reason()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 99
    invoke-virtual {v14}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v6, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1e
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_1e .. :try_end_1e} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_1e} :catch_0

    .line 100
    .end local v10    # "provider":Lcom/d0j/engine/vm/VMStateProvider;
    .end local v14    # "value":Lorg/json/JSONObject;
    .end local v17    # "name":Ljava/lang/String;
    move-object/from16 v18, v7

    move-object/from16 v19, v8

    move-object/from16 v20, v9

    move-object/from16 v17, v13

    goto/16 :goto_e

    :cond_12
    :try_start_1f
    const-string v10, "hostActivity"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10
    :try_end_1f
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_1f .. :try_end_1f} :catch_c
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_1f} :catch_d

    if-eqz v10, :cond_13

    .line 101
    :try_start_20
    invoke-direct {v1, v5}, Lcom/d0j/engine/vm/SystemCallProvider;->noteHostActivity(Landroid/os/Bundle;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v4, v2}, Lcom/d0j/engine/vm/SystemCallProvider;->putJson(Landroid/os/Bundle;Lorg/json/JSONObject;)V
    :try_end_20
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_20 .. :try_end_20} :catch_1
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_20} :catch_0

    move-object/from16 v18, v7

    move-object/from16 v19, v8

    move-object/from16 v20, v9

    move-object/from16 v17, v13

    goto/16 :goto_e

    .line 102
    :cond_13
    :try_start_21
    const-string v10, "sessionWatch"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10
    :try_end_21
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_21 .. :try_end_21} :catch_c
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_21} :catch_d

    if-eqz v10, :cond_14

    .line 103
    :try_start_22
    invoke-direct/range {p0 .. p0}, Lcom/d0j/engine/vm/SystemCallProvider;->sessionWatch()Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v4, v2}, Lcom/d0j/engine/vm/SystemCallProvider;->putJson(Landroid/os/Bundle;Lorg/json/JSONObject;)V
    :try_end_22
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_22 .. :try_end_22} :catch_1
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_22} :catch_0

    move-object/from16 v18, v7

    move-object/from16 v19, v8

    move-object/from16 v20, v9

    move-object/from16 v17, v13

    goto/16 :goto_e

    .line 104
    :cond_14
    :try_start_23
    const-string v10, "bindings"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10
    :try_end_23
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_23 .. :try_end_23} :catch_c
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_23} :catch_d

    if-eqz v10, :cond_15

    .line 105
    :try_start_24
    new-instance v2, Lcom/d0j/engine/vm/VMBindingStore;

    invoke-virtual/range {p0 .. p0}, Lcom/d0j/engine/vm/SystemCallProvider;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v2, v10}, Lcom/d0j/engine/vm/VMBindingStore;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2}, Lcom/d0j/engine/vm/VMBindingStore;->load()Lcom/d0j/engine/vm/VMPointerBinding;

    move-result-object v2

    invoke-virtual {v2}, Lcom/d0j/engine/vm/VMPointerBinding;->toJson()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v6, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_24
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_24 .. :try_end_24} :catch_1
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_24} :catch_0

    move-object/from16 v18, v7

    move-object/from16 v19, v8

    move-object/from16 v20, v9

    move-object/from16 v17, v13

    goto/16 :goto_e

    .line 106
    :cond_15
    :try_start_25
    const-string v10, "saveBindings"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10
    :try_end_25
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_25 .. :try_end_25} :catch_c
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_25} :catch_d

    const-string v1, "{}"

    if-eqz v10, :cond_16

    .line 107
    :try_start_26
    new-instance v2, Lorg/json/JSONObject;

    invoke-virtual {v5, v6, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/d0j/engine/vm/VMPointerBinding;->fromJson(Lorg/json/JSONObject;)Lcom/d0j/engine/vm/VMPointerBinding;

    move-result-object v1

    .line 108
    .local v1, "binding":Lcom/d0j/engine/vm/VMPointerBinding;
    new-instance v2, Lcom/d0j/engine/vm/VMBindingStore;

    invoke-virtual/range {p0 .. p0}, Lcom/d0j/engine/vm/SystemCallProvider;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v2, v10}, Lcom/d0j/engine/vm/VMBindingStore;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Lcom/d0j/engine/vm/VMBindingStore;->save(Lcom/d0j/engine/vm/VMPointerBinding;)Z

    move-result v2

    .line 109
    .local v2, "saved":Z
    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    .line 110
    .local v10, "value":Lorg/json/JSONObject;
    const-string v12, "saved"

    invoke-virtual {v10, v12, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 111
    const-string v12, "usable"

    invoke-virtual {v1}, Lcom/d0j/engine/vm/VMPointerBinding;->isUsable()Z

    move-result v14

    invoke-virtual {v10, v12, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 112
    invoke-virtual {v1}, Lcom/d0j/engine/vm/VMPointerBinding;->unusableReason()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v3, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 113
    invoke-virtual {v10}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v4, v6, v12}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_26
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_26 .. :try_end_26} :catch_1
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_26} :catch_0

    .line 114
    .end local v1    # "binding":Lcom/d0j/engine/vm/VMPointerBinding;
    .end local v2    # "saved":Z
    .end local v10    # "value":Lorg/json/JSONObject;
    move-object/from16 v18, v7

    move-object/from16 v19, v8

    move-object/from16 v20, v9

    move-object/from16 v17, v13

    goto/16 :goto_e

    :cond_16
    :try_start_27
    const-string v10, "attachInput"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10
    :try_end_27
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_27 .. :try_end_27} :catch_c
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_27} :catch_d

    move-object/from16 v17, v13

    .end local v13    # "core":Lcom/d0j/engine/vm/VMCore;
    .local v17, "core":Lcom/d0j/engine/vm/VMCore;
    const-string v13, "attached"

    move-object/from16 v18, v7

    const-string v7, "process"

    if-eqz v10, :cond_18

    .line 115
    :try_start_28
    new-instance v1, Lcom/d0j/engine/vm/VMRemoteInputInjector;

    invoke-virtual/range {p0 .. p0}, Lcom/d0j/engine/vm/SystemCallProvider;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v10, 0x0

    invoke-virtual {v5, v7, v10}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v12

    invoke-direct {v1, v2, v12}, Lcom/d0j/engine/vm/VMRemoteInputInjector;-><init>(Landroid/content/Context;I)V

    .line 116
    .local v1, "next":Lcom/d0j/engine/vm/VMRemoteInputInjector;
    invoke-virtual {v1}, Lcom/d0j/engine/vm/VMRemoteInputInjector;->isReady()Z

    move-result v2

    .line 117
    .local v2, "ready":Z
    sput-object v1, Lcom/d0j/engine/vm/SystemCallProvider;->input:Lcom/d0j/engine/vm/VMInputInjector;

    .line 118
    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    .line 119
    .restart local v10    # "value":Lorg/json/JSONObject;
    const/4 v12, 0x1

    invoke-virtual {v10, v13, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 120
    invoke-virtual {v10, v15, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 121
    invoke-virtual {v1}, Lcom/d0j/engine/vm/VMRemoteInputInjector;->reason()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v3, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 122
    invoke-virtual {v1}, Lcom/d0j/engine/vm/VMRemoteInputInjector;->process()I

    move-result v12

    invoke-virtual {v10, v7, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 123
    const-string v7, "boundActivity"

    invoke-virtual {v1}, Lcom/d0j/engine/vm/VMRemoteInputInjector;->boundActivity()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v7, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 124
    if-eqz v2, :cond_17

    const-string v7, "INPUT_ATTACHED"

    goto :goto_3

    :cond_17
    const-string v7, "INPUT_PENDING"

    :goto_3
    invoke-virtual {v10, v14, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 125
    invoke-virtual {v10}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_28
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_28 .. :try_end_28} :catch_3
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_28} :catch_2

    .line 126
    .end local v1    # "next":Lcom/d0j/engine/vm/VMRemoteInputInjector;
    .end local v2    # "ready":Z
    .end local v10    # "value":Lorg/json/JSONObject;
    move-object/from16 v19, v8

    move-object/from16 v20, v9

    goto/16 :goto_e

    .line 222
    .end local v17    # "core":Lcom/d0j/engine/vm/VMCore;
    :catch_2
    move-exception v0

    move-object v2, v0

    goto/16 :goto_1

    .line 217
    :catch_3
    move-exception v0

    move-object v2, v0

    move-object v6, v8

    move-object v1, v9

    move-object/from16 v7, v18

    goto/16 :goto_14

    .line 126
    .restart local v17    # "core":Lcom/d0j/engine/vm/VMCore;
    :cond_18
    :try_start_29
    const-string v10, "inputStatus"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10
    :try_end_29
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_29 .. :try_end_29} :catch_b
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_29} :catch_a

    if-eqz v10, :cond_1b

    .line 127
    :try_start_2a
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 128
    .local v1, "value":Lorg/json/JSONObject;
    sget-object v2, Lcom/d0j/engine/vm/SystemCallProvider;->input:Lcom/d0j/engine/vm/VMInputInjector;

    invoke-interface {v2}, Lcom/d0j/engine/vm/VMInputInjector;->isReady()Z

    move-result v2

    invoke-virtual {v1, v15, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 129
    sget-object v2, Lcom/d0j/engine/vm/SystemCallProvider;->input:Lcom/d0j/engine/vm/VMInputInjector;

    invoke-interface {v2}, Lcom/d0j/engine/vm/VMInputInjector;->reason()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 130
    sget-object v2, Lcom/d0j/engine/vm/SystemCallProvider;->input:Lcom/d0j/engine/vm/VMInputInjector;

    instance-of v10, v2, Lcom/d0j/engine/vm/VMRemoteInputInjector;

    if-eqz v10, :cond_19

    .line 131
    check-cast v2, Lcom/d0j/engine/vm/VMRemoteInputInjector;

    invoke-virtual {v2}, Lcom/d0j/engine/vm/VMRemoteInputInjector;->process()I

    move-result v2

    goto :goto_4

    :cond_19
    const/4 v2, -0x1

    .line 130
    :goto_4
    invoke-virtual {v1, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 132
    sget-object v2, Lcom/d0j/engine/vm/SystemCallProvider;->input:Lcom/d0j/engine/vm/VMInputInjector;

    invoke-interface {v2}, Lcom/d0j/engine/vm/VMInputInjector;->isReady()Z

    move-result v2

    if-eqz v2, :cond_1a

    const-string v2, "INPUT_READY"

    goto :goto_5

    :cond_1a
    const-string v2, "INPUT_PENDING"

    :goto_5
    invoke-virtual {v1, v14, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 133
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v6, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2a
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_2a .. :try_end_2a} :catch_3
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_2a} :catch_2

    .line 134
    .end local v1    # "value":Lorg/json/JSONObject;
    move-object/from16 v19, v8

    move-object/from16 v20, v9

    goto/16 :goto_e

    :cond_1b
    :try_start_2b
    const-string v10, "inputTap"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10
    :try_end_2b
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_2b .. :try_end_2b} :catch_b
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_2b} :catch_a

    move-object/from16 v19, v8

    const-string v8, "injected"

    move-object/from16 v20, v9

    const/4 v9, 0x0

    if-eqz v10, :cond_1c

    .line 135
    :try_start_2c
    sget-object v1, Lcom/d0j/engine/vm/SystemCallProvider;->input:Lcom/d0j/engine/vm/VMInputInjector;

    const-string v2, "x"

    invoke-virtual {v5, v2, v9}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result v2

    const-string v7, "y"

    invoke-virtual {v5, v7, v9}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result v7

    invoke-interface {v1, v2, v7}, Lcom/d0j/engine/vm/VMInputInjector;->tap(FF)Z

    move-result v1

    .line 136
    .local v1, "done":Z
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 137
    .local v2, "value":Lorg/json/JSONObject;
    invoke-virtual {v2, v8, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 138
    sget-object v7, Lcom/d0j/engine/vm/SystemCallProvider;->input:Lcom/d0j/engine/vm/VMInputInjector;

    invoke-interface {v7}, Lcom/d0j/engine/vm/VMInputInjector;->reason()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v3, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 139
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2c
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_2c .. :try_end_2c} :catch_5
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_2c} :catch_4

    .line 140
    .end local v1    # "done":Z
    .end local v2    # "value":Lorg/json/JSONObject;
    goto/16 :goto_e

    .line 222
    .end local v17    # "core":Lcom/d0j/engine/vm/VMCore;
    :catch_4
    move-exception v0

    move-object v2, v0

    move-object/from16 v1, v20

    goto/16 :goto_13

    .line 217
    :catch_5
    move-exception v0

    move-object v2, v0

    move-object/from16 v7, v18

    move-object/from16 v6, v19

    move-object/from16 v1, v20

    goto/16 :goto_14

    .line 140
    .restart local v17    # "core":Lcom/d0j/engine/vm/VMCore;
    :cond_1c
    :try_start_2d
    const-string v10, "inputPath"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10
    :try_end_2d
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_2d .. :try_end_2d} :catch_9
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_2d} :catch_8

    if-eqz v10, :cond_1d

    .line 141
    :try_start_2e
    sget-object v2, Lcom/d0j/engine/vm/SystemCallProvider;->input:Lcom/d0j/engine/vm/VMInputInjector;

    invoke-virtual {v5, v6, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1}, Lcom/d0j/engine/vm/VMInputInjector;->path(Ljava/lang/String;)Z

    move-result v1

    .line 142
    .restart local v1    # "done":Z
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 143
    .restart local v2    # "value":Lorg/json/JSONObject;
    invoke-virtual {v2, v8, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 144
    sget-object v7, Lcom/d0j/engine/vm/SystemCallProvider;->input:Lcom/d0j/engine/vm/VMInputInjector;

    invoke-interface {v7}, Lcom/d0j/engine/vm/VMInputInjector;->reason()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v3, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 145
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2e
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_2e .. :try_end_2e} :catch_5
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_2e} :catch_4

    .line 146
    .end local v1    # "done":Z
    .end local v2    # "value":Lorg/json/JSONObject;
    goto/16 :goto_e

    :cond_1d
    :try_start_2f
    const-string v1, "inputSwipe"

    invoke-virtual {v1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_2f
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_2f .. :try_end_2f} :catch_9
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_2f} :catch_8

    if-eqz v1, :cond_1e

    .line 147
    :try_start_30
    sget-object v21, Lcom/d0j/engine/vm/SystemCallProvider;->input:Lcom/d0j/engine/vm/VMInputInjector;

    const-string v1, "x1"

    invoke-virtual {v5, v1, v9}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result v22

    const-string v1, "y1"

    invoke-virtual {v5, v1, v9}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result v23

    const-string v1, "x2"

    .line 148
    invoke-virtual {v5, v1, v9}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result v24

    const-string v1, "y2"

    invoke-virtual {v5, v1, v9}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result v25

    const-string v1, "duration"

    const-wide/16 v9, 0xb4

    invoke-virtual {v5, v1, v9, v10}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v26

    .line 147
    invoke-interface/range {v21 .. v27}, Lcom/d0j/engine/vm/VMInputInjector;->swipe(FFFFJ)Z

    move-result v1

    .line 149
    .restart local v1    # "done":Z
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 150
    .restart local v2    # "value":Lorg/json/JSONObject;
    invoke-virtual {v2, v8, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 151
    sget-object v7, Lcom/d0j/engine/vm/SystemCallProvider;->input:Lcom/d0j/engine/vm/VMInputInjector;

    invoke-interface {v7}, Lcom/d0j/engine/vm/VMInputInjector;->reason()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v3, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 152
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_30
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_30 .. :try_end_30} :catch_5
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_30} :catch_4

    .line 153
    .end local v1    # "done":Z
    .end local v2    # "value":Lorg/json/JSONObject;
    goto/16 :goto_e

    :cond_1e
    :try_start_31
    const-string v1, "attachReader"

    invoke-virtual {v1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_31
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_31 .. :try_end_31} :catch_9
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_31} :catch_8

    if-eqz v1, :cond_21

    .line 154
    :try_start_32
    invoke-static {}, Lcom/d0j/engine/vm/VMStateHub;->get()Lcom/d0j/engine/vm/VMStateProvider;

    move-result-object v1

    .line 155
    .local v1, "current":Lcom/d0j/engine/vm/VMStateProvider;
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 156
    .restart local v2    # "value":Lorg/json/JSONObject;
    instance-of v8, v1, Lcom/d0j/engine/vm/VMProbeStateProvider;

    if-eqz v8, :cond_20

    .line 157
    new-instance v8, Lcom/d0j/engine/vm/VMRemoteMemoryReader;

    .line 158
    invoke-virtual/range {p0 .. p0}, Lcom/d0j/engine/vm/SystemCallProvider;->getContext()Landroid/content/Context;

    move-result-object v9

    const/4 v10, 0x0

    invoke-virtual {v5, v7, v10}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v12

    invoke-direct {v8, v9, v12}, Lcom/d0j/engine/vm/VMRemoteMemoryReader;-><init>(Landroid/content/Context;I)V

    .line 159
    .local v8, "reader":Lcom/d0j/engine/vm/VMRemoteMemoryReader;
    invoke-virtual {v8}, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->isReady()Z

    move-result v9

    .line 160
    .local v9, "ready":Z
    move-object v10, v1

    check-cast v10, Lcom/d0j/engine/vm/VMProbeStateProvider;

    invoke-virtual {v10, v8}, Lcom/d0j/engine/vm/VMProbeStateProvider;->setReader(Lcom/d0j/engine/vm/VMMemoryReader;)V

    .line 161
    sput-object v16, Lcom/d0j/engine/vm/SystemCallProvider;->probe:Lcom/d0j/engine/vm/VMStateProbe;

    .line 162
    const/4 v10, 0x1

    invoke-virtual {v2, v13, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 163
    invoke-virtual {v2, v15, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 164
    invoke-virtual {v8}, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->reason()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v3, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 165
    invoke-virtual {v8}, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->process()I

    move-result v10

    invoke-virtual {v2, v7, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 166
    if-eqz v9, :cond_1f

    const-string v7, "READER_ATTACHED"

    goto :goto_6

    :cond_1f
    const-string v7, "READER_PENDING"

    :goto_6
    invoke-virtual {v2, v14, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 167
    nop

    .end local v8    # "reader":Lcom/d0j/engine/vm/VMRemoteMemoryReader;
    .end local v9    # "ready":Z
    goto :goto_7

    .line 168
    :cond_20
    const/4 v7, 0x0

    invoke-virtual {v2, v13, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 169
    const-string v7, "SWITCH_TO_PROBE_FIRST"

    invoke-virtual {v2, v3, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 170
    const-string v7, "READER_PENDING"

    invoke-virtual {v2, v14, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 172
    :goto_7
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_32
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_32 .. :try_end_32} :catch_5
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_32} :catch_4

    .line 173
    .end local v1    # "current":Lcom/d0j/engine/vm/VMStateProvider;
    .end local v2    # "value":Lorg/json/JSONObject;
    goto/16 :goto_e

    :cond_21
    :try_start_33
    const-string v1, "probeStatus"

    invoke-virtual {v1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_33
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_33 .. :try_end_33} :catch_9
    .catch Ljava/lang/Exception; {:try_start_33 .. :try_end_33} :catch_8

    if-eqz v1, :cond_26

    .line 174
    :try_start_34
    invoke-static {}, Lcom/d0j/engine/vm/VMStateHub;->get()Lcom/d0j/engine/vm/VMStateProvider;

    move-result-object v1

    .line 175
    .restart local v1    # "current":Lcom/d0j/engine/vm/VMStateProvider;
    instance-of v2, v1, Lcom/d0j/engine/vm/VMProbeStateProvider;

    if-eqz v2, :cond_22

    .line 176
    move-object v2, v1

    check-cast v2, Lcom/d0j/engine/vm/VMProbeStateProvider;

    invoke-virtual {v2}, Lcom/d0j/engine/vm/VMProbeStateProvider;->reader()Lcom/d0j/engine/vm/VMMemoryReader;

    move-result-object v16

    goto :goto_8

    :cond_22
    nop

    :goto_8
    move-object/from16 v2, v16

    .line 177
    .local v2, "reader":Lcom/d0j/engine/vm/VMMemoryReader;
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 178
    .local v8, "value":Lorg/json/JSONObject;
    if-eqz v2, :cond_23

    invoke-interface {v2}, Lcom/d0j/engine/vm/VMMemoryReader;->isReady()Z

    move-result v9

    if-eqz v9, :cond_23

    const/4 v9, 0x1

    goto :goto_9

    :cond_23
    const/4 v9, 0x0

    :goto_9
    invoke-virtual {v8, v13, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 179
    if-nez v2, :cond_24

    const-string v9, "NO_MEMORY_READER"

    goto :goto_a

    :cond_24
    invoke-interface {v2}, Lcom/d0j/engine/vm/VMMemoryReader;->reason()Ljava/lang/String;

    move-result-object v9

    :goto_a
    invoke-virtual {v8, v3, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 180
    invoke-interface {v1}, Lcom/d0j/engine/vm/VMStateProvider;->name()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v12, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 181
    instance-of v9, v2, Lcom/d0j/engine/vm/VMRemoteMemoryReader;

    if-eqz v9, :cond_25

    .line 182
    move-object v9, v2

    check-cast v9, Lcom/d0j/engine/vm/VMRemoteMemoryReader;

    invoke-virtual {v9}, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->process()I

    move-result v9

    goto :goto_b

    :cond_25
    const/4 v9, -0x1

    .line 181
    :goto_b
    invoke-virtual {v8, v7, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 183
    invoke-virtual {v8}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_34
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_34 .. :try_end_34} :catch_5
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_34} :catch_4

    .line 184
    .end local v1    # "current":Lcom/d0j/engine/vm/VMStateProvider;
    .end local v2    # "reader":Lcom/d0j/engine/vm/VMMemoryReader;
    .end local v8    # "value":Lorg/json/JSONObject;
    goto/16 :goto_e

    :cond_26
    :try_start_35
    const-string v1, "probeMaps"

    invoke-virtual {v1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_35
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_35 .. :try_end_35} :catch_9
    .catch Ljava/lang/Exception; {:try_start_35 .. :try_end_35} :catch_8

    if-eqz v1, :cond_29

    .line 185
    :try_start_36
    invoke-static {}, Lcom/d0j/engine/vm/VMStateHub;->get()Lcom/d0j/engine/vm/VMStateProvider;

    move-result-object v1

    .line 186
    .restart local v1    # "current":Lcom/d0j/engine/vm/VMStateProvider;
    instance-of v2, v1, Lcom/d0j/engine/vm/VMProbeStateProvider;

    if-eqz v2, :cond_27

    .line 187
    move-object v2, v1

    check-cast v2, Lcom/d0j/engine/vm/VMProbeStateProvider;

    invoke-virtual {v2}, Lcom/d0j/engine/vm/VMProbeStateProvider;->reader()Lcom/d0j/engine/vm/VMMemoryReader;

    move-result-object v16

    goto :goto_c

    :cond_27
    nop

    :goto_c
    move-object/from16 v2, v16

    .line 188
    .restart local v2    # "reader":Lcom/d0j/engine/vm/VMMemoryReader;
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 189
    .restart local v8    # "value":Lorg/json/JSONObject;
    instance-of v9, v2, Lcom/d0j/engine/vm/VMRemoteMemoryReader;

    if-eqz v9, :cond_28

    .line 190
    const-string v9, "maps"

    new-instance v10, Lorg/json/JSONArray;

    move-object v12, v2

    check-cast v12, Lcom/d0j/engine/vm/VMRemoteMemoryReader;

    invoke-virtual {v12}, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->maps()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v10, v12}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 191
    const-string v9, "MAPS_READY"

    invoke-virtual {v8, v14, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 192
    move-object v9, v2

    check-cast v9, Lcom/d0j/engine/vm/VMRemoteMemoryReader;

    invoke-virtual {v9}, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->process()I

    move-result v9

    invoke-virtual {v8, v7, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto :goto_d

    .line 194
    :cond_28
    const-string v7, "maps"

    new-instance v9, Lorg/json/JSONArray;

    invoke-direct {v9}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v8, v7, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 195
    const-string v7, "NO_MEMORY_READER"

    invoke-virtual {v8, v14, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 196
    const-string v7, "SWITCH_TO_PROBE_FIRST_AND_ATTACH_READER"

    invoke-virtual {v8, v3, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 198
    :goto_d
    invoke-virtual {v8}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_36
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_36 .. :try_end_36} :catch_5
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_36} :catch_4

    .line 199
    .end local v1    # "current":Lcom/d0j/engine/vm/VMStateProvider;
    .end local v2    # "reader":Lcom/d0j/engine/vm/VMMemoryReader;
    .end local v8    # "value":Lorg/json/JSONObject;
    goto/16 :goto_e

    :cond_29
    :try_start_37
    const-string v1, "probeCapture"

    invoke-virtual {v1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_37
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_37 .. :try_end_37} :catch_9
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_37} :catch_8

    const-string v7, "before"

    if-eqz v1, :cond_2a

    .line 200
    :try_start_38
    invoke-direct/range {p0 .. p0}, Lcom/d0j/engine/vm/SystemCallProvider;->probe()Lcom/d0j/engine/vm/VMStateProbe;

    move-result-object v21

    invoke-virtual {v5, v2, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    const-string v1, "base"

    const-wide/16 v8, 0x0

    invoke-virtual {v5, v1, v8, v9}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v23

    const-string v1, "length"

    .line 201
    const/4 v8, 0x0

    invoke-virtual {v5, v1, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v25

    const-string v1, "stride"

    const/4 v8, 0x4

    invoke-virtual {v5, v1, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v26

    .line 200
    invoke-virtual/range {v21 .. v26}, Lcom/d0j/engine/vm/VMStateProbe;->capture(Ljava/lang/String;JII)I

    move-result v1

    .line 202
    .local v1, "samples":I
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 203
    .restart local v8    # "value":Lorg/json/JSONObject;
    invoke-virtual {v5, v2, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v2, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 204
    const-string v2, "samples"

    invoke-virtual {v8, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 205
    const-string v2, "CAPTURED"

    invoke-virtual {v8, v14, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 206
    invoke-virtual {v8}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v6, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_38
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_38 .. :try_end_38} :catch_5
    .catch Ljava/lang/Exception; {:try_start_38 .. :try_end_38} :catch_4

    .line 207
    .end local v1    # "samples":I
    .end local v8    # "value":Lorg/json/JSONObject;
    goto :goto_e

    :cond_2a
    :try_start_39
    const-string v1, "probeDiff"

    invoke-virtual {v1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_39
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_39 .. :try_end_39} :catch_9
    .catch Ljava/lang/Exception; {:try_start_39 .. :try_end_39} :catch_8

    if-eqz v1, :cond_2b

    .line 208
    :try_start_3a
    invoke-direct/range {p0 .. p0}, Lcom/d0j/engine/vm/SystemCallProvider;->probe()Lcom/d0j/engine/vm/VMStateProbe;

    move-result-object v1

    invoke-virtual {v5, v7, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v7, "after"

    const-string v8, "after"

    .line 209
    invoke-virtual {v5, v7, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "limit"

    const/16 v9, 0x20

    invoke-virtual {v5, v8, v9}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v8

    .line 208
    invoke-virtual {v1, v2, v7, v8}, Lcom/d0j/engine/vm/VMStateProbe;->report(Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    .line 209
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    .line 208
    invoke-virtual {v4, v6, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3a
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_3a .. :try_end_3a} :catch_5
    .catch Ljava/lang/Exception; {:try_start_3a .. :try_end_3a} :catch_4

    goto :goto_e

    .line 210
    :cond_2b
    :try_start_3b
    const-string v1, "probeClear"

    invoke-virtual {v1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    .line 211
    invoke-direct/range {p0 .. p0}, Lcom/d0j/engine/vm/SystemCallProvider;->probe()Lcom/d0j/engine/vm/VMStateProbe;

    move-result-object v1

    invoke-virtual {v1}, Lcom/d0j/engine/vm/VMStateProbe;->clear()V

    .line 212
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "PROBE_CLEARED"

    invoke-virtual {v1, v14, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v6, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3b
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_3b .. :try_end_3b} :catch_9
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_3b} :catch_8

    .line 216
    :goto_e
    move-object/from16 v1, v20

    const/4 v2, 0x1

    :try_start_3c
    invoke-virtual {v4, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .end local v17    # "core":Lcom/d0j/engine/vm/VMCore;
    goto/16 :goto_15

    .line 222
    :catch_6
    move-exception v0

    goto :goto_12

    .line 217
    :catch_7
    move-exception v0

    :goto_f
    move-object v2, v0

    move-object/from16 v7, v18

    goto :goto_10

    .line 214
    .restart local v17    # "core":Lcom/d0j/engine/vm/VMCore;
    :cond_2c
    move-object/from16 v1, v20

    new-instance v2, Lcom/d0j/engine/vm/VMCore$VMException;

    const-string v6, "UNKNOWN_OP"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Unknown VM operation: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v2, v6, v7}, Lcom/d0j/engine/vm/VMCore$VMException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .end local v4    # "out":Landroid/os/Bundle;
    .end local v5    # "args":Landroid/os/Bundle;
    .end local v11    # "op":Ljava/lang/String;
    .end local p1    # "method":Ljava/lang/String;
    .end local p2    # "arg":Ljava/lang/String;
    .end local p3    # "extras":Landroid/os/Bundle;
    throw v2
    :try_end_3c
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_3c .. :try_end_3c} :catch_7
    .catch Ljava/lang/Exception; {:try_start_3c .. :try_end_3c} :catch_6

    .line 222
    .end local v17    # "core":Lcom/d0j/engine/vm/VMCore;
    .restart local v4    # "out":Landroid/os/Bundle;
    .restart local v5    # "args":Landroid/os/Bundle;
    .restart local v11    # "op":Ljava/lang/String;
    .restart local p1    # "method":Ljava/lang/String;
    .restart local p2    # "arg":Ljava/lang/String;
    .restart local p3    # "extras":Landroid/os/Bundle;
    :catch_8
    move-exception v0

    move-object/from16 v1, v20

    goto :goto_12

    .line 217
    :catch_9
    move-exception v0

    move-object/from16 v1, v20

    goto :goto_f

    .line 222
    :catch_a
    move-exception v0

    goto :goto_11

    .line 217
    :catch_b
    move-exception v0

    move-object/from16 v19, v8

    move-object v1, v9

    goto :goto_f

    :catch_c
    move-exception v0

    move-object/from16 v18, v7

    move-object/from16 v19, v8

    move-object v1, v9

    move-object v2, v0

    :goto_10
    move-object/from16 v6, v19

    goto :goto_14

    .line 222
    :catch_d
    move-exception v0

    move-object/from16 v18, v7

    :goto_11
    move-object/from16 v19, v8

    move-object v1, v9

    :goto_12
    move-object v2, v0

    .line 223
    .local v2, "e":Ljava/lang/Exception;
    :goto_13
    const/4 v6, 0x0

    invoke-virtual {v4, v1, v6}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 224
    const-string v1, "VM_ERROR"

    move-object/from16 v6, v19

    invoke-virtual {v4, v6, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 225
    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v3, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 226
    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v7, v18

    invoke-virtual {v4, v7, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_16

    .line 217
    .end local v2    # "e":Ljava/lang/Exception;
    :catch_e
    move-exception v0

    move-object v6, v8

    move-object v1, v9

    move-object v2, v0

    .line 218
    .local v2, "e":Lcom/d0j/engine/vm/VMCore$VMException;
    :goto_14
    const/4 v8, 0x0

    invoke-virtual {v4, v1, v8}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 219
    iget-object v1, v2, Lcom/d0j/engine/vm/VMCore$VMException;->code:Ljava/lang/String;

    invoke-virtual {v4, v6, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 220
    iget-object v1, v2, Lcom/d0j/engine/vm/VMCore$VMException;->code:Ljava/lang/String;

    invoke-virtual {v4, v3, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 221
    invoke-virtual {v2}, Lcom/d0j/engine/vm/VMCore$VMException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v7, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    .end local v2    # "e":Lcom/d0j/engine/vm/VMCore$VMException;
    :goto_15
    nop

    .line 228
    :goto_16
    return-object v4
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;

    .line 424
    const/4 v0, 0x0

    return v0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;

    .line 420
    const/4 v0, 0x0

    return-object v0
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;

    .line 422
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()Z
    .locals 1

    .line 30
    invoke-virtual {p0}, Lcom/d0j/engine/vm/SystemCallProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/d0j/engine/vm/VMCore;->get(Landroid/content/Context;)Lcom/d0j/engine/vm/VMCore;

    .line 31
    const/4 v0, 0x1

    return v0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "projection"    # [Ljava/lang/String;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;
    .param p5, "sortOrder"    # Ljava/lang/String;

    .line 418
    const/4 v0, 0x0

    return-object v0
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;

    .line 426
    const/4 v0, 0x0

    return v0
.end method
