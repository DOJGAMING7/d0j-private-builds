.class public final Lcom/d0j/engine/vm/VMInputProvider;
.super Landroid/content/ContentProvider;
.source "VMInputProvider.java"


# static fields
.field public static final AUTHORITY_PREFIX:Ljava/lang/String; = ".vminput.p"

.field private static injector:Lcom/d0j/engine/vm/VMActivityInputInjector;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    return-void
.end method

.method private processIndex()I
    .locals 7

    .line 70
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Landroid/content/ComponentName;

    .line 71
    invoke-virtual {p0}, Lcom/d0j/engine/vm/VMInputProvider;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 72
    .local v1, "component":Landroid/content/ComponentName;
    nop

    .line 73
    invoke-virtual {p0}, Lcom/d0j/engine/vm/VMInputProvider;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Landroid/content/pm/PackageManager;->getProviderInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ProviderInfo;

    move-result-object v2

    .line 74
    .local v2, "info":Landroid/content/pm/ProviderInfo;
    if-eqz v2, :cond_0

    iget-object v3, v2, Landroid/content/pm/ProviderInfo;->metaData:Landroid/os/Bundle;

    if-eqz v3, :cond_0

    .line 75
    iget-object v3, v2, Landroid/content/pm/ProviderInfo;->metaData:Landroid/os/Bundle;

    const-string v4, "vm.process"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 76
    .local v3, "label":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x1

    if-le v4, v5, :cond_0

    invoke-virtual {v3, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v6, 0x70

    if-ne v4, v6, :cond_0

    .line 77
    invoke-virtual {v3, v5}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0xa

    invoke-static {v4, v5}, Ljava/lang/Character;->digit(CI)I

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 78
    .local v4, "index":I
    if-ltz v4, :cond_0

    const/4 v5, 0x3

    if-gt v4, v5, :cond_0

    return v4

    .line 81
    .end local v3    # "label":Ljava/lang/String;
    .end local v4    # "index":I
    :cond_0
    return v0

    .line 82
    .end local v1    # "component":Landroid/content/ComponentName;
    .end local v2    # "info":Landroid/content/pm/ProviderInfo;
    :catch_0
    move-exception v1

    .line 83
    .local v1, "ignored":Ljava/lang/Exception;
    return v0
.end method

.method private static putJson(Landroid/os/Bundle;Lorg/json/JSONObject;)V
    .locals 3
    .param p0, "out"    # Landroid/os/Bundle;
    .param p1, "value"    # Lorg/json/JSONObject;

    .line 88
    const-string v0, "json"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    const-string v0, "state"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    const-string v0, "reason"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    const/4 v0, 0x0

    const-string v1, "ready"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p0, v1, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 92
    return-void
.end method


# virtual methods
.method public call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 19
    .param p1, "method"    # Ljava/lang/String;
    .param p2, "arg"    # Ljava/lang/String;
    .param p3, "extras"    # Landroid/os/Bundle;

    .line 23
    const-string v0, "status"

    const-string v1, "code"

    const-string v2, "ok"

    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 24
    .local v3, "out":Landroid/os/Bundle;
    if-nez p3, :cond_0

    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    goto :goto_0

    :cond_0
    move-object/from16 v4, p3

    .line 26
    .local v4, "args":Landroid/os/Bundle;
    :goto_0
    const/4 v5, 0x0

    :try_start_0
    const-string v6, "INPUT"
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    move-object/from16 v7, p1

    :try_start_1
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    .line 27
    invoke-virtual {v3, v2, v5}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 28
    const-string v0, "UNSUPPORTED_METHOD"

    invoke-virtual {v3, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 29
    return-object v3

    .line 31
    :cond_1
    sget-object v6, Lcom/d0j/engine/vm/VMInputProvider;->injector:Lcom/d0j/engine/vm/VMActivityInputInjector;

    if-nez v6, :cond_2

    new-instance v6, Lcom/d0j/engine/vm/VMActivityInputInjector;

    invoke-direct {v6}, Lcom/d0j/engine/vm/VMActivityInputInjector;-><init>()V

    sput-object v6, Lcom/d0j/engine/vm/VMInputProvider;->injector:Lcom/d0j/engine/vm/VMActivityInputInjector;

    .line 32
    :cond_2
    const-string v6, "op"

    invoke-virtual {v4, v6, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 33
    .local v6, "op":Ljava/lang/String;
    const-string v8, "ping"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const-string v9, "reason"

    if-nez v8, :cond_a

    :try_start_2
    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    move-object/from16 v18, v6

    goto/16 :goto_1

    .line 41
    :cond_3
    const-string v0, "tap"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    const-string v8, "injected"

    const/4 v10, 0x0

    if-eqz v0, :cond_5

    .line 42
    :try_start_3
    sget-object v0, Lcom/d0j/engine/vm/VMInputProvider;->injector:Lcom/d0j/engine/vm/VMActivityInputInjector;

    const-string v11, "x"

    invoke-virtual {v4, v11, v10}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result v11

    const-string v12, "y"

    invoke-virtual {v4, v12, v10}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result v10

    invoke-virtual {v0, v11, v10}, Lcom/d0j/engine/vm/VMActivityInputInjector;->tap(FF)Z

    move-result v0

    .line 43
    .local v0, "done":Z
    invoke-virtual {v3, v8, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 44
    if-nez v0, :cond_4

    sget-object v8, Lcom/d0j/engine/vm/VMInputProvider;->injector:Lcom/d0j/engine/vm/VMActivityInputInjector;

    invoke-virtual {v8}, Lcom/d0j/engine/vm/VMActivityInputInjector;->reason()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v9, v8}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    .end local v0    # "done":Z
    :cond_4
    move-object/from16 v18, v6

    goto/16 :goto_3

    :cond_5
    const-string v0, "path"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 46
    sget-object v0, Lcom/d0j/engine/vm/VMInputProvider;->injector:Lcom/d0j/engine/vm/VMActivityInputInjector;

    const-string v10, "json"

    const-string v11, "{}"

    invoke-virtual {v4, v10, v11}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Lcom/d0j/engine/vm/VMActivityInputInjector;->path(Ljava/lang/String;)Z

    move-result v0

    .line 47
    .restart local v0    # "done":Z
    invoke-virtual {v3, v8, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 48
    if-nez v0, :cond_6

    sget-object v8, Lcom/d0j/engine/vm/VMInputProvider;->injector:Lcom/d0j/engine/vm/VMActivityInputInjector;

    invoke-virtual {v8}, Lcom/d0j/engine/vm/VMActivityInputInjector;->reason()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v9, v8}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    .end local v0    # "done":Z
    :cond_6
    move-object/from16 v18, v6

    goto/16 :goto_3

    :cond_7
    const-string v0, "swipe"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 50
    sget-object v11, Lcom/d0j/engine/vm/VMInputProvider;->injector:Lcom/d0j/engine/vm/VMActivityInputInjector;

    const-string v0, "x1"

    invoke-virtual {v4, v0, v10}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result v12

    const-string v0, "y1"

    invoke-virtual {v4, v0, v10}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result v13

    const-string v0, "x2"

    .line 51
    invoke-virtual {v4, v0, v10}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result v14

    const-string v0, "y2"

    invoke-virtual {v4, v0, v10}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result v15

    const-string v0, "duration"

    move-object/from16 v18, v6

    .end local v6    # "op":Ljava/lang/String;
    .local v18, "op":Ljava/lang/String;
    const-wide/16 v5, 0xb4

    invoke-virtual {v4, v0, v5, v6}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v16

    .line 50
    invoke-virtual/range {v11 .. v17}, Lcom/d0j/engine/vm/VMActivityInputInjector;->swipe(FFFFJ)Z

    move-result v0

    .line 52
    .restart local v0    # "done":Z
    invoke-virtual {v3, v8, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 53
    if-nez v0, :cond_8

    sget-object v5, Lcom/d0j/engine/vm/VMInputProvider;->injector:Lcom/d0j/engine/vm/VMActivityInputInjector;

    invoke-virtual {v5}, Lcom/d0j/engine/vm/VMActivityInputInjector;->reason()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v9, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    .end local v0    # "done":Z
    :cond_8
    goto :goto_3

    .line 55
    .end local v18    # "op":Ljava/lang/String;
    .restart local v6    # "op":Ljava/lang/String;
    :cond_9
    move-object/from16 v18, v6

    .end local v6    # "op":Ljava/lang/String;
    .restart local v18    # "op":Ljava/lang/String;
    const/4 v5, 0x0

    invoke-virtual {v3, v2, v5}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 56
    const-string v0, "UNKNOWN_OP"

    invoke-virtual {v3, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 57
    return-object v3

    .line 33
    .end local v18    # "op":Ljava/lang/String;
    .restart local v6    # "op":Ljava/lang/String;
    :cond_a
    move-object/from16 v18, v6

    .line 34
    .end local v6    # "op":Ljava/lang/String;
    .restart local v18    # "op":Ljava/lang/String;
    :goto_1
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 35
    .local v0, "value":Lorg/json/JSONObject;
    const-string v5, "ready"

    sget-object v6, Lcom/d0j/engine/vm/VMInputProvider;->injector:Lcom/d0j/engine/vm/VMActivityInputInjector;

    invoke-virtual {v6}, Lcom/d0j/engine/vm/VMActivityInputInjector;->isReady()Z

    move-result v6

    invoke-virtual {v0, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 36
    sget-object v5, Lcom/d0j/engine/vm/VMInputProvider;->injector:Lcom/d0j/engine/vm/VMActivityInputInjector;

    invoke-virtual {v5}, Lcom/d0j/engine/vm/VMActivityInputInjector;->reason()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v9, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 37
    const-string v5, "boundActivity"

    invoke-static {}, Lcom/d0j/engine/vm/VMActivityInputInjector;->boundActivity()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 38
    const-string v5, "process"

    invoke-direct/range {p0 .. p0}, Lcom/d0j/engine/vm/VMInputProvider;->processIndex()I

    move-result v6

    invoke-virtual {v0, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 39
    const-string v5, "state"

    sget-object v6, Lcom/d0j/engine/vm/VMInputProvider;->injector:Lcom/d0j/engine/vm/VMActivityInputInjector;

    invoke-virtual {v6}, Lcom/d0j/engine/vm/VMActivityInputInjector;->isReady()Z

    move-result v6

    if-eqz v6, :cond_b

    const-string v6, "INPUT_READY"

    goto :goto_2

    :cond_b
    const-string v6, "INPUT_PENDING"

    :goto_2
    invoke-virtual {v0, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 40
    invoke-static {v3, v0}, Lcom/d0j/engine/vm/VMInputProvider;->putJson(Landroid/os/Bundle;Lorg/json/JSONObject;)V

    .line 41
    .end local v0    # "value":Lorg/json/JSONObject;
    nop

    .line 59
    :goto_3
    const/4 v0, 0x1

    invoke-virtual {v3, v2, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 64
    .end local v18    # "op":Ljava/lang/String;
    goto :goto_5

    .line 60
    :catch_0
    move-exception v0

    goto :goto_4

    :catch_1
    move-exception v0

    move-object/from16 v7, p1

    .line 61
    .local v0, "e":Ljava/lang/Exception;
    :goto_4
    const/4 v5, 0x0

    invoke-virtual {v3, v2, v5}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 62
    const-string v2, "INPUT_ERROR"

    invoke-virtual {v3, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "message"

    invoke-virtual {v3, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_5
    return-object v3
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;

    .line 101
    const/4 v0, 0x0

    return v0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;

    .line 97
    const/4 v0, 0x0

    return-object v0
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;

    .line 99
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()Z
    .locals 2

    .line 17
    new-instance v0, Lcom/d0j/engine/vm/VMActivityInputInjector;

    invoke-direct {v0}, Lcom/d0j/engine/vm/VMActivityInputInjector;-><init>()V

    sput-object v0, Lcom/d0j/engine/vm/VMInputProvider;->injector:Lcom/d0j/engine/vm/VMActivityInputInjector;

    .line 18
    invoke-virtual {p0}, Lcom/d0j/engine/vm/VMInputProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0}, Lcom/d0j/engine/vm/VMInputProvider;->processIndex()I

    move-result v1

    invoke-static {v0, v1}, Lcom/d0j/engine/vm/VMLifecycleMonitor;->install(Landroid/content/Context;I)V

    .line 19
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

    .line 95
    const/4 v0, 0x0

    return-object v0
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;

    .line 103
    const/4 v0, 0x0

    return v0
.end method
