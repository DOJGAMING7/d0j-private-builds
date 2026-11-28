.class public final Lcom/d0j/engine/vm/VMHookInstaller;
.super Ljava/lang/Object;
.source "VMHookInstaller.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d0j/engine/vm/VMHookInstaller$ActivityManagerHandler;,
        Lcom/d0j/engine/vm/VMHookInstaller$PackageManagerHandler;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "D0JVM"

.field private static lastReport:Lorg/json/JSONObject;


# direct methods
.method static bridge synthetic -$$Nest$smsafe(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/d0j/engine/vm/VMHookInstaller;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smtargetPackage(Landroid/content/Intent;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/d0j/engine/vm/VMHookInstaller;->targetPackage(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized attach(Landroid/content/Context;)Lorg/json/JSONObject;
    .locals 17
    .param p0, "context"    # Landroid/content/Context;

    const-class v1, Lcom/d0j/engine/vm/VMHookInstaller;

    monitor-enter v1

    .line 45
    :try_start_0
    invoke-static {}, Lcom/d0j/engine/vm/VMHiddenApi;->exempt()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "ATTEMPTED"

    goto :goto_0

    :cond_0
    const-string v0, "UNAVAILABLE"

    :goto_0
    move-object v2, v0

    .line 46
    .local v2, "hidden":Ljava/lang/String;
    const-string v0, "NOT_ATTEMPTED"

    move-object v3, v0

    .line 47
    .local v3, "instrumentation":Ljava/lang/String;
    const-string v0, "NOT_ATTEMPTED"

    move-object v4, v0

    .line 48
    .local v4, "activityManager":Ljava/lang/String;
    const-string v0, "NOT_ATTEMPTED"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    move-object v5, v0

    .line 49
    .local v5, "packageManager":Ljava/lang/String;
    const/4 v6, 0x0

    .line 52
    .local v6, "failure":Ljava/lang/String;
    :try_start_1
    invoke-static {}, Lcom/d0j/engine/vm/VMHookInstaller;->hookInstrumentation()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 57
    .end local v3    # "instrumentation":Ljava/lang/String;
    .local v0, "instrumentation":Ljava/lang/String;
    move-object v9, v0

    goto :goto_1

    .line 53
    .end local v0    # "instrumentation":Ljava/lang/String;
    .restart local v3    # "instrumentation":Ljava/lang/String;
    :catchall_0
    move-exception v0

    move-object v7, v0

    move-object v0, v7

    .line 54
    .local v0, "e":Ljava/lang/Throwable;
    :try_start_2
    invoke-static {v0}, Lcom/d0j/engine/vm/VMHookInstaller;->describe(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v7

    move-object v6, v7

    .line 55
    const-string v7, "FAILED"

    move-object v3, v7

    .line 56
    const-string v7, "D0JVM"

    const-string v8, "Instrumentation hook failed"

    invoke-static {v7, v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    move-object v9, v3

    .line 59
    .end local v0    # "e":Ljava/lang/Throwable;
    .end local v3    # "instrumentation":Ljava/lang/String;
    .local v9, "instrumentation":Ljava/lang/String;
    :goto_1
    :try_start_3
    invoke-static/range {p0 .. p0}, Lcom/d0j/engine/vm/VMHookInstaller;->hookActivityManager(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 64
    .end local v4    # "activityManager":Ljava/lang/String;
    .local v0, "activityManager":Ljava/lang/String;
    move-object v10, v0

    goto :goto_2

    .line 60
    .end local v0    # "activityManager":Ljava/lang/String;
    .restart local v4    # "activityManager":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object v3, v0

    move-object v0, v3

    .line 61
    .local v0, "e":Ljava/lang/Throwable;
    if-nez v6, :cond_1

    :try_start_4
    invoke-static {v0}, Lcom/d0j/engine/vm/VMHookInstaller;->describe(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    move-object v6, v3

    .line 62
    :cond_1
    const-string v3, "FAILED"

    .line 63
    .end local v4    # "activityManager":Ljava/lang/String;
    .local v3, "activityManager":Ljava/lang/String;
    const-string v4, "D0JVM"

    const-string v7, "ActivityManager hook failed"

    invoke-static {v4, v7, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    move-object v10, v3

    .line 66
    .end local v0    # "e":Ljava/lang/Throwable;
    .end local v3    # "activityManager":Ljava/lang/String;
    .local v10, "activityManager":Ljava/lang/String;
    :goto_2
    :try_start_5
    invoke-static/range {p0 .. p0}, Lcom/d0j/engine/vm/VMHookInstaller;->hookPackageManager(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 71
    .end local v5    # "packageManager":Ljava/lang/String;
    .local v0, "packageManager":Ljava/lang/String;
    move-object v11, v0

    move-object v12, v6

    goto :goto_3

    .line 67
    .end local v0    # "packageManager":Ljava/lang/String;
    .restart local v5    # "packageManager":Ljava/lang/String;
    :catchall_2
    move-exception v0

    move-object v3, v0

    move-object v0, v3

    .line 68
    .local v0, "e":Ljava/lang/Throwable;
    if-nez v6, :cond_2

    :try_start_6
    invoke-static {v0}, Lcom/d0j/engine/vm/VMHookInstaller;->describe(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    move-object v6, v3

    .line 69
    :cond_2
    const-string v3, "FAILED"

    .line 70
    .end local v5    # "packageManager":Ljava/lang/String;
    .local v3, "packageManager":Ljava/lang/String;
    const-string v4, "D0JVM"

    const-string v5, "PackageManager hook failed"

    invoke-static {v4, v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v11, v3

    move-object v12, v6

    .line 73
    .end local v0    # "e":Ljava/lang/Throwable;
    .end local v3    # "packageManager":Ljava/lang/String;
    .end local v6    # "failure":Ljava/lang/String;
    .local v11, "packageManager":Ljava/lang/String;
    .local v12, "failure":Ljava/lang/String;
    :goto_3
    const-string v0, "ATTACHED"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    move v13, v0

    .line 74
    .local v13, "redirectReady":Z
    if-eqz v13, :cond_3

    const-string v0, "ATTACHED"

    .line 75
    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "ATTACHED"

    .line 76
    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    goto :goto_4

    :cond_3
    const/4 v0, 0x0

    :goto_4
    move v14, v0

    .line 79
    .local v14, "ready":Z
    if-eqz v13, :cond_4

    new-instance v0, Lcom/d0j/engine/vm/AttachedInstrumentation;

    invoke-direct {v0}, Lcom/d0j/engine/vm/AttachedInstrumentation;-><init>()V

    invoke-static {v0}, Lcom/d0j/engine/vm/VMRuntime;->install(Lcom/d0j/engine/vm/VMInstrumentation;)V

    goto :goto_5

    .line 80
    :cond_4
    invoke-static {}, Lcom/d0j/engine/vm/VMRuntime;->resetToStub()V

    .line 82
    :goto_5
    if-eqz v13, :cond_5

    const-string v0, "AVAILABLE"

    goto :goto_6

    :cond_5
    const-string v0, "UNAVAILABLE"

    :goto_6
    move-object v6, v0

    .line 83
    .local v6, "redirect":Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "inst="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " am="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " pm="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    move-object v15, v0

    .line 84
    .local v15, "detail":Ljava/lang/String;
    const/16 v16, 0x0

    .line 86
    .local v16, "result":Lorg/json/JSONObject;
    nop

    .line 87
    if-eqz v14, :cond_6

    :try_start_7
    const-string v0, "HOOKS_ATTACHED_NOT_DEVICE_VERIFIED"

    move-object v8, v0

    goto :goto_9

    .line 89
    :catch_0
    move-exception v0

    goto :goto_a

    .line 88
    :cond_6
    if-nez v12, :cond_7

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ONE_OR_MORE_HOOKS_FAILED \u00b7 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    :goto_7
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_8

    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u00b7 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    goto :goto_7

    :goto_8
    move-object v8, v0

    .line 86
    :goto_9
    move-object v3, v9

    move-object v4, v10

    move-object v5, v11

    move v7, v14

    invoke-static/range {v2 .. v8}, Lcom/d0j/engine/vm/VMHookInstaller;->build(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    move-object/from16 v16, v0

    .line 89
    :goto_a
    nop

    .line 90
    if-nez v16, :cond_8

    :try_start_8
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    move-object/from16 v16, v0

    .line 91
    :cond_8
    sput-object v16, Lcom/d0j/engine/vm/VMHookInstaller;->lastReport:Lorg/json/JSONObject;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 92
    monitor-exit v1

    return-object v16

    .line 44
    .end local v2    # "hidden":Ljava/lang/String;
    .end local v6    # "redirect":Ljava/lang/String;
    .end local v9    # "instrumentation":Ljava/lang/String;
    .end local v10    # "activityManager":Ljava/lang/String;
    .end local v11    # "packageManager":Ljava/lang/String;
    .end local v12    # "failure":Ljava/lang/String;
    .end local v13    # "redirectReady":Z
    .end local v14    # "ready":Z
    .end local v15    # "detail":Ljava/lang/String;
    .end local v16    # "result":Lorg/json/JSONObject;
    .end local p0    # "context":Landroid/content/Context;
    :catchall_3
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private static build(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Lorg/json/JSONObject;
    .locals 3
    .param p0, "hidden"    # Ljava/lang/String;
    .param p1, "instrumentation"    # Ljava/lang/String;
    .param p2, "activityManager"    # Ljava/lang/String;
    .param p3, "packageManager"    # Ljava/lang/String;
    .param p4, "redirect"    # Ljava/lang/String;
    .param p5, "ready"    # Z
    .param p6, "reason"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 106
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 107
    .local v0, "value":Lorg/json/JSONObject;
    const-string v1, "hiddenApi"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 108
    const-string v1, "instrumentation"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 109
    const-string v1, "activityManager"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 110
    const-string v1, "packageManager"

    invoke-virtual {v0, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 111
    const-string v1, "redirect"

    invoke-virtual {v0, v1, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 112
    const-string v1, "ready"

    invoke-virtual {v0, v1, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 113
    const-string v1, "verifiedOnDevice"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 114
    if-eqz p5, :cond_0

    const-string v1, "HOOK_ATTACHED"

    goto :goto_0

    :cond_0
    const-string v1, "HOOK_PENDING"

    :goto_0
    const-string v2, "state"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 115
    const-string v1, "reason"

    invoke-virtual {v0, v1, p6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 116
    return-object v0
.end method

.method private static describe(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 4
    .param p0, "e"    # Ljava/lang/Throwable;

    .line 120
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 121
    .local v0, "message":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, ""

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private static hookActivityManager(Landroid/content/Context;)Ljava/lang/String;
    .locals 16
    .param p0, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 139
    const/4 v1, 0x0

    .line 140
    .local v1, "original":Ljava/lang/Object;
    const/4 v0, 0x0

    .line 141
    .local v0, "serviceFailure":Ljava/lang/Throwable;
    const-string v2, "android.app.ActivityManager"

    const-string v3, "android.app.ActivityTaskManager"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v4

    .line 142
    .local v4, "managers":[Ljava/lang/String;
    array-length v5, v4

    const/4 v6, 0x0

    move-object v7, v0

    const/4 v8, 0x0

    .end local v0    # "serviceFailure":Ljava/lang/Throwable;
    .local v7, "serviceFailure":Ljava/lang/Throwable;
    :goto_0
    const/4 v9, 0x0

    const/4 v10, 0x1

    if-ge v8, v5, :cond_2

    aget-object v11, v4, v8

    .line 144
    .local v11, "name":Ljava/lang/String;
    :try_start_0
    invoke-static {v11}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 145
    .local v0, "manager":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v12, "getService"

    new-array v13, v6, [Ljava/lang/Class;

    invoke-virtual {v0, v12, v13}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v12

    .line 146
    .local v12, "getService":Ljava/lang/reflect/Method;
    invoke-virtual {v12, v10}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 147
    new-array v13, v6, [Ljava/lang/Object;

    invoke-virtual {v12, v9, v13}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 148
    .local v13, "service":Ljava/lang/Object;
    if-eqz v13, :cond_0

    move-object v1, v13

    goto :goto_2

    .line 151
    .end local v0    # "manager":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v12    # "getService":Ljava/lang/reflect/Method;
    .end local v13    # "service":Ljava/lang/Object;
    :cond_0
    goto :goto_1

    .line 149
    :catchall_0
    move-exception v0

    .line 150
    .local v0, "e":Ljava/lang/Throwable;
    if-nez v7, :cond_1

    move-object v7, v0

    .line 142
    .end local v0    # "e":Ljava/lang/Throwable;
    .end local v11    # "name":Ljava/lang/String;
    :cond_1
    :goto_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 153
    :cond_2
    :goto_2
    if-nez v1, :cond_4

    .line 154
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AM getService: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 155
    if-nez v7, :cond_3

    const-string v3, "NO_SERVICE"

    goto :goto_3

    :cond_3
    invoke-static {v7}, Lcom/d0j/engine/vm/VMHookInstaller;->describe(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    :goto_3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 158
    :cond_4
    const-string v0, "android.app.IActivityManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 159
    .local v5, "api":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v5}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    new-array v8, v10, [Ljava/lang/Class;

    aput-object v5, v8, v6

    new-instance v11, Lcom/d0j/engine/vm/VMHookInstaller$ActivityManagerHandler;

    .line 160
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v12

    invoke-direct {v11, v1, v12}, Lcom/d0j/engine/vm/VMHookInstaller$ActivityManagerHandler;-><init>(Ljava/lang/Object;Landroid/content/Context;)V

    .line 159
    invoke-static {v0, v8, v11}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v8

    .line 162
    .local v8, "proxy":Ljava/lang/Object;
    const/4 v11, 0x0

    .line 163
    .local v11, "singleton":Ljava/lang/reflect/Field;
    const/4 v0, 0x0

    .line 164
    .local v0, "fieldFailure":Ljava/lang/Throwable;
    const/4 v12, 0x2

    new-array v12, v12, [[Ljava/lang/String;

    const-string v13, "IActivityManagerSingleton"

    filled-new-array {v2, v13}, [Ljava/lang/String;

    move-result-object v2

    aput-object v2, v12, v6

    const-string v2, "IActivityTaskManagerSingleton"

    filled-new-array {v3, v2}, [Ljava/lang/String;

    move-result-object v2

    aput-object v2, v12, v10

    move-object v2, v12

    .line 168
    .local v2, "candidates":[[Ljava/lang/String;
    array-length v3, v2

    move-object v12, v0

    const/4 v13, 0x0

    .end local v0    # "fieldFailure":Ljava/lang/Throwable;
    .local v12, "fieldFailure":Ljava/lang/Throwable;
    :goto_4
    if-ge v13, v3, :cond_7

    aget-object v14, v2, v13

    .line 170
    .local v14, "candidate":[Ljava/lang/String;
    :try_start_1
    aget-object v0, v14, v6

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    aget-object v15, v14, v10

    invoke-virtual {v0, v15}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 171
    .local v0, "found":Ljava/lang/reflect/Field;
    invoke-virtual {v0, v10}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 172
    invoke-virtual {v0, v9}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v15, :cond_5

    move-object v11, v0

    goto :goto_6

    .line 175
    .end local v0    # "found":Ljava/lang/reflect/Field;
    :cond_5
    goto :goto_5

    .line 173
    :catchall_1
    move-exception v0

    .line 174
    .local v0, "e":Ljava/lang/Throwable;
    if-nez v12, :cond_6

    move-object v12, v0

    .line 168
    .end local v0    # "e":Ljava/lang/Throwable;
    .end local v14    # "candidate":[Ljava/lang/String;
    :cond_6
    :goto_5
    add-int/lit8 v13, v13, 0x1

    goto :goto_4

    .line 177
    :cond_7
    :goto_6
    if-nez v11, :cond_9

    .line 178
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "AM singleton: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 179
    if-nez v12, :cond_8

    const-string v6, "NO_SINGLETON"

    goto :goto_7

    :cond_8
    invoke-static {v12}, Lcom/d0j/engine/vm/VMHookInstaller;->describe(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v6

    :goto_7
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 182
    :cond_9
    :try_start_2
    invoke-virtual {v11, v9}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 183
    .local v0, "holder":Ljava/lang/Object;
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v6, "mInstance"

    invoke-virtual {v3, v6}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 184
    .local v3, "instance":Ljava/lang/reflect/Field;
    invoke-virtual {v3, v10}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 185
    invoke-virtual {v3, v0, v8}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 188
    .end local v0    # "holder":Ljava/lang/Object;
    .end local v3    # "instance":Ljava/lang/reflect/Field;
    nop

    .line 189
    const-string v0, "ATTACHED"

    return-object v0

    .line 186
    :catchall_2
    move-exception v0

    .line 187
    .local v0, "e":Ljava/lang/Throwable;
    new-instance v3, Ljava/lang/IllegalStateException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "AM proxy set: "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {v0}, Lcom/d0j/engine/vm/VMHookInstaller;->describe(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v3, v6}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method private static hookInstrumentation()Ljava/lang/String;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 125
    const-string v0, "android.app.ActivityThread"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 126
    .local v0, "threadClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "currentActivityThread"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 127
    .local v2, "current":Ljava/lang/reflect/Method;
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 128
    const/4 v4, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v4, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 129
    .local v1, "thread":Ljava/lang/Object;
    const-string v4, "mInstrumentation"

    invoke-virtual {v0, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 130
    .local v4, "field":Ljava/lang/reflect/Field;
    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 131
    invoke-virtual {v4, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 132
    .local v3, "existing":Ljava/lang/Object;
    instance-of v5, v3, Lcom/d0j/engine/vm/HookInstrumentation;

    const-string v6, "ATTACHED"

    if-eqz v5, :cond_0

    return-object v6

    .line 133
    :cond_0
    instance-of v5, v3, Landroid/app/Instrumentation;

    if-eqz v5, :cond_1

    .line 134
    new-instance v5, Lcom/d0j/engine/vm/HookInstrumentation;

    move-object v7, v3

    check-cast v7, Landroid/app/Instrumentation;

    invoke-direct {v5, v7}, Lcom/d0j/engine/vm/HookInstrumentation;-><init>(Landroid/app/Instrumentation;)V

    invoke-virtual {v4, v1, v5}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 135
    return-object v6

    .line 133
    :cond_1
    new-instance v5, Ljava/lang/IllegalStateException;

    const-string v6, "Unexpected instrumentation instance"

    invoke-direct {v5, v6}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v5
.end method

.method private static hookPackageManager(Landroid/content/Context;)Ljava/lang/String;
    .locals 10
    .param p0, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 193
    const-string v0, "getPackageManager"

    const/4 v1, 0x0

    .line 194
    .local v1, "original":Ljava/lang/Object;
    const/4 v2, 0x0

    .line 196
    .local v2, "failure":Ljava/lang/Throwable;
    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    :try_start_0
    const-string v6, "android.app.AppGlobals"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    .line 197
    .local v6, "appGlobals":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    new-array v7, v5, [Ljava/lang/Class;

    invoke-virtual {v6, v0, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 198
    .local v7, "getService":Ljava/lang/reflect/Method;
    invoke-virtual {v7, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 199
    new-array v8, v5, [Ljava/lang/Object;

    invoke-virtual {v7, v3, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v1, v8

    .line 202
    .end local v6    # "appGlobals":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v7    # "getService":Ljava/lang/reflect/Method;
    goto :goto_0

    .line 200
    :catchall_0
    move-exception v6

    .line 201
    .local v6, "e":Ljava/lang/Throwable;
    move-object v2, v6

    .line 203
    .end local v6    # "e":Ljava/lang/Throwable;
    :goto_0
    if-nez v1, :cond_0

    .line 205
    :try_start_1
    const-string v6, "android.app.ActivityThread"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    .line 206
    .local v6, "threadClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v7, "currentActivityThread"

    new-array v8, v5, [Ljava/lang/Class;

    invoke-virtual {v6, v7, v8}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 207
    .local v7, "current":Ljava/lang/reflect/Method;
    invoke-virtual {v7, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 208
    new-array v8, v5, [Ljava/lang/Object;

    invoke-virtual {v7, v3, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    .line 209
    .local v8, "thread":Ljava/lang/Object;
    new-array v9, v5, [Ljava/lang/Class;

    invoke-virtual {v6, v0, v9}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 210
    .local v0, "getPackageManager":Ljava/lang/reflect/Method;
    invoke-virtual {v0, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 211
    new-array v9, v5, [Ljava/lang/Object;

    invoke-virtual {v0, v8, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object v1, v9

    .line 214
    .end local v0    # "getPackageManager":Ljava/lang/reflect/Method;
    .end local v6    # "threadClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v7    # "current":Ljava/lang/reflect/Method;
    .end local v8    # "thread":Ljava/lang/Object;
    goto :goto_1

    .line 212
    :catchall_1
    move-exception v0

    .line 213
    .local v0, "e":Ljava/lang/Throwable;
    if-nez v2, :cond_0

    move-object v2, v0

    .line 216
    .end local v0    # "e":Ljava/lang/Throwable;
    :cond_0
    :goto_1
    if-nez v1, :cond_2

    .line 217
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "PM getService: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 218
    if-nez v2, :cond_1

    const-string v4, "NO_SERVICE"

    goto :goto_2

    :cond_1
    invoke-static {v2}, Lcom/d0j/engine/vm/VMHookInstaller;->describe(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    :goto_2
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 221
    :cond_2
    const-string v0, "android.content.pm.IPackageManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 222
    .local v0, "api":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v6

    new-array v7, v4, [Ljava/lang/Class;

    aput-object v0, v7, v5

    new-instance v5, Lcom/d0j/engine/vm/VMHookInstaller$PackageManagerHandler;

    .line 223
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v5, v1, v8}, Lcom/d0j/engine/vm/VMHookInstaller$PackageManagerHandler;-><init>(Ljava/lang/Object;Landroid/content/Context;)V

    .line 222
    invoke-static {v6, v7, v5}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v5

    .line 225
    .local v5, "proxy":Ljava/lang/Object;
    :try_start_2
    const-string v6, "android.content.pm.PackageManager"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const-string v7, "sPackageManager"

    invoke-virtual {v6, v7}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    .line 226
    .local v6, "field":Ljava/lang/reflect/Field;
    invoke-virtual {v6, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 227
    invoke-virtual {v6, v3, v5}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 230
    .end local v6    # "field":Ljava/lang/reflect/Field;
    nop

    .line 231
    const-string v3, "ATTACHED"

    return-object v3

    .line 228
    :catchall_2
    move-exception v3

    .line 229
    .local v3, "e":Ljava/lang/Throwable;
    new-instance v4, Ljava/lang/IllegalStateException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "PM proxy set: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {v3}, Lcom/d0j/engine/vm/VMHookInstaller;->describe(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v6}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v4
.end method

.method static proxyActivity(I)Ljava/lang/String;
    .locals 1
    .param p0, "index"    # I

    .line 96
    packed-switch p0, :pswitch_data_0

    .line 100
    const-class v0, Lcom/d0j/engine/vm/VMProxyActivity0;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 99
    :pswitch_0
    const-class v0, Lcom/d0j/engine/vm/VMProxyActivity3;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 98
    :pswitch_1
    const-class v0, Lcom/d0j/engine/vm/VMProxyActivity2;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 97
    :pswitch_2
    const-class v0, Lcom/d0j/engine/vm/VMProxyActivity1;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static declared-synchronized report()Lorg/json/JSONObject;
    .locals 9

    const-class v0, Lcom/d0j/engine/vm/VMHookInstaller;

    monitor-enter v0

    .line 35
    :try_start_0
    sget-object v1, Lcom/d0j/engine/vm/VMHookInstaller;->lastReport:Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-object v1

    .line 37
    :cond_0
    :try_start_1
    const-string v2, "NOT_ATTEMPTED"

    const-string v3, "NOT_ATTEMPTED"

    const-string v4, "NOT_ATTEMPTED"

    const-string v5, "NOT_ATTEMPTED"

    const-string v6, "UNAVAILABLE"

    const/4 v7, 0x0

    const-string v8, "Hooks not attached yet"

    invoke-static/range {v2 .. v8}, Lcom/d0j/engine/vm/VMHookInstaller;->build(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object v1

    .line 39
    :catch_0
    move-exception v1

    .line 40
    .local v1, "ignored":Ljava/lang/Exception;
    :try_start_2
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return-object v2

    .line 34
    .end local v1    # "ignored":Ljava/lang/Exception;
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static safe(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "value"    # Ljava/lang/String;

    .line 382
    if-nez p0, :cond_0

    const-string v0, "app"

    goto :goto_0

    :cond_0
    const-string v0, "[^a-zA-Z0-9._-]"

    const-string v1, "_"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method private static targetPackage(Landroid/content/Intent;)Ljava/lang/String;
    .locals 3
    .param p0, "intent"    # Landroid/content/Intent;

    .line 273
    invoke-virtual {p0}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v0

    .line 274
    .local v0, "explicit":Ljava/lang/String;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    .line 275
    :cond_0
    invoke-virtual {p0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v1

    .line 276
    .local v1, "component":Landroid/content/ComponentName;
    if-nez v1, :cond_1

    const/4 v2, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    :goto_0
    return-object v2
.end method
