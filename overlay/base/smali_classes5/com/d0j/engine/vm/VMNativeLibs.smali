.class public final Lcom/d0j/engine/vm/VMNativeLibs;
.super Ljava/lang/Object;
.source "VMNativeLibs.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static copy(Ljava/io/InputStream;Ljava/io/File;)V
    .locals 5
    .param p0, "in"    # Ljava/io/InputStream;
    .param p1, "out"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 81
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 83
    .local v0, "stream":Ljava/io/FileOutputStream;
    const/16 v1, 0x4000

    :try_start_0
    new-array v1, v1, [B

    .line 85
    .local v1, "buffer":[B
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    move v3, v2

    .local v3, "count":I
    const/4 v4, -0x1

    if-eq v2, v4, :cond_0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 87
    .end local v1    # "buffer":[B
    .end local v3    # "count":I
    :cond_0
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 88
    nop

    .line 89
    return-void

    .line 87
    :catchall_0
    move-exception v1

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 88
    throw v1
.end method

.method public static extract(Ljava/lang/String;Ljava/io/File;)I
    .locals 17
    .param p0, "apkPath"    # Ljava/lang/String;
    .param p1, "destDir"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 31
    move-object/from16 v1, p1

    .line 32
    .local v1, "target":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Cannot create "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 35
    :cond_1
    :goto_0
    sget-object v2, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    .line 38
    .local v2, "abis":[Ljava/lang/String;
    new-instance v0, Ljava/util/zip/ZipFile;

    move-object/from16 v3, p0

    invoke-direct {v0, v3}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V

    move-object v4, v0

    .line 40
    .local v4, "zip":Ljava/util/zip/ZipFile;
    :try_start_0
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    move-object v5, v0

    .line 41
    .local v5, "byAbi":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/util/zip/ZipEntry;>;>;"
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v0

    move-object v6, v0

    .line 42
    .local v6, "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    :cond_2
    :goto_1
    invoke-interface {v6}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    const/4 v7, 0x2

    const-string v8, "/"

    const/4 v9, 0x1

    if-eqz v0, :cond_6

    .line 43
    :try_start_1
    invoke-interface {v6}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/zip/ZipEntry;

    .line 44
    .local v0, "entry":Ljava/util/zip/ZipEntry;
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v10

    .line 45
    .local v10, "name":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v11

    if-nez v11, :cond_2

    const-string v11, "lib/"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_3

    goto :goto_1

    .line 46
    :cond_3
    invoke-virtual {v10, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 47
    .local v8, "parts":[Ljava/lang/String;
    array-length v11, v8

    const/4 v12, 0x3

    if-ne v11, v12, :cond_2

    aget-object v7, v8, v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_4

    goto :goto_1

    .line 48
    :cond_4
    aget-object v7, v8, v9

    invoke-interface {v5, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    .line 49
    .local v7, "bucket":Ljava/util/List;, "Ljava/util/List<Ljava/util/zip/ZipEntry;>;"
    if-nez v7, :cond_5

    .line 50
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    move-object v7, v11

    .line 51
    aget-object v9, v8, v9

    invoke-interface {v5, v9, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    :cond_5
    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 54
    nop

    .end local v0    # "entry":Ljava/util/zip/ZipEntry;
    .end local v7    # "bucket":Ljava/util/List;, "Ljava/util/List<Ljava/util/zip/ZipEntry;>;"
    .end local v8    # "parts":[Ljava/lang/String;
    .end local v10    # "name":Ljava/lang/String;
    goto :goto_1

    .line 76
    .end local v5    # "byAbi":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/util/zip/ZipEntry;>;>;"
    .end local v6    # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    :catchall_0
    move-exception v0

    move-object/from16 v16, v1

    goto/16 :goto_5

    .line 56
    .restart local v5    # "byAbi":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/util/zip/ZipEntry;>;>;"
    .restart local v6    # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    :cond_6
    :try_start_2
    array-length v0, v2

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_2
    if-ge v11, v0, :cond_9

    aget-object v12, v2, v11

    .line 57
    .local v12, "abi":Ljava/lang/String;
    invoke-interface {v5, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 58
    .local v13, "bucket":Ljava/util/List;, "Ljava/util/List<Ljava/util/zip/ZipEntry;>;"
    if-nez v13, :cond_7

    .line 56
    .end local v12    # "abi":Ljava/lang/String;
    .end local v13    # "bucket":Ljava/util/List;, "Ljava/util/List<Ljava/util/zip/ZipEntry;>;"
    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    .line 59
    .restart local v12    # "abi":Ljava/lang/String;
    .restart local v13    # "bucket":Ljava/util/List;, "Ljava/util/List<Ljava/util/zip/ZipEntry;>;"
    :cond_7
    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_3
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/zip/ZipEntry;

    move-object v14, v0

    .line 60
    .local v14, "entry":Ljava/util/zip/ZipEntry;
    invoke-virtual {v14}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    move-object v15, v0

    .line 61
    .local v15, "parts":[Ljava/lang/String;
    new-instance v0, Ljava/io/File;

    aget-object v9, v15, v7

    invoke-direct {v0, v1, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v9, v0

    .line 62
    .local v9, "out":Ljava/io/File;
    invoke-virtual {v4, v14}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    move-object/from16 v16, v0

    .line 64
    .local v16, "in":Ljava/io/InputStream;
    move-object/from16 v7, v16

    .end local v16    # "in":Ljava/io/InputStream;
    .local v7, "in":Ljava/io/InputStream;
    :try_start_3
    invoke-static {v7, v9}, Lcom/d0j/engine/vm/VMNativeLibs;->copy(Ljava/io/InputStream;Ljava/io/File;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 66
    :try_start_4
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 67
    nop

    .line 69
    move-object/from16 v16, v1

    const/4 v1, 0x1

    .end local v1    # "target":Ljava/io/File;
    .local v16, "target":Ljava/io/File;
    :try_start_5
    invoke-virtual {v9, v1, v10}, Ljava/io/File;->setExecutable(ZZ)Z
    :try_end_5
    .catch Ljava/lang/SecurityException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_4

    .line 70
    :catch_0
    move-exception v0

    :goto_4
    nop

    .line 71
    .end local v7    # "in":Ljava/io/InputStream;
    .end local v9    # "out":Ljava/io/File;
    .end local v14    # "entry":Ljava/util/zip/ZipEntry;
    .end local v15    # "parts":[Ljava/lang/String;
    move-object/from16 v1, v16

    const/4 v7, 0x2

    const/4 v9, 0x1

    goto :goto_3

    .line 66
    .end local v16    # "target":Ljava/io/File;
    .restart local v1    # "target":Ljava/io/File;
    .restart local v7    # "in":Ljava/io/InputStream;
    .restart local v9    # "out":Ljava/io/File;
    .restart local v14    # "entry":Ljava/util/zip/ZipEntry;
    .restart local v15    # "parts":[Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object/from16 v16, v1

    move-object v1, v0

    .end local v1    # "target":Ljava/io/File;
    .restart local v16    # "target":Ljava/io/File;
    :try_start_6
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V

    .line 67
    nop

    .end local v2    # "abis":[Ljava/lang/String;
    .end local v4    # "zip":Ljava/util/zip/ZipFile;
    .end local v16    # "target":Ljava/io/File;
    .end local p0    # "apkPath":Ljava/lang/String;
    .end local p1    # "destDir":Ljava/io/File;
    throw v1

    .line 72
    .end local v7    # "in":Ljava/io/InputStream;
    .end local v9    # "out":Ljava/io/File;
    .end local v14    # "entry":Ljava/util/zip/ZipEntry;
    .end local v15    # "parts":[Ljava/lang/String;
    .restart local v1    # "target":Ljava/io/File;
    .restart local v2    # "abis":[Ljava/lang/String;
    .restart local v4    # "zip":Ljava/util/zip/ZipFile;
    .restart local p0    # "apkPath":Ljava/lang/String;
    .restart local p1    # "destDir":Ljava/io/File;
    :cond_8
    move-object/from16 v16, v1

    .end local v1    # "target":Ljava/io/File;
    .restart local v16    # "target":Ljava/io/File;
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 76
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V

    .line 72
    return v0

    .line 76
    .end local v5    # "byAbi":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/util/zip/ZipEntry;>;>;"
    .end local v6    # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    .end local v12    # "abi":Ljava/lang/String;
    .end local v13    # "bucket":Ljava/util/List;, "Ljava/util/List<Ljava/util/zip/ZipEntry;>;"
    :catchall_2
    move-exception v0

    goto :goto_5

    .line 74
    .end local v16    # "target":Ljava/io/File;
    .restart local v1    # "target":Ljava/io/File;
    .restart local v5    # "byAbi":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/util/zip/ZipEntry;>;>;"
    .restart local v6    # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    :cond_9
    nop

    .line 76
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V

    .line 74
    return v10

    .line 76
    .end local v5    # "byAbi":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/util/zip/ZipEntry;>;>;"
    .end local v6    # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    :catchall_3
    move-exception v0

    move-object/from16 v16, v1

    .end local v1    # "target":Ljava/io/File;
    .restart local v16    # "target":Ljava/io/File;
    :goto_5
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V

    .line 77
    throw v0
.end method

.method public static extract([Ljava/lang/String;Ljava/io/File;)I
    .locals 5
    .param p0, "apkPaths"    # [Ljava/lang/String;
    .param p1, "destDir"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 22
    const/4 v0, 0x0

    .line 23
    .local v0, "total":I
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    .line 24
    .local v3, "path":Ljava/lang/String;
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_1

    .line 25
    :cond_0
    invoke-static {v3, p1}, Lcom/d0j/engine/vm/VMNativeLibs;->extract(Ljava/lang/String;Ljava/io/File;)I

    move-result v4

    add-int/2addr v0, v4

    .line 23
    .end local v3    # "path":Ljava/lang/String;
    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 27
    :cond_2
    return v0
.end method
