.class public final Lcom/d0j/engine/vm/VMGuestClassLoader;
.super Ldalvik/system/DexClassLoader;
.source "VMGuestClassLoader.java"


# static fields
.field private static final PARENT_FIRST:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .line 18
    const-string v0, "java."

    const-string v1, "javax."

    const-string v2, "android."

    const-string v3, "dalvik."

    const-string v4, "libcore."

    const-string v5, "org.json."

    const-string v6, "org.xml."

    const-string v7, "org.apache."

    const-string v8, "com.d0j."

    const-string v9, "com.getcapacitor."

    const-string v10, "com.capacitorjs."

    filled-new-array/range {v0 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d0j/engine/vm/VMGuestClassLoader;->PARENT_FIRST:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)V
    .locals 0
    .param p1, "dexPath"    # Ljava/lang/String;
    .param p2, "optimizedDirectory"    # Ljava/lang/String;
    .param p3, "librarySearchPath"    # Ljava/lang/String;
    .param p4, "parent"    # Ljava/lang/ClassLoader;

    .line 26
    invoke-direct {p0, p1, p2, p3, p4}, Ldalvik/system/DexClassLoader;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)V

    .line 27
    return-void
.end method

.method private static isParentFirst(Ljava/lang/String;)Z
    .locals 6
    .param p0, "name"    # Ljava/lang/String;

    .line 50
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 51
    :cond_0
    sget-object v1, Lcom/d0j/engine/vm/VMGuestClassLoader;->PARENT_FIRST:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 52
    .local v4, "prefix":Ljava/lang/String;
    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/4 v0, 0x1

    return v0

    .line 51
    .end local v4    # "prefix":Ljava/lang/String;
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 54
    :cond_2
    return v0
.end method


# virtual methods
.method protected loadClass(Ljava/lang/String;Z)Ljava/lang/Class;
    .locals 3
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "resolve"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 31
    monitor-enter p0

    .line 32
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/d0j/engine/vm/VMGuestClassLoader;->findLoadedClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 33
    .local v0, "found":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    if-nez v0, :cond_1

    .line 34
    invoke-static {p1}, Lcom/d0j/engine/vm/VMGuestClassLoader;->isParentFirst(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 35
    invoke-super {p0, p1, v2}, Ldalvik/system/DexClassLoader;->loadClass(Ljava/lang/String;Z)Ljava/lang/Class;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, v1

    goto :goto_0

    .line 38
    :cond_0
    :try_start_1
    invoke-virtual {p0, p1}, Lcom/d0j/engine/vm/VMGuestClassLoader;->findClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v0, v1

    .line 41
    goto :goto_0

    .line 39
    :catch_0
    move-exception v1

    .line 40
    .local v1, "e":Ljava/lang/ClassNotFoundException;
    :try_start_2
    invoke-super {p0, p1, v2}, Ldalvik/system/DexClassLoader;->loadClass(Ljava/lang/String;Z)Ljava/lang/Class;

    move-result-object v2

    move-object v0, v2

    .line 44
    .end local v1    # "e":Ljava/lang/ClassNotFoundException;
    :cond_1
    :goto_0
    if-eqz p2, :cond_2

    invoke-virtual {p0, v0}, Lcom/d0j/engine/vm/VMGuestClassLoader;->resolveClass(Ljava/lang/Class;)V

    .line 45
    :cond_2
    monitor-exit p0

    return-object v0

    .line 46
    .end local v0    # "found":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method
