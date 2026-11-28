.class public final Lcom/d0j/engine/vm/VMBindingStore;
.super Ljava/lang/Object;
.source "VMBindingStore.java"


# static fields
.field private static final TARGET_CODE:I = 0xfe0

.field private static final TARGET_VERSION:Ljava/lang/String; = "56.34.0"


# instance fields
.field private final app:Landroid/content/Context;

.field private final file:Ljava/io/File;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/d0j/engine/vm/VMBindingStore;->app:Landroid/content/Context;

    .line 20
    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v2, "vm/bindings/8bp-56.34.0.json"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/d0j/engine/vm/VMBindingStore;->file:Ljava/io/File;

    .line 21
    return-void
.end method

.method private static readAll(Ljava/io/File;)[B
    .locals 4
    .param p0, "file"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 60
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 62
    .local v0, "stream":Ljava/io/FileInputStream;
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    long-to-int v2, v1

    new-array v1, v2, [B

    .line 63
    .local v1, "buffer":[B
    const/4 v2, 0x0

    .line 64
    .local v2, "offset":I
    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_1

    .line 65
    array-length v3, v1

    sub-int/2addr v3, v2

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/FileInputStream;->read([BII)I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 66
    .local v3, "count":I
    if-gez v3, :cond_0

    goto :goto_1

    .line 67
    :cond_0
    add-int/2addr v2, v3

    .line 68
    .end local v3    # "count":I
    goto :goto_0

    .line 69
    :cond_1
    :goto_1
    nop

    .line 71
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 69
    return-object v1

    .line 71
    .end local v1    # "buffer":[B
    .end local v2    # "offset":I
    :catchall_0
    move-exception v1

    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 72
    throw v1
.end method

.method public static targetCode()I
    .locals 1

    .line 32
    const/16 v0, 0xfe0

    return v0
.end method

.method public static targetVersion()Ljava/lang/String;
    .locals 1

    .line 28
    const-string v0, "56.34.0"

    return-object v0
.end method


# virtual methods
.method public load()Lcom/d0j/engine/vm/VMPointerBinding;
    .locals 6

    .line 36
    iget-object v0, p0, Lcom/d0j/engine/vm/VMBindingStore;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    const/16 v1, 0xfe0

    const-string v2, "56.34.0"

    if-nez v0, :cond_0

    invoke-static {v2, v1}, Lcom/d0j/engine/vm/VMPointerBinding;->unmeasured(Ljava/lang/String;I)Lcom/d0j/engine/vm/VMPointerBinding;

    move-result-object v0

    return-object v0

    .line 38
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/d0j/engine/vm/VMBindingStore;->file:Ljava/io/File;

    invoke-static {v0}, Lcom/d0j/engine/vm/VMBindingStore;->readAll(Ljava/io/File;)[B

    move-result-object v0

    .line 39
    .local v0, "raw":[B
    new-instance v3, Lorg/json/JSONObject;

    new-instance v4, Ljava/lang/String;

    const-string v5, "UTF-8"

    invoke-static {v5}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v5

    invoke-direct {v4, v0, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 40
    .local v3, "value":Lorg/json/JSONObject;
    invoke-static {v3}, Lcom/d0j/engine/vm/VMPointerBinding;->fromJson(Lorg/json/JSONObject;)Lcom/d0j/engine/vm/VMPointerBinding;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 41
    .end local v0    # "raw":[B
    .end local v3    # "value":Lorg/json/JSONObject;
    :catch_0
    move-exception v0

    .line 42
    .local v0, "ignored":Ljava/lang/Exception;
    invoke-static {v2, v1}, Lcom/d0j/engine/vm/VMPointerBinding;->unmeasured(Ljava/lang/String;I)Lcom/d0j/engine/vm/VMPointerBinding;

    move-result-object v1

    return-object v1
.end method

.method public path()Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/d0j/engine/vm/VMBindingStore;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public save(Lcom/d0j/engine/vm/VMPointerBinding;)Z
    .locals 5
    .param p1, "binding"    # Lcom/d0j/engine/vm/VMPointerBinding;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 47
    iget-object v0, p0, Lcom/d0j/engine/vm/VMBindingStore;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 48
    .local v0, "parent":Ljava/io/File;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    return v1

    .line 49
    :cond_0
    invoke-virtual {p1}, Lcom/d0j/engine/vm/VMPointerBinding;->toJson()Lorg/json/JSONObject;

    move-result-object v1

    .line 50
    .local v1, "value":Lorg/json/JSONObject;
    new-instance v2, Ljava/io/FileOutputStream;

    iget-object v3, p0, Lcom/d0j/engine/vm/VMBindingStore;->file:Ljava/io/File;

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 52
    .local v2, "stream":Ljava/io/FileOutputStream;
    :try_start_0
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-static {v4}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 54
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 55
    nop

    .line 56
    const/4 v3, 0x1

    return v3

    .line 54
    :catchall_0
    move-exception v3

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 55
    throw v3
.end method
