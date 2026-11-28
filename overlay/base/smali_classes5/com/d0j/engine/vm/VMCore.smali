.class public final Lcom/d0j/engine/vm/VMCore;
.super Ljava/lang/Object;
.source "VMCore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d0j/engine/vm/VMCore$VMException;
    }
.end annotation


# static fields
.field private static final KEY_REGISTRY:Ljava/lang/String; = "registry"

.field private static final PREFS_NAME:Ljava/lang/String; = "d0j_vm"

.field private static final PROCESS_COUNT:I = 0x4

.field private static final TAG:Ljava/lang/String; = "D0JVM"

.field private static volatile instance:Lcom/d0j/engine/vm/VMCore;


# instance fields
.field private final apkDir:Ljava/io/File;

.field private final app:Landroid/content/Context;

.field private final apps:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/d0j/engine/vm/VMRegisteredApp;",
            ">;"
        }
    .end annotation
.end field

.field private final dexDir:Ljava/io/File;

.field private final libsDir:Ljava/io/File;

.field private final liveProcesses:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final loaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/ClassLoader;",
            ">;"
        }
    .end annotation
.end field

.field private final recentBroadcasts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final root:Ljava/io/File;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/d0j/engine/vm/VMCore;->apps:Ljava/util/Map;

    .line 45
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/d0j/engine/vm/VMCore;->loaders:Ljava/util/Map;

    .line 46
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/d0j/engine/vm/VMCore;->liveProcesses:Ljava/util/Set;

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/d0j/engine/vm/VMCore;->recentBroadcasts:Ljava/util/List;

    .line 50
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/d0j/engine/vm/VMCore;->app:Landroid/content/Context;

    .line 51
    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v2, "vm"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/d0j/engine/vm/VMCore;->root:Ljava/io/File;

    .line 52
    new-instance v0, Ljava/io/File;

    const-string v2, "dex"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/d0j/engine/vm/VMCore;->dexDir:Ljava/io/File;

    .line 53
    new-instance v2, Ljava/io/File;

    const-string v3, "libs"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v2, p0, Lcom/d0j/engine/vm/VMCore;->libsDir:Ljava/io/File;

    .line 54
    new-instance v3, Ljava/io/File;

    const-string v4, "apk"

    invoke-direct {v3, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v3, p0, Lcom/d0j/engine/vm/VMCore;->apkDir:Ljava/io/File;

    .line 55
    invoke-static {v1}, Lcom/d0j/engine/vm/VMCore;->mkdir(Ljava/io/File;)V

    .line 56
    invoke-static {v0}, Lcom/d0j/engine/vm/VMCore;->mkdir(Ljava/io/File;)V

    .line 57
    invoke-static {v2}, Lcom/d0j/engine/vm/VMCore;->mkdir(Ljava/io/File;)V

    .line 58
    invoke-static {v3}, Lcom/d0j/engine/vm/VMCore;->mkdir(Ljava/io/File;)V

    .line 59
    invoke-direct {p0}, Lcom/d0j/engine/vm/VMCore;->loadRegistry()V

    .line 60
    return-void
.end method

.method private static chooseLaunchActivity(Ljava/util/List;)Ljava/lang/String;
    .locals 28
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 127
    .local p0, "activities":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object/from16 v0, p0

    if-eqz v0, :cond_e

    invoke-interface/range {p0 .. p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_7

    .line 128
    :cond_0
    const-string v2, "facebook"

    const-string v3, "customtab"

    const-string v4, "custom_tab"

    const-string v5, "login"

    const-string v6, "auth"

    const-string v7, "web"

    const-string v8, "browser"

    const-string v9, "advert"

    const-string v10, "ads"

    const-string v11, "analytics"

    const-string v12, "privacy"

    const-string v13, "policy"

    const-string v14, "terms"

    const-string v15, "settings"

    const-string v16, "crash"

    const-string v17, "debug"

    const-string v18, "test"

    const-string v19, "deeplink"

    const-string v20, "deep_link"

    const-string v21, "share"

    const-string v22, "invite"

    const-string v23, "billing"

    const-string v24, "purchase"

    const-string v25, "notification"

    const-string v26, "gauth"

    const-string v27, "google"

    filled-new-array/range {v2 .. v27}, [Ljava/lang/String;

    move-result-object v1

    .line 134
    .local v1, "rejected":[Ljava/lang/String;
    const-string v2, "launcheractivity"

    const-string v3, "splashactivity"

    const-string v4, "startactivity"

    const-string v5, "mainactivity"

    const-string v6, "gameactivity"

    const-string v7, "lobbyactivity"

    const-string v8, "eightballpoolactivity"

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v2

    .line 138
    .local v2, "preferred":[Ljava/lang/String;
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 139
    .local v3, "candidates":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 140
    .local v5, "name":Ljava/lang/String;
    if-eqz v5, :cond_1

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_0

    .line 141
    :cond_2
    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    .line 142
    .local v7, "lower":Ljava/lang/String;
    const/4 v8, 0x0

    .line 143
    .local v8, "bad":Z
    array-length v9, v1

    :goto_1
    if-ge v6, v9, :cond_4

    aget-object v10, v1, v6

    .line 144
    .local v10, "word":Ljava/lang/String;
    invoke-virtual {v7, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_3

    const/4 v8, 0x1

    goto :goto_2

    .line 143
    .end local v10    # "word":Ljava/lang/String;
    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 146
    :cond_4
    :goto_2
    if-nez v8, :cond_5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 147
    .end local v5    # "name":Ljava/lang/String;
    .end local v7    # "lower":Ljava/lang/String;
    .end local v8    # "bad":Z
    :cond_5
    goto :goto_0

    .line 148
    :cond_6
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    return-object v4

    .line 149
    :cond_7
    array-length v4, v2

    const/4 v5, 0x0

    :goto_3
    if-ge v5, v4, :cond_a

    aget-object v7, v2, v5

    .line 150
    .local v7, "good":Ljava/lang/String;
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_4
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_9

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 151
    .local v9, "name":Ljava/lang/String;
    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_8

    return-object v9

    .line 152
    .end local v9    # "name":Ljava/lang/String;
    :cond_8
    goto :goto_4

    .line 149
    .end local v7    # "good":Ljava/lang/String;
    :cond_9
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 154
    :cond_a
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_d

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 155
    .restart local v5    # "name":Ljava/lang/String;
    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    .line 156
    .local v7, "lower":Ljava/lang/String;
    const-string v8, "main"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_c

    const-string v8, "launch"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_c

    const-string v8, "splash"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_c

    .line 157
    const-string v8, "game"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_b

    goto :goto_6

    .line 158
    .end local v5    # "name":Ljava/lang/String;
    .end local v7    # "lower":Ljava/lang/String;
    :cond_b
    goto :goto_5

    .line 157
    .restart local v5    # "name":Ljava/lang/String;
    .restart local v7    # "lower":Ljava/lang/String;
    :cond_c
    :goto_6
    return-object v5

    .line 159
    .end local v5    # "name":Ljava/lang/String;
    .end local v7    # "lower":Ljava/lang/String;
    :cond_d
    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    return-object v4

    .line 127
    .end local v1    # "rejected":[Ljava/lang/String;
    .end local v2    # "preferred":[Ljava/lang/String;
    .end local v3    # "candidates":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_e
    :goto_7
    const-string v1, ""

    return-object v1
.end method

.method public static get(Landroid/content/Context;)Lcom/d0j/engine/vm/VMCore;
    .locals 3
    .param p0, "context"    # Landroid/content/Context;

    .line 69
    sget-object v0, Lcom/d0j/engine/vm/VMCore;->instance:Lcom/d0j/engine/vm/VMCore;

    .line 70
    .local v0, "value":Lcom/d0j/engine/vm/VMCore;
    if-nez v0, :cond_1

    .line 71
    const-class v1, Lcom/d0j/engine/vm/VMCore;

    monitor-enter v1

    .line 72
    :try_start_0
    sget-object v2, Lcom/d0j/engine/vm/VMCore;->instance:Lcom/d0j/engine/vm/VMCore;

    move-object v0, v2

    .line 73
    if-nez v0, :cond_0

    .line 74
    new-instance v2, Lcom/d0j/engine/vm/VMCore;

    invoke-direct {v2, p0}, Lcom/d0j/engine/vm/VMCore;-><init>(Landroid/content/Context;)V

    move-object v0, v2

    .line 75
    sput-object v0, Lcom/d0j/engine/vm/VMCore;->instance:Lcom/d0j/engine/vm/VMCore;

    .line 77
    :cond_0
    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception v2

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v2

    .line 79
    :cond_1
    :goto_0
    return-object v0
.end method

.method private loadRegistry()V
    .locals 6

    .line 480
    invoke-direct {p0}, Lcom/d0j/engine/vm/VMCore;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "registry"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 481
    .local v0, "raw":Ljava/lang/String;
    if-nez v0, :cond_0

    return-void

    .line 483
    :cond_0
    :try_start_0
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 484
    .local v1, "array":Lorg/json/JSONArray;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 485
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v3}, Lcom/d0j/engine/vm/VMRegisteredApp;->fromJson(Lorg/json/JSONObject;)Lcom/d0j/engine/vm/VMRegisteredApp;

    move-result-object v3

    .line 486
    .local v3, "entry":Lcom/d0j/engine/vm/VMRegisteredApp;
    iget-object v4, v3, Lcom/d0j/engine/vm/VMRegisteredApp;->packageName:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    iget-object v4, p0, Lcom/d0j/engine/vm/VMCore;->apps:Ljava/util/Map;

    iget-object v5, v3, Lcom/d0j/engine/vm/VMRegisteredApp;->packageName:Ljava/lang/String;

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 484
    .end local v3    # "entry":Lcom/d0j/engine/vm/VMRegisteredApp;
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 490
    .end local v1    # "array":Lorg/json/JSONArray;
    .end local v2    # "i":I
    :cond_2
    goto :goto_1

    .line 488
    :catch_0
    move-exception v1

    .line 489
    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "D0JVM"

    const-string v3, "registry load failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 491
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_1
    return-void
.end method

.method private static makeReadOnly(Ljava/io/File;)V
    .locals 3
    .param p0, "file"    # Ljava/io/File;

    .line 114
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0, v0, v0}, Ljava/io/File;->setWritable(ZZ)Z

    .line 115
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x124

    invoke-static {v1, v2}, Landroid/system/Os;->chmod(Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 118
    goto :goto_0

    .line 116
    :catchall_0
    move-exception v1

    .line 117
    .local v1, "ignored":Ljava/lang/Throwable;
    :try_start_1
    invoke-virtual {p0, v0, v0}, Ljava/io/File;->setWritable(ZZ)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    .line 119
    .end local v1    # "ignored":Ljava/lang/Throwable;
    :goto_0
    return-void
.end method

.method private static mkdir(Ljava/io/File;)V
    .locals 2
    .param p0, "dir"    # Ljava/io/File;

    .line 83
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cannot create "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "D0JVM"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    :cond_0
    return-void
.end method

.method public static peek()Lcom/d0j/engine/vm/VMCore;
    .locals 1

    .line 63
    sget-object v0, Lcom/d0j/engine/vm/VMCore;->instance:Lcom/d0j/engine/vm/VMCore;

    return-object v0
.end method

.method private prefs()Landroid/content/SharedPreferences;
    .locals 3

    .line 462
    iget-object v0, p0, Lcom/d0j/engine/vm/VMCore;->app:Landroid/content/Context;

    const-string v1, "d0j_vm"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private static safe(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "value"    # Ljava/lang/String;

    .line 494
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

.method private saveRegistry()V
    .locals 6

    .line 467
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 468
    .local v0, "array":Lorg/json/JSONArray;
    iget-object v1, p0, Lcom/d0j/engine/vm/VMCore;->apps:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/d0j/engine/vm/VMRegisteredApp;

    .line 469
    .local v2, "entry":Lcom/d0j/engine/vm/VMRegisteredApp;
    invoke-virtual {v2}, Lcom/d0j/engine/vm/VMRegisteredApp;->toJson()Lorg/json/JSONObject;

    move-result-object v3

    .line 470
    .local v3, "value":Lorg/json/JSONObject;
    const-string v4, "processIndex"

    iget v5, v2, Lcom/d0j/engine/vm/VMRegisteredApp;->processIndex:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 471
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 472
    nop

    .end local v2    # "entry":Lcom/d0j/engine/vm/VMRegisteredApp;
    .end local v3    # "value":Lorg/json/JSONObject;
    goto :goto_0

    .line 473
    :cond_0
    invoke-direct {p0}, Lcom/d0j/engine/vm/VMCore;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "registry"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 476
    nop

    .end local v0    # "array":Lorg/json/JSONArray;
    goto :goto_1

    .line 474
    :catch_0
    move-exception v0

    .line 475
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "D0JVM"

    const-string v2, "registry save failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 477
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_1
    return-void
.end method

.method private stageApk(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .param p1, "source"    # Ljava/io/File;
    .param p2, "packageName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/d0j/engine/vm/VMCore$VMException;
        }
    .end annotation

    .line 92
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/d0j/engine/vm/VMCore;->apkDir:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p2}, Lcom/d0j/engine/vm/VMCore;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".apk"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 94
    .local v0, "target":Ljava/io/File;
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 95
    invoke-static {v0}, Lcom/d0j/engine/vm/VMCore;->makeReadOnly(Ljava/io/File;)V

    .line 96
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 98
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/io/File;->setWritable(ZZ)Z

    .line 99
    :cond_1
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 100
    .local v1, "in":Ljava/io/InputStream;
    :try_start_1
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 101
    .local v3, "out":Ljava/io/OutputStream;
    const/16 v4, 0x4000

    :try_start_2
    new-array v4, v4, [B

    .line 103
    .local v4, "buffer":[B
    :goto_0
    invoke-virtual {v1, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    move v6, v5

    .local v6, "read":I
    if-lez v5, :cond_2

    invoke-virtual {v3, v4, v2, v6}, Ljava/io/OutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 104
    .end local v4    # "buffer":[B
    .end local v6    # "read":I
    :cond_2
    :try_start_3
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .end local v3    # "out":Ljava/io/OutputStream;
    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 105
    .end local v1    # "in":Ljava/io/InputStream;
    invoke-static {v0}, Lcom/d0j/engine/vm/VMCore;->makeReadOnly(Ljava/io/File;)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 108
    nop

    .line 109
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 99
    .restart local v1    # "in":Ljava/io/InputStream;
    .restart local v3    # "out":Ljava/io/OutputStream;
    :catchall_0
    move-exception v2

    :try_start_5
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v4

    :try_start_6
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "target":Ljava/io/File;
    .end local v1    # "in":Ljava/io/InputStream;
    .end local p1    # "source":Ljava/io/File;
    .end local p2    # "packageName":Ljava/lang/String;
    :goto_1
    throw v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .end local v3    # "out":Ljava/io/OutputStream;
    .restart local v0    # "target":Ljava/io/File;
    .restart local v1    # "in":Ljava/io/InputStream;
    .restart local p1    # "source":Ljava/io/File;
    .restart local p2    # "packageName":Ljava/lang/String;
    :catchall_2
    move-exception v2

    :try_start_7
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v3

    :try_start_8
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "target":Ljava/io/File;
    .end local p1    # "source":Ljava/io/File;
    .end local p2    # "packageName":Ljava/lang/String;
    :goto_2
    throw v2
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0

    .line 106
    .end local v1    # "in":Ljava/io/InputStream;
    .restart local v0    # "target":Ljava/io/File;
    .restart local p1    # "source":Ljava/io/File;
    .restart local p2    # "packageName":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 107
    .local v1, "e":Ljava/io/IOException;
    new-instance v2, Lcom/d0j/engine/vm/VMCore$VMException;

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "STAGE_FAILED"

    invoke-direct {v2, v4, v3}, Lcom/d0j/engine/vm/VMCore$VMException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v2
.end method


# virtual methods
.method public context()Landroid/content/Context;
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/d0j/engine/vm/VMCore;->app:Landroid/content/Context;

    return-object v0
.end method

.method public discoverInstalled(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 12
    .param p1, "packageName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/d0j/engine/vm/VMCore$VMException;
        }
    .end annotation

    .line 303
    if-eqz p1, :cond_9

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9

    .line 306
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 308
    .local v0, "pkg":Ljava/lang/String;
    :try_start_0
    iget-object v1, p0, Lcom/d0j/engine/vm/VMCore;->app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/16 v2, 0x81

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 310
    .local v1, "info":Landroid/content/pm/PackageInfo;
    if-eqz v1, :cond_8

    iget-object v2, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v2, :cond_8

    .line 313
    iget-object v2, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 314
    .local v2, "application":Landroid/content/pm/ApplicationInfo;
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 315
    .local v3, "activityNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v4, v1, Landroid/content/pm/PackageInfo;->activities:[Landroid/content/pm/ActivityInfo;

    const/4 v5, 0x0

    if-eqz v4, :cond_1

    .line 316
    iget-object v4, v1, Landroid/content/pm/PackageInfo;->activities:[Landroid/content/pm/ActivityInfo;

    array-length v6, v4

    const/4 v7, 0x0

    :goto_0
    if-ge v7, v6, :cond_1

    aget-object v8, v4, v7

    .line 317
    .local v8, "activity":Landroid/content/pm/ActivityInfo;
    iget-object v9, v8, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    if-eqz v9, :cond_0

    iget-object v9, v8, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_0

    .line 318
    iget-object v9, v8, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-interface {v3, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 316
    .end local v8    # "activity":Landroid/content/pm/ActivityInfo;
    :cond_0
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 322
    :cond_1
    iget-object v4, v2, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    .line 323
    .local v4, "splits":[Ljava/lang/String;
    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V
    :try_end_0
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 324
    .local v6, "splitPaths":Lorg/json/JSONArray;
    const-string v7, ""

    if-eqz v4, :cond_3

    .line 325
    :try_start_1
    array-length v8, v4

    const/4 v9, 0x0

    :goto_1
    if-ge v9, v8, :cond_3

    aget-object v10, v4, v9

    .local v10, "split":Ljava/lang/String;
    if-nez v10, :cond_2

    move-object v11, v7

    goto :goto_2

    :cond_2
    move-object v11, v10

    :goto_2
    invoke-virtual {v6, v11}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .end local v10    # "split":Ljava/lang/String;
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 327
    :cond_3
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 328
    .local v8, "value":Lorg/json/JSONObject;
    const-string v9, "ok"

    const/4 v10, 0x1

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 329
    const-string v9, "installed"

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 330
    const-string v9, "source"

    const-string v10, "PLAY_STORE"

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 331
    const-string v9, "modified"

    invoke-virtual {v8, v9, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 332
    const-string v9, "packageName"

    invoke-virtual {v8, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 333
    const-string v9, "label"

    iget-object v10, p0, Lcom/d0j/engine/vm/VMCore;->app:Landroid/content/Context;

    invoke-virtual {v10}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v10

    invoke-virtual {v10, v2}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 334
    const-string v9, "versionName"

    iget-object v10, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-nez v10, :cond_4

    move-object v10, v7

    goto :goto_3

    :cond_4
    iget-object v10, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    :goto_3
    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 335
    const-string v9, "versionCode"

    iget v10, v1, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 336
    const-string v9, "sourceDir"

    iget-object v10, v2, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    if-nez v10, :cond_5

    move-object v10, v7

    goto :goto_4

    :cond_5
    iget-object v10, v2, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    :goto_4
    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 337
    const-string v9, "splitSourceDirs"

    invoke-virtual {v8, v9, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 338
    const-string v9, "splitCount"

    if-nez v4, :cond_6

    goto :goto_5

    :cond_6
    array-length v5, v4

    :goto_5
    invoke-virtual {v8, v9, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 339
    const-string v5, "nativeLibraryDir"

    iget-object v9, v2, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    if-nez v9, :cond_7

    goto :goto_6

    :cond_7
    iget-object v7, v2, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    :goto_6
    invoke-virtual {v8, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 340
    const-string v5, "launchActivity"

    invoke-static {v3}, Lcom/d0j/engine/vm/VMCore;->chooseLaunchActivity(Ljava/util/List;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 341
    const-string v5, "activities"

    new-instance v7, Lorg/json/JSONArray;

    invoke-direct {v7, v3}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v8, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 342
    const-string v5, "activityCount"

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v7

    invoke-virtual {v8, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 343
    const-string v5, "state"

    const-string v7, "DISCOVERED"

    invoke-virtual {v8, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 344
    return-object v8

    .line 311
    .end local v2    # "application":Landroid/content/pm/ApplicationInfo;
    .end local v3    # "activityNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v4    # "splits":[Ljava/lang/String;
    .end local v6    # "splitPaths":Lorg/json/JSONArray;
    .end local v8    # "value":Lorg/json/JSONObject;
    :cond_8
    new-instance v2, Lcom/d0j/engine/vm/VMCore$VMException;

    const-string v3, "NOT_INSTALLED"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Not installed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcom/d0j/engine/vm/VMCore$VMException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .end local v0    # "pkg":Ljava/lang/String;
    .end local p1    # "packageName":Ljava/lang/String;
    throw v2
    :try_end_1
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 347
    .end local v1    # "info":Landroid/content/pm/PackageInfo;
    .restart local v0    # "pkg":Ljava/lang/String;
    .restart local p1    # "packageName":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 348
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Lcom/d0j/engine/vm/VMCore$VMException;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "DISCOVER_FAILED"

    invoke-direct {v2, v4, v3}, Lcom/d0j/engine/vm/VMCore$VMException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v2

    .line 345
    .end local v1    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v1

    .line 346
    .local v1, "e":Lcom/d0j/engine/vm/VMCore$VMException;
    throw v1

    .line 304
    .end local v0    # "pkg":Ljava/lang/String;
    .end local v1    # "e":Lcom/d0j/engine/vm/VMCore$VMException;
    :cond_9
    new-instance v0, Lcom/d0j/engine/vm/VMCore$VMException;

    const-string v1, "NO_PACKAGE"

    const-string v2, "Package name is empty"

    invoke-direct {v0, v1, v2}, Lcom/d0j/engine/vm/VMCore$VMException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v0
.end method

.method public getApp(Ljava/lang/String;)Lcom/d0j/engine/vm/VMRegisteredApp;
    .locals 1
    .param p1, "packageName"    # Ljava/lang/String;

    .line 434
    if-nez p1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/d0j/engine/vm/VMCore;->apps:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/d0j/engine/vm/VMRegisteredApp;

    :goto_0
    return-object v0
.end method

.method public getLoader(Ljava/lang/String;)Ljava/lang/ClassLoader;
    .locals 1
    .param p1, "packageName"    # Ljava/lang/String;

    .line 438
    if-nez p1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/d0j/engine/vm/VMCore;->loaders:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ClassLoader;

    :goto_0
    return-object v0
.end method

.method public install(Ljava/lang/String;)Lcom/d0j/engine/vm/VMRegisteredApp;
    .locals 10
    .param p1, "apkPath"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/d0j/engine/vm/VMCore$VMException;
        }
    .end annotation

    .line 163
    if-eqz p1, :cond_6

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    .line 166
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 167
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 171
    iget-object v1, p0, Lcom/d0j/engine/vm/VMCore;->app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 172
    .local v1, "pm":Landroid/content/pm/PackageManager;
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x81

    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    .line 174
    .local v2, "info":Landroid/content/pm/PackageInfo;
    if-eqz v2, :cond_4

    iget-object v3, v2, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v3, :cond_4

    iget-object v3, v2, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    if-eqz v3, :cond_4

    .line 178
    new-instance v3, Lcom/d0j/engine/vm/VMRegisteredApp;

    invoke-direct {v3}, Lcom/d0j/engine/vm/VMRegisteredApp;-><init>()V

    .line 179
    .local v3, "entry":Lcom/d0j/engine/vm/VMRegisteredApp;
    iget-object v4, v2, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    iput-object v4, v3, Lcom/d0j/engine/vm/VMRegisteredApp;->packageName:Ljava/lang/String;

    .line 180
    iget-object v4, v2, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-direct {p0, v0, v4}, Lcom/d0j/engine/vm/VMCore;->stageApk(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/d0j/engine/vm/VMRegisteredApp;->apkPath:Ljava/lang/String;

    .line 181
    iget-object v4, v2, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-nez v4, :cond_0

    const-string v4, ""

    goto :goto_0

    :cond_0
    iget-object v4, v2, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    :goto_0
    iput-object v4, v3, Lcom/d0j/engine/vm/VMRegisteredApp;->versionName:Ljava/lang/String;

    .line 182
    iget v4, v2, Landroid/content/pm/PackageInfo;->versionCode:I

    int-to-long v4, v4

    iput-wide v4, v3, Lcom/d0j/engine/vm/VMRegisteredApp;->versionCode:J

    .line 183
    iget-object v4, v2, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    rem-int/lit8 v4, v4, 0x4

    iput v4, v3, Lcom/d0j/engine/vm/VMRegisteredApp;->processIndex:I

    .line 185
    :try_start_0
    iget-object v4, v2, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v1, v4}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/d0j/engine/vm/VMRegisteredApp;->label:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 188
    goto :goto_1

    .line 186
    :catch_0
    move-exception v4

    .line 187
    .local v4, "ignored":Ljava/lang/Exception;
    iget-object v5, v2, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    iput-object v5, v3, Lcom/d0j/engine/vm/VMRegisteredApp;->label:Ljava/lang/String;

    .line 189
    .end local v4    # "ignored":Ljava/lang/Exception;
    :goto_1
    iget-object v4, v2, Landroid/content/pm/PackageInfo;->activities:[Landroid/content/pm/ActivityInfo;

    if-eqz v4, :cond_3

    .line 190
    iget-object v4, v2, Landroid/content/pm/PackageInfo;->activities:[Landroid/content/pm/ActivityInfo;

    array-length v5, v4

    const/4 v6, 0x0

    :goto_2
    if-ge v6, v5, :cond_3

    aget-object v7, v4, v6

    .line 191
    .local v7, "activity":Landroid/content/pm/ActivityInfo;
    iget-object v8, v7, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    if-eqz v8, :cond_2

    iget-object v8, v7, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_1

    goto :goto_3

    .line 192
    :cond_1
    iget-object v8, v3, Lcom/d0j/engine/vm/VMRegisteredApp;->activities:Ljava/util/List;

    iget-object v9, v7, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 190
    .end local v7    # "activity":Landroid/content/pm/ActivityInfo;
    :cond_2
    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 195
    :cond_3
    iget-object v4, v3, Lcom/d0j/engine/vm/VMRegisteredApp;->activities:Ljava/util/List;

    invoke-static {v4}, Lcom/d0j/engine/vm/VMCore;->chooseLaunchActivity(Ljava/util/List;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/d0j/engine/vm/VMRegisteredApp;->launchActivity:Ljava/lang/String;

    .line 197
    iget-object v4, p0, Lcom/d0j/engine/vm/VMCore;->apps:Ljava/util/Map;

    iget-object v5, v3, Lcom/d0j/engine/vm/VMRegisteredApp;->packageName:Ljava/lang/String;

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 198
    invoke-direct {p0}, Lcom/d0j/engine/vm/VMCore;->saveRegistry()V

    .line 199
    return-object v3

    .line 175
    .end local v3    # "entry":Lcom/d0j/engine/vm/VMRegisteredApp;
    :cond_4
    new-instance v3, Lcom/d0j/engine/vm/VMCore$VMException;

    const-string v4, "INVALID_APK"

    const-string v5, "Package archive could not be parsed"

    invoke-direct {v3, v4, v5}, Lcom/d0j/engine/vm/VMCore$VMException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v3

    .line 168
    .end local v1    # "pm":Landroid/content/pm/PackageManager;
    .end local v2    # "info":Landroid/content/pm/PackageInfo;
    :cond_5
    new-instance v1, Lcom/d0j/engine/vm/VMCore$VMException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Cannot read APK: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "APK_NOT_READABLE"

    invoke-direct {v1, v3, v2}, Lcom/d0j/engine/vm/VMCore$VMException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v1

    .line 164
    .end local v0    # "file":Ljava/io/File;
    :cond_6
    new-instance v0, Lcom/d0j/engine/vm/VMCore$VMException;

    const-string v1, "NO_APK_PATH"

    const-string v2, "APK path is empty"

    invoke-direct {v0, v1, v2}, Lcom/d0j/engine/vm/VMCore$VMException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v0
.end method

.method public launch(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 17
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "activityName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/d0j/engine/vm/VMCore$VMException;
        }
    .end annotation

    .line 232
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "state"

    const-string v3, "reason"

    iget-object v4, v1, Lcom/d0j/engine/vm/VMCore;->app:Landroid/content/Context;

    invoke-static {v4}, Lcom/d0j/engine/vm/VMHosting;->isDisabled(Landroid/content/Context;)Z

    move-result v4

    const-string v5, "HOSTING_DISABLED"

    if-nez v4, :cond_c

    .line 235
    iget-object v4, v1, Lcom/d0j/engine/vm/VMCore;->apps:Ljava/util/Map;

    invoke-interface {v4, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/d0j/engine/vm/VMRegisteredApp;

    .line 236
    .local v4, "entry":Lcom/d0j/engine/vm/VMRegisteredApp;
    if-eqz v4, :cond_b

    .line 238
    if-eqz p2, :cond_1

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_0

    goto :goto_0

    .line 239
    :cond_0
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    :cond_1
    :goto_0
    iget-object v6, v4, Lcom/d0j/engine/vm/VMRegisteredApp;->launchActivity:Ljava/lang/String;

    .line 240
    .local v6, "target":Ljava/lang/String;
    :goto_1
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_a

    .line 244
    new-instance v7, Ljava/io/File;

    iget-object v8, v4, Lcom/d0j/engine/vm/VMRegisteredApp;->apkPath:Ljava/lang/String;

    invoke-direct {v7, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 245
    .local v7, "installedApk":Ljava/io/File;
    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-virtual {v7}, Ljava/io/File;->canWrite()Z

    move-result v8

    if-eqz v8, :cond_3

    .line 246
    :cond_2
    invoke-direct {v1, v7, v2}, Lcom/d0j/engine/vm/VMCore;->stageApk(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v4, Lcom/d0j/engine/vm/VMRegisteredApp;->apkPath:Ljava/lang/String;

    .line 247
    invoke-direct/range {p0 .. p0}, Lcom/d0j/engine/vm/VMCore;->saveRegistry()V

    .line 250
    :cond_3
    new-instance v8, Ljava/io/File;

    iget-object v9, v1, Lcom/d0j/engine/vm/VMCore;->dexDir:Ljava/io/File;

    invoke-static/range {p1 .. p1}, Lcom/d0j/engine/vm/VMCore;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v8, v9, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 251
    .local v8, "outDex":Ljava/io/File;
    new-instance v9, Ljava/io/File;

    iget-object v10, v1, Lcom/d0j/engine/vm/VMCore;->libsDir:Ljava/io/File;

    invoke-static/range {p1 .. p1}, Lcom/d0j/engine/vm/VMCore;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v9, v10, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 252
    .local v9, "outLibs":Ljava/io/File;
    invoke-static {v8}, Lcom/d0j/engine/vm/VMCore;->mkdir(Ljava/io/File;)V

    .line 253
    invoke-static {v9}, Lcom/d0j/engine/vm/VMCore;->mkdir(Ljava/io/File;)V

    .line 257
    :try_start_0
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 258
    .local v10, "sources":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v11, v4, Lcom/d0j/engine/vm/VMRegisteredApp;->apkPath:Ljava/lang/String;

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 259
    iget-object v11, v4, Lcom/d0j/engine/vm/VMRegisteredApp;->splitApkPaths:Ljava/util/List;

    invoke-interface {v10, v11}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 260
    const/4 v11, 0x0

    new-array v12, v11, [Ljava/lang/String;

    invoke-interface {v10, v12}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [Ljava/lang/String;

    invoke-static {v12, v9}, Lcom/d0j/engine/vm/VMNativeLibs;->extract([Ljava/lang/String;Ljava/io/File;)I

    move-result v12
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    move v10, v12

    .line 263
    .local v10, "libs":I
    nop

    .line 265
    new-instance v12, Lcom/d0j/engine/vm/VMGuestClassLoader;

    .line 266
    invoke-virtual {v4}, Lcom/d0j/engine/vm/VMRegisteredApp;->apkClassPath()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v8}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v15

    iget-object v11, v1, Lcom/d0j/engine/vm/VMCore;->app:Landroid/content/Context;

    invoke-virtual {v11}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v11

    invoke-direct {v12, v13, v14, v15, v11}, Lcom/d0j/engine/vm/VMGuestClassLoader;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)V

    move-object v11, v12

    .line 267
    .local v11, "loader":Ljava/lang/ClassLoader;
    iget-object v12, v1, Lcom/d0j/engine/vm/VMCore;->loaders:Ljava/util/Map;

    invoke-interface {v12, v2, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 268
    iget-object v12, v1, Lcom/d0j/engine/vm/VMCore;->app:Landroid/content/Context;

    const-string v13, "CLASSLOADER_GUEST_FIRST"

    invoke-static {v12, v13}, Lcom/d0j/engine/vm/VMHosting;->markStage(Landroid/content/Context;Ljava/lang/String;)V

    .line 270
    invoke-static {}, Lcom/d0j/engine/vm/VMRuntime;->get()Lcom/d0j/engine/vm/VMInstrumentation;

    move-result-object v12

    .line 271
    .local v12, "instrumentation":Lcom/d0j/engine/vm/VMInstrumentation;
    new-instance v13, Lorg/json/JSONObject;

    invoke-direct {v13}, Lorg/json/JSONObject;-><init>()V

    .line 273
    .local v13, "result":Lorg/json/JSONObject;
    :try_start_1
    const-string v14, "packageName"

    invoke-virtual {v13, v14, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 274
    const-string v14, "activity"

    invoke-virtual {v13, v14, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 275
    const-string v14, "process"

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-object/from16 v16, v7

    .end local v7    # "installedApk":Ljava/io/File;
    .local v16, "installedApk":Ljava/io/File;
    :try_start_2
    const-string v7, ":p"

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget v15, v4, Lcom/d0j/engine/vm/VMRegisteredApp;->processIndex:I

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v13, v14, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 276
    const-string v7, "nativeLibraries"

    invoke-virtual {v13, v7, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 277
    const-string v7, "classLoaderReady"

    const/4 v14, 0x1

    invoke-virtual {v13, v7, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 278
    const-string v7, "instrumentationReady"

    invoke-interface {v12}, Lcom/d0j/engine/vm/VMInstrumentation;->isReady()Z

    move-result v14

    invoke-virtual {v13, v7, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 279
    invoke-interface {v12}, Lcom/d0j/engine/vm/VMInstrumentation;->isReady()Z

    move-result v7

    if-eqz v7, :cond_4

    const-string v7, ""

    goto :goto_2

    :cond_4
    invoke-interface {v12}, Lcom/d0j/engine/vm/VMInstrumentation;->missingReason()Ljava/lang/String;

    move-result-object v7

    :goto_2
    invoke-virtual {v13, v3, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 280
    invoke-interface {v12}, Lcom/d0j/engine/vm/VMInstrumentation;->isReady()Z

    move-result v7

    if-eqz v7, :cond_5

    const-string v7, "LAUNCH_ATTEMPTED"

    goto :goto_3

    :cond_5
    const-string v7, "CLASSLOADER_ONLY"

    :goto_3
    invoke-virtual {v13, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 281
    invoke-interface {v12}, Lcom/d0j/engine/vm/VMInstrumentation;->isReady()Z

    move-result v7
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    const-string v14, "started"

    if-eqz v7, :cond_9

    .line 282
    :try_start_3
    iget-object v7, v1, Lcom/d0j/engine/vm/VMCore;->app:Landroid/content/Context;

    iget v15, v4, Lcom/d0j/engine/vm/VMRegisteredApp;->processIndex:I

    invoke-interface {v12, v7, v4, v6, v15}, Lcom/d0j/engine/vm/VMInstrumentation;->startActivity(Landroid/content/Context;Lcom/d0j/engine/vm/VMRegisteredApp;Ljava/lang/String;I)Z

    move-result v7

    .line 283
    .local v7, "started":Z
    iget-object v15, v1, Lcom/d0j/engine/vm/VMCore;->app:Landroid/content/Context;

    invoke-static {v15}, Lcom/d0j/engine/vm/VMHosting;->isDisabled(Landroid/content/Context;)Z

    move-result v15

    if-eqz v15, :cond_6

    .line 284
    const/4 v7, 0x0

    .line 285
    iget-object v15, v1, Lcom/d0j/engine/vm/VMCore;->app:Landroid/content/Context;

    invoke-static {v15}, Lcom/d0j/engine/vm/VMHosting;->reason(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v13, v3, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 287
    :cond_6
    invoke-virtual {v13, v14, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 288
    if-nez v7, :cond_8

    iget-object v3, v1, Lcom/d0j/engine/vm/VMCore;->app:Landroid/content/Context;

    invoke-static {v3}, Lcom/d0j/engine/vm/VMHosting;->isDisabled(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_7

    goto :goto_4

    :cond_7
    const-string v5, "START_FAILED"

    :goto_4
    invoke-virtual {v13, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 289
    .end local v7    # "started":Z
    :cond_8
    goto :goto_5

    .line 290
    :cond_9
    const/4 v0, 0x0

    invoke-virtual {v13, v14, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 294
    :goto_5
    nop

    .line 295
    return-object v13

    .line 292
    :catch_0
    move-exception v0

    goto :goto_6

    .end local v16    # "installedApk":Ljava/io/File;
    .local v7, "installedApk":Ljava/io/File;
    :catch_1
    move-exception v0

    move-object/from16 v16, v7

    .line 293
    .end local v7    # "installedApk":Ljava/io/File;
    .local v0, "e":Ljava/lang/Exception;
    .restart local v16    # "installedApk":Ljava/io/File;
    :goto_6
    new-instance v3, Lcom/d0j/engine/vm/VMCore$VMException;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    const-string v7, "RESULT_FAILED"

    invoke-direct {v3, v7, v5}, Lcom/d0j/engine/vm/VMCore$VMException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v3

    .line 261
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v10    # "libs":I
    .end local v11    # "loader":Ljava/lang/ClassLoader;
    .end local v12    # "instrumentation":Lcom/d0j/engine/vm/VMInstrumentation;
    .end local v13    # "result":Lorg/json/JSONObject;
    .end local v16    # "installedApk":Ljava/io/File;
    .restart local v7    # "installedApk":Ljava/io/File;
    :catch_2
    move-exception v0

    move-object/from16 v16, v7

    .line 262
    .end local v7    # "installedApk":Ljava/io/File;
    .restart local v0    # "e":Ljava/lang/Exception;
    .restart local v16    # "installedApk":Ljava/io/File;
    new-instance v3, Lcom/d0j/engine/vm/VMCore$VMException;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    const-string v7, "LIB_EXTRACT_FAILED"

    invoke-direct {v3, v7, v5}, Lcom/d0j/engine/vm/VMCore$VMException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v3

    .line 240
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v8    # "outDex":Ljava/io/File;
    .end local v9    # "outLibs":Ljava/io/File;
    .end local v16    # "installedApk":Ljava/io/File;
    :cond_a
    new-instance v0, Lcom/d0j/engine/vm/VMCore$VMException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "No launch activity recorded for "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v5, "NO_ACTIVITY"

    invoke-direct {v0, v5, v3}, Lcom/d0j/engine/vm/VMCore$VMException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v0

    .line 236
    .end local v6    # "target":Ljava/lang/String;
    :cond_b
    new-instance v0, Lcom/d0j/engine/vm/VMCore$VMException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Not installed in VM: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v5, "NOT_INSTALLED"

    invoke-direct {v0, v5, v3}, Lcom/d0j/engine/vm/VMCore$VMException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v0

    .line 233
    .end local v4    # "entry":Lcom/d0j/engine/vm/VMRegisteredApp;
    :cond_c
    new-instance v0, Lcom/d0j/engine/vm/VMCore$VMException;

    iget-object v3, v1, Lcom/d0j/engine/vm/VMCore;->app:Landroid/content/Context;

    invoke-static {v3}, Lcom/d0j/engine/vm/VMHosting;->reason(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v5, v3}, Lcom/d0j/engine/vm/VMCore$VMException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v0
.end method

.method public list()Lorg/json/JSONArray;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/d0j/engine/vm/VMCore$VMException;
        }
    .end annotation

    .line 422
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 423
    .local v0, "result":Lorg/json/JSONArray;
    iget-object v1, p0, Lcom/d0j/engine/vm/VMCore;->apps:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/d0j/engine/vm/VMRegisteredApp;

    .line 425
    .local v2, "entry":Lcom/d0j/engine/vm/VMRegisteredApp;
    :try_start_0
    invoke-virtual {v2}, Lcom/d0j/engine/vm/VMRegisteredApp;->toJson()Lorg/json/JSONObject;

    move-result-object v3

    .line 426
    .local v3, "value":Lorg/json/JSONObject;
    const-string v4, "loaded"

    iget-object v5, p0, Lcom/d0j/engine/vm/VMCore;->loaders:Ljava/util/Map;

    iget-object v6, v2, Lcom/d0j/engine/vm/VMRegisteredApp;->packageName:Ljava/lang/String;

    invoke-interface {v5, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 427
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 428
    nop

    .end local v3    # "value":Lorg/json/JSONObject;
    goto :goto_1

    :catch_0
    move-exception v3

    .line 429
    .end local v2    # "entry":Lcom/d0j/engine/vm/VMRegisteredApp;
    :goto_1
    goto :goto_0

    .line 430
    :cond_0
    return-object v0
.end method

.method public noteBroadcast(Ljava/lang/String;)V
    .locals 2
    .param p1, "action"    # Ljava/lang/String;

    .line 456
    if-nez p1, :cond_0

    return-void

    .line 457
    :cond_0
    iget-object v0, p0, Lcom/d0j/engine/vm/VMCore;->recentBroadcasts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x20

    if-lt v0, v1, :cond_1

    iget-object v0, p0, Lcom/d0j/engine/vm/VMCore;->recentBroadcasts:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 458
    :cond_1
    iget-object v0, p0, Lcom/d0j/engine/vm/VMCore;->recentBroadcasts:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 459
    return-void
.end method

.method public onChildProcessLost(I)V
    .locals 3
    .param p1, "index"    # I

    .line 452
    iget-object v0, p0, Lcom/d0j/engine/vm/VMCore;->liveProcesses:Ljava/util/Set;

    if-gez p1, :cond_0

    const-string v1, ":vmdaemon"

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ":p"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 453
    return-void
.end method

.method public onChildProcessReady(I)V
    .locals 3
    .param p1, "index"    # I

    .line 448
    iget-object v0, p0, Lcom/d0j/engine/vm/VMCore;->liveProcesses:Ljava/util/Set;

    if-gez p1, :cond_0

    const-string v1, ":vmdaemon"

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ":p"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 449
    return-void
.end method

.method public prepare(Ljava/lang/String;)Z
    .locals 9
    .param p1, "packageName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/d0j/engine/vm/VMCore$VMException;
        }
    .end annotation

    .line 204
    iget-object v0, p0, Lcom/d0j/engine/vm/VMCore;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/d0j/engine/vm/VMHosting;->isDisabled(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 205
    :cond_0
    iget-object v0, p0, Lcom/d0j/engine/vm/VMCore;->apps:Ljava/util/Map;

    if-nez p1, :cond_1

    const-string v2, ""

    goto :goto_0

    :cond_1
    move-object v2, p1

    :goto_0
    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/d0j/engine/vm/VMRegisteredApp;

    .line 206
    .local v0, "entry":Lcom/d0j/engine/vm/VMRegisteredApp;
    if-nez v0, :cond_2

    return v1

    .line 207
    :cond_2
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/d0j/engine/vm/VMCore;->dexDir:Ljava/io/File;

    invoke-static {p1}, Lcom/d0j/engine/vm/VMCore;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 208
    .local v2, "outDex":Ljava/io/File;
    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lcom/d0j/engine/vm/VMCore;->libsDir:Ljava/io/File;

    invoke-static {p1}, Lcom/d0j/engine/vm/VMCore;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 209
    .local v3, "outLibs":Ljava/io/File;
    invoke-static {v2}, Lcom/d0j/engine/vm/VMCore;->mkdir(Ljava/io/File;)V

    .line 210
    invoke-static {v3}, Lcom/d0j/engine/vm/VMCore;->mkdir(Ljava/io/File;)V

    .line 213
    :try_start_0
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 214
    .local v4, "sources":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v5, v0, Lcom/d0j/engine/vm/VMRegisteredApp;->apkPath:Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 215
    iget-object v5, v0, Lcom/d0j/engine/vm/VMRegisteredApp;->splitApkPaths:Ljava/util/List;

    invoke-interface {v4, v5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 216
    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v4, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 217
    .local v1, "apkPaths":[Ljava/lang/String;
    invoke-static {v1, v3}, Lcom/d0j/engine/vm/VMNativeLibs;->extract([Ljava/lang/String;Ljava/io/File;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 220
    nop

    .line 221
    .end local v4    # "sources":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v4, Lcom/d0j/engine/vm/VMGuestClassLoader;

    .line 222
    invoke-virtual {v0}, Lcom/d0j/engine/vm/VMRegisteredApp;->apkClassPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lcom/d0j/engine/vm/VMCore;->app:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v8

    invoke-direct {v4, v5, v6, v7, v8}, Lcom/d0j/engine/vm/VMGuestClassLoader;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)V

    .line 223
    .local v4, "loader":Ljava/lang/ClassLoader;
    iget-object v5, p0, Lcom/d0j/engine/vm/VMCore;->loaders:Ljava/util/Map;

    invoke-interface {v5, p1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 224
    iget-object v5, p0, Lcom/d0j/engine/vm/VMCore;->app:Landroid/content/Context;

    const-string v6, "CLASSLOADER_GUEST_FIRST"

    invoke-static {v5, v6}, Lcom/d0j/engine/vm/VMHosting;->markStage(Landroid/content/Context;Ljava/lang/String;)V

    .line 227
    iget-object v5, p0, Lcom/d0j/engine/vm/VMCore;->app:Landroid/content/Context;

    invoke-static {v5, p1, v1, v4}, Lcom/d0j/engine/vm/VMGameHost;->prepare(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/ClassLoader;)Lcom/d0j/engine/vm/VMGameHost$Prepared;

    .line 228
    const/4 v5, 0x1

    return v5

    .line 218
    .end local v1    # "apkPaths":[Ljava/lang/String;
    .end local v4    # "loader":Ljava/lang/ClassLoader;
    :catch_0
    move-exception v1

    .line 219
    .local v1, "e":Ljava/lang/Exception;
    new-instance v4, Lcom/d0j/engine/vm/VMCore$VMException;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "LIB_EXTRACT_FAILED"

    invoke-direct {v4, v6, v5}, Lcom/d0j/engine/vm/VMCore$VMException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v4
.end method

.method public registerInstalled(Ljava/lang/String;)Lcom/d0j/engine/vm/VMRegisteredApp;
    .locals 10
    .param p1, "packageName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/d0j/engine/vm/VMCore$VMException;
        }
    .end annotation

    .line 357
    if-eqz p1, :cond_8

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8

    .line 360
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 362
    .local v0, "pkg":Ljava/lang/String;
    :try_start_0
    iget-object v1, p0, Lcom/d0j/engine/vm/VMCore;->app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/16 v2, 0x81

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 364
    .local v1, "info":Landroid/content/pm/PackageInfo;
    if-eqz v1, :cond_7

    iget-object v2, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v2, :cond_7

    .line 367
    iget-object v2, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 368
    .local v2, "application":Landroid/content/pm/ApplicationInfo;
    new-instance v3, Lcom/d0j/engine/vm/VMRegisteredApp;

    invoke-direct {v3}, Lcom/d0j/engine/vm/VMRegisteredApp;-><init>()V

    .line 369
    .local v3, "entry":Lcom/d0j/engine/vm/VMRegisteredApp;
    iput-object v0, v3, Lcom/d0j/engine/vm/VMRegisteredApp;->packageName:Ljava/lang/String;

    .line 370
    iget-object v4, v2, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;
    :try_end_0
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const-string v5, ""

    if-nez v4, :cond_0

    move-object v4, v5

    goto :goto_0

    :cond_0
    :try_start_1
    iget-object v4, v2, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    :goto_0
    iput-object v4, v3, Lcom/d0j/engine/vm/VMRegisteredApp;->apkPath:Ljava/lang/String;

    .line 371
    iget-object v4, v2, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    if-nez v4, :cond_1

    move-object v4, v5

    goto :goto_1

    :cond_1
    iget-object v4, v2, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    :goto_1
    iput-object v4, v3, Lcom/d0j/engine/vm/VMRegisteredApp;->nativeLibraryDir:Ljava/lang/String;

    .line 372
    iget-object v4, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-nez v4, :cond_2

    goto :goto_2

    :cond_2
    iget-object v5, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    :goto_2
    iput-object v5, v3, Lcom/d0j/engine/vm/VMRegisteredApp;->versionName:Ljava/lang/String;

    .line 373
    iget v4, v1, Landroid/content/pm/PackageInfo;->versionCode:I

    int-to-long v4, v4

    iput-wide v4, v3, Lcom/d0j/engine/vm/VMRegisteredApp;->versionCode:J

    .line 374
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    rem-int/lit8 v4, v4, 0x4

    iput v4, v3, Lcom/d0j/engine/vm/VMRegisteredApp;->processIndex:I

    .line 375
    iget-object v4, v2, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    const/4 v5, 0x0

    if-eqz v4, :cond_4

    .line 376
    iget-object v4, v2, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    array-length v6, v4

    const/4 v7, 0x0

    :goto_3
    if-ge v7, v6, :cond_4

    aget-object v8, v4, v7

    .line 377
    .local v8, "split":Ljava/lang/String;
    if-eqz v8, :cond_3

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_3

    iget-object v9, v3, Lcom/d0j/engine/vm/VMRegisteredApp;->splitApkPaths:Ljava/util/List;

    invoke-interface {v9, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 376
    .end local v8    # "split":Ljava/lang/String;
    :cond_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 380
    :cond_4
    iget-object v4, v1, Landroid/content/pm/PackageInfo;->activities:[Landroid/content/pm/ActivityInfo;

    if-eqz v4, :cond_6

    .line 381
    iget-object v4, v1, Landroid/content/pm/PackageInfo;->activities:[Landroid/content/pm/ActivityInfo;

    array-length v6, v4

    :goto_4
    if-ge v5, v6, :cond_6

    aget-object v7, v4, v5

    .line 382
    .local v7, "activity":Landroid/content/pm/ActivityInfo;
    iget-object v8, v7, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    if-eqz v8, :cond_5

    iget-object v8, v7, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_5

    .line 383
    iget-object v8, v3, Lcom/d0j/engine/vm/VMRegisteredApp;->activities:Ljava/util/List;

    iget-object v9, v7, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 381
    .end local v7    # "activity":Landroid/content/pm/ActivityInfo;
    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 387
    :cond_6
    iget-object v4, v3, Lcom/d0j/engine/vm/VMRegisteredApp;->activities:Ljava/util/List;

    invoke-static {v4}, Lcom/d0j/engine/vm/VMCore;->chooseLaunchActivity(Ljava/util/List;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/d0j/engine/vm/VMRegisteredApp;->launchActivity:Ljava/lang/String;
    :try_end_1
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 389
    :try_start_2
    iget-object v4, p0, Lcom/d0j/engine/vm/VMCore;->app:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/d0j/engine/vm/VMRegisteredApp;->label:Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_2 .. :try_end_2} :catch_2

    .line 392
    goto :goto_5

    .line 390
    :catch_0
    move-exception v4

    .line 391
    .local v4, "ignored":Ljava/lang/Exception;
    :try_start_3
    iput-object v0, v3, Lcom/d0j/engine/vm/VMRegisteredApp;->label:Ljava/lang/String;

    .line 393
    .end local v4    # "ignored":Ljava/lang/Exception;
    :goto_5
    iget-object v4, p0, Lcom/d0j/engine/vm/VMCore;->apps:Ljava/util/Map;

    invoke-interface {v4, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 394
    invoke-direct {p0}, Lcom/d0j/engine/vm/VMCore;->saveRegistry()V

    .line 395
    return-object v3

    .line 365
    .end local v2    # "application":Landroid/content/pm/ApplicationInfo;
    .end local v3    # "entry":Lcom/d0j/engine/vm/VMRegisteredApp;
    :cond_7
    new-instance v2, Lcom/d0j/engine/vm/VMCore$VMException;

    const-string v3, "NOT_INSTALLED"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Not installed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcom/d0j/engine/vm/VMCore$VMException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .end local v0    # "pkg":Ljava/lang/String;
    .end local p1    # "packageName":Ljava/lang/String;
    throw v2
    :try_end_3
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 398
    .end local v1    # "info":Landroid/content/pm/PackageInfo;
    .restart local v0    # "pkg":Ljava/lang/String;
    .restart local p1    # "packageName":Ljava/lang/String;
    :catch_1
    move-exception v1

    .line 399
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Lcom/d0j/engine/vm/VMCore$VMException;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "REGISTER_FAILED"

    invoke-direct {v2, v4, v3}, Lcom/d0j/engine/vm/VMCore$VMException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v2

    .line 396
    .end local v1    # "e":Ljava/lang/Exception;
    :catch_2
    move-exception v1

    .line 397
    .local v1, "e":Lcom/d0j/engine/vm/VMCore$VMException;
    throw v1

    .line 358
    .end local v0    # "pkg":Ljava/lang/String;
    .end local v1    # "e":Lcom/d0j/engine/vm/VMCore$VMException;
    :cond_8
    new-instance v0, Lcom/d0j/engine/vm/VMCore$VMException;

    const-string v1, "NO_PACKAGE"

    const-string v2, "Package name is empty"

    invoke-direct {v0, v1, v2}, Lcom/d0j/engine/vm/VMCore$VMException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v0
.end method

.method public status()Lorg/json/JSONObject;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/d0j/engine/vm/VMCore$VMException;
        }
    .end annotation

    .line 404
    invoke-static {}, Lcom/d0j/engine/vm/VMRuntime;->get()Lcom/d0j/engine/vm/VMInstrumentation;

    move-result-object v0

    .line 405
    .local v0, "instrumentation":Lcom/d0j/engine/vm/VMInstrumentation;
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 407
    .local v1, "result":Lorg/json/JSONObject;
    :try_start_0
    const-string v2, "engine"

    const-string v3, "skeleton"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 408
    const-string v2, "ready"

    invoke-interface {v0}, Lcom/d0j/engine/vm/VMInstrumentation;->isReady()Z

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 409
    const-string v2, "instrumentationReady"

    invoke-interface {v0}, Lcom/d0j/engine/vm/VMInstrumentation;->isReady()Z

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 410
    const-string v2, "reason"

    invoke-interface {v0}, Lcom/d0j/engine/vm/VMInstrumentation;->isReady()Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, ""

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Lcom/d0j/engine/vm/VMInstrumentation;->missingReason()Ljava/lang/String;

    move-result-object v3

    :goto_0
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 411
    const-string v2, "apps"

    iget-object v3, p0, Lcom/d0j/engine/vm/VMCore;->apps:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 412
    const-string v2, "classLoaders"

    iget-object v3, p0, Lcom/d0j/engine/vm/VMCore;->loaders:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 413
    const-string v2, "processes"

    new-instance v3, Lorg/json/JSONArray;

    new-instance v4, Ljava/util/ArrayList;

    iget-object v5, p0, Lcom/d0j/engine/vm/VMCore;->liveProcesses:Ljava/util/Set;

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {v3, v4}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 414
    const-string v2, "root"

    iget-object v3, p0, Lcom/d0j/engine/vm/VMCore;->root:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 417
    nop

    .line 418
    return-object v1

    .line 415
    :catch_0
    move-exception v2

    .line 416
    .local v2, "e":Ljava/lang/Exception;
    new-instance v3, Lcom/d0j/engine/vm/VMCore$VMException;

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "RESULT_FAILED"

    invoke-direct {v3, v5, v4}, Lcom/d0j/engine/vm/VMCore$VMException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v3
.end method

.method public stop(Ljava/lang/String;)Z
    .locals 1
    .param p1, "packageName"    # Ljava/lang/String;

    .line 442
    invoke-static {}, Lcom/d0j/engine/vm/VMRuntime;->get()Lcom/d0j/engine/vm/VMInstrumentation;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/d0j/engine/vm/VMInstrumentation;->stop(Ljava/lang/String;)V

    .line 443
    iget-object v0, p0, Lcom/d0j/engine/vm/VMCore;->loaders:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 444
    const/4 v0, 0x1

    return v0
.end method
