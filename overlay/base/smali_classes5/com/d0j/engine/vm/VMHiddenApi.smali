.class public final Lcom/d0j/engine/vm/VMHiddenApi;
.super Ljava/lang/Object;
.source "VMHiddenApi.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static exempt()Z
    .locals 12

    .line 10
    const/4 v0, 0x0

    :try_start_0
    const-class v1, Ljava/lang/Class;

    .line 11
    .local v1, "classClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v2, "forName"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v0

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 12
    .local v2, "forName":Ljava/lang/reflect/Method;
    const-string v4, "getDeclaredMethod"

    const/4 v5, 0x2

    new-array v6, v5, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    aput-object v7, v6, v0

    const-class v7, [Ljava/lang/Class;

    aput-object v7, v6, v3

    invoke-virtual {v1, v4, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 15
    .local v4, "getDeclaredMethod":Ljava/lang/reflect/Method;
    new-array v6, v3, [Ljava/lang/Object;

    const-string v7, "dalvik.system.VMRuntime"

    aput-object v7, v6, v0

    const/4 v7, 0x0

    invoke-virtual {v2, v7, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Class;

    .line 16
    .local v6, "runtimeClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    new-array v8, v5, [Ljava/lang/Object;

    const-string v9, "getRuntime"

    aput-object v9, v8, v0

    new-array v9, v0, [Ljava/lang/Class;

    aput-object v9, v8, v3

    invoke-virtual {v4, v6, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/reflect/Method;

    .line 18
    .local v8, "getRuntime":Ljava/lang/reflect/Method;
    new-array v9, v0, [Ljava/lang/Object;

    invoke-virtual {v8, v7, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 20
    .local v7, "runtime":Ljava/lang/Object;
    new-array v5, v5, [Ljava/lang/Object;

    const-string v9, "setHiddenApiExemptions"

    aput-object v9, v5, v0

    new-array v9, v3, [Ljava/lang/Class;

    const-class v10, [Ljava/lang/String;

    aput-object v10, v9, v0

    aput-object v9, v5, v3

    invoke-virtual {v4, v6, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/reflect/Method;

    .line 22
    .local v5, "setExemptions":Ljava/lang/reflect/Method;
    new-array v9, v3, [Ljava/lang/Object;

    new-array v10, v3, [Ljava/lang/String;

    const-string v11, "L"

    aput-object v11, v10, v0

    aput-object v10, v9, v0

    invoke-virtual {v5, v7, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 23
    return v3

    .line 24
    .end local v1    # "classClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v2    # "forName":Ljava/lang/reflect/Method;
    .end local v4    # "getDeclaredMethod":Ljava/lang/reflect/Method;
    .end local v5    # "setExemptions":Ljava/lang/reflect/Method;
    .end local v6    # "runtimeClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v7    # "runtime":Ljava/lang/Object;
    .end local v8    # "getRuntime":Ljava/lang/reflect/Method;
    :catchall_0
    move-exception v1

    .line 25
    .local v1, "ignored":Ljava/lang/Throwable;
    return v0
.end method
