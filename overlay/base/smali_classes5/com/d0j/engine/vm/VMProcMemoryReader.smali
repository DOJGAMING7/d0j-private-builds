.class public final Lcom/d0j/engine/vm/VMProcMemoryReader;
.super Ljava/lang/Object;
.source "VMProcMemoryReader.java"

# interfaces
.implements Lcom/d0j/engine/vm/VMMemoryReader;


# instance fields
.field private final fd:Ljava/io/FileDescriptor;

.field private final os:Ljava/lang/Object;

.field private final pread:Ljava/lang/reflect/Method;

.field private reason:Ljava/lang/String;

.field private selfTested:Z

.field private final stream:Ljava/io/FileInputStream;


# direct methods
.method public constructor <init>()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    const-string v0, "NOT_SELF_TESTED"

    iput-object v0, p0, Lcom/d0j/engine/vm/VMProcMemoryReader;->reason:Ljava/lang/String;

    .line 27
    const-string v0, "libcore.io.Libcore"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 28
    .local v0, "libcore":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v1, "os"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 29
    .local v1, "osField":Ljava/lang/reflect/Field;
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, p0, Lcom/d0j/engine/vm/VMProcMemoryReader;->os:Ljava/lang/Object;

    .line 30
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const/4 v3, 0x5

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v4, 0x0

    const-class v5, Ljava/io/FileDescriptor;

    aput-object v5, v3, v4

    const/4 v4, 0x1

    const-class v5, [B

    aput-object v5, v3, v4

    const/4 v4, 0x2

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    const/4 v4, 0x3

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    const/4 v4, 0x4

    sget-object v5, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    const-string v4, "pread"

    invoke-virtual {v2, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Lcom/d0j/engine/vm/VMProcMemoryReader;->pread:Ljava/lang/reflect/Method;

    .line 32
    new-instance v2, Ljava/io/FileInputStream;

    const-string v3, "/proc/self/mem"

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lcom/d0j/engine/vm/VMProcMemoryReader;->stream:Ljava/io/FileInputStream;

    .line 33
    invoke-virtual {v2}, Ljava/io/FileInputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v2

    iput-object v2, p0, Lcom/d0j/engine/vm/VMProcMemoryReader;->fd:Ljava/io/FileDescriptor;

    .line 34
    return-void
.end method

.method private static firstReadableRegion()J
    .locals 8

    .line 130
    const-wide/16 v0, 0x0

    :try_start_0
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/FileReader;

    const-string v4, "/proc/self/maps"

    invoke-direct {v3, v4}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 133
    .local v2, "reader":Ljava/io/BufferedReader;
    :cond_0
    :goto_0
    :try_start_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    move-object v4, v3

    .local v4, "line":Ljava/lang/String;
    if-eqz v3, :cond_3

    .line 134
    const/16 v3, 0x20

    invoke-virtual {v4, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    .line 135
    .local v3, "space":I
    if-ltz v3, :cond_0

    add-int/lit8 v5, v3, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x72

    if-eq v5, v6, :cond_1

    goto :goto_0

    .line 136
    :cond_1
    invoke-static {v4}, Lcom/d0j/engine/vm/VMProcMemoryReader;->parseStart(Ljava/lang/String;)J

    move-result-wide v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 137
    .local v5, "start":J
    cmp-long v7, v5, v0

    if-eqz v7, :cond_2

    .line 140
    :try_start_2
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 137
    return-wide v5

    .line 138
    .end local v3    # "space":I
    .end local v5    # "start":J
    :cond_2
    goto :goto_0

    .line 140
    .end local v4    # "line":Ljava/lang/String;
    :cond_3
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 141
    goto :goto_1

    .line 140
    :catchall_0
    move-exception v3

    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 141
    throw v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 142
    .end local v2    # "reader":Ljava/io/BufferedReader;
    :catchall_1
    move-exception v2

    :goto_1
    nop

    .line 143
    return-wide v0
.end method

.method private static parseStart(Ljava/lang/String;)J
    .locals 5
    .param p0, "line"    # Ljava/lang/String;

    .line 148
    const/16 v0, 0x2d

    const-wide/16 v1, 0x0

    :try_start_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 149
    .local v0, "dash":I
    if-gtz v0, :cond_0

    return-wide v1

    .line 150
    :cond_0
    const/4 v3, 0x0

    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v1

    .line 151
    .end local v0    # "dash":I
    :catchall_0
    move-exception v0

    .line 152
    .local v0, "ignored":Ljava/lang/Throwable;
    return-wide v1
.end method


# virtual methods
.method public isReady()Z
    .locals 10

    .line 37
    iget-boolean v0, p0, Lcom/d0j/engine/vm/VMProcMemoryReader;->selfTested:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d0j/engine/vm/VMProcMemoryReader;->reason:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    return v0

    .line 39
    :cond_0
    const/4 v0, 0x1

    :try_start_0
    invoke-static {}, Lcom/d0j/engine/vm/VMProcMemoryReader;->firstReadableRegion()J

    move-result-wide v1

    .line 40
    .local v1, "region":J
    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-nez v5, :cond_1

    .line 41
    const-string v3, "NO_READABLE_MAP"

    iput-object v3, p0, Lcom/d0j/engine/vm/VMProcMemoryReader;->reason:Ljava/lang/String;

    goto :goto_1

    .line 43
    :cond_1
    new-array v3, v0, [B

    .line 44
    .local v3, "one":[B
    iget-object v4, p0, Lcom/d0j/engine/vm/VMProcMemoryReader;->pread:Ljava/lang/reflect/Method;

    iget-object v5, p0, Lcom/d0j/engine/vm/VMProcMemoryReader;->os:Ljava/lang/Object;

    const/4 v6, 0x5

    new-array v6, v6, [Ljava/lang/Object;

    iget-object v7, p0, Lcom/d0j/engine/vm/VMProcMemoryReader;->fd:Ljava/io/FileDescriptor;

    const/4 v8, 0x0

    aput-object v7, v6, v8

    aput-object v3, v6, v0

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v9, 0x2

    aput-object v7, v6, v9

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v9, 0x3

    aput-object v7, v6, v9

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const/4 v9, 0x4

    aput-object v7, v6, v9

    invoke-virtual {v4, v5, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 45
    .local v4, "result":Ljava/lang/Object;
    instance-of v5, v4, Ljava/lang/Integer;

    if-eqz v5, :cond_2

    move-object v5, v4

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v8

    :cond_2
    move v5, v8

    .line 46
    .local v5, "count":I
    if-ne v5, v0, :cond_3

    const-string v6, ""

    goto :goto_0

    :cond_3
    const-string v6, "PREAD_BLOCKED"

    :goto_0
    iput-object v6, p0, Lcom/d0j/engine/vm/VMProcMemoryReader;->reason:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 50
    .end local v1    # "region":J
    .end local v3    # "one":[B
    .end local v4    # "result":Ljava/lang/Object;
    .end local v5    # "count":I
    :goto_1
    goto :goto_2

    .line 48
    :catchall_0
    move-exception v1

    .line 49
    .local v1, "e":Ljava/lang/Throwable;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/d0j/engine/vm/VMProcMemoryReader;->reason:Ljava/lang/String;

    .line 51
    .end local v1    # "e":Ljava/lang/Throwable;
    :goto_2
    iput-boolean v0, p0, Lcom/d0j/engine/vm/VMProcMemoryReader;->selfTested:Z

    .line 52
    iget-object v0, p0, Lcom/d0j/engine/vm/VMProcMemoryReader;->reason:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public moduleBase(Ljava/lang/String;)J
    .locals 8
    .param p1, "moduleName"    # Ljava/lang/String;

    .line 60
    const-wide/16 v0, 0x0

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_2

    .line 62
    :cond_0
    :try_start_0
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/FileReader;

    const-string v4, "/proc/self/maps"

    invoke-direct {v3, v4}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 65
    .local v2, "reader":Ljava/io/BufferedReader;
    :goto_0
    :try_start_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    move-object v4, v3

    .local v4, "line":Ljava/lang/String;
    if-eqz v3, :cond_3

    .line 66
    const/16 v3, 0x2f

    invoke-virtual {v4, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    .line 67
    .local v3, "slash":I
    if-gez v3, :cond_1

    goto :goto_0

    .line 68
    :cond_1
    invoke-virtual {v4, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 69
    .local v5, "path":Ljava/lang/String;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_2

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    goto :goto_0

    .line 70
    :cond_2
    invoke-static {v4}, Lcom/d0j/engine/vm/VMProcMemoryReader;->parseStart(Ljava/lang/String;)J

    move-result-wide v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 73
    :try_start_2
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 70
    return-wide v6

    .line 73
    .end local v3    # "slash":I
    .end local v4    # "line":Ljava/lang/String;
    .end local v5    # "path":Ljava/lang/String;
    :cond_3
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 74
    goto :goto_1

    .line 73
    :catchall_0
    move-exception v3

    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 74
    nop

    .end local p1    # "moduleName":Ljava/lang/String;
    throw v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 75
    .end local v2    # "reader":Ljava/io/BufferedReader;
    .restart local p1    # "moduleName":Ljava/lang/String;
    :catchall_1
    move-exception v2

    :goto_1
    nop

    .line 76
    return-wide v0

    .line 60
    :cond_4
    :goto_2
    return-wide v0
.end method

.method public read(JI)[B
    .locals 8
    .param p1, "address"    # J
    .param p3, "length"    # I

    .line 98
    const/4 v0, 0x0

    if-gtz p3, :cond_0

    new-array v0, v0, [B

    return-object v0

    .line 99
    :cond_0
    new-array v1, p3, [B

    .line 101
    .local v1, "buffer":[B
    const/4 v2, 0x0

    .line 102
    .local v2, "total":I
    :goto_0
    if-ge v2, p3, :cond_3

    .line 103
    :try_start_0
    iget-object v3, p0, Lcom/d0j/engine/vm/VMProcMemoryReader;->pread:Ljava/lang/reflect/Method;

    iget-object v4, p0, Lcom/d0j/engine/vm/VMProcMemoryReader;->os:Ljava/lang/Object;

    const/4 v5, 0x5

    new-array v5, v5, [Ljava/lang/Object;

    iget-object v6, p0, Lcom/d0j/engine/vm/VMProcMemoryReader;->fd:Ljava/io/FileDescriptor;

    aput-object v6, v5, v0

    const/4 v6, 0x1

    aput-object v1, v5, v6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x2

    aput-object v6, v5, v7

    sub-int v6, p3, v2

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x3

    aput-object v6, v5, v7

    int-to-long v6, v2

    add-long/2addr v6, p1

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const/4 v7, 0x4

    aput-object v6, v5, v7

    invoke-virtual {v3, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 104
    .local v3, "result":Ljava/lang/Object;
    instance-of v4, v3, Ljava/lang/Integer;

    if-eqz v4, :cond_1

    move-object v4, v3

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    .line 105
    .local v4, "count":I
    :goto_1
    if-gtz v4, :cond_2

    goto :goto_2

    .line 106
    :cond_2
    add-int/2addr v2, v4

    .line 107
    .end local v3    # "result":Ljava/lang/Object;
    .end local v4    # "count":I
    goto :goto_0

    .line 109
    .end local v2    # "total":I
    :catchall_0
    move-exception v2

    goto :goto_4

    .line 108
    .restart local v2    # "total":I
    :cond_3
    :goto_2
    if-ne v2, p3, :cond_4

    move-object v0, v1

    goto :goto_3

    :cond_4
    new-array v0, v0, [B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_3
    return-object v0

    .line 110
    .local v2, "ignored":Ljava/lang/Throwable;
    :goto_4
    new-array v0, v0, [B

    return-object v0
.end method

.method public readFloat(J)F
    .locals 3
    .param p1, "address"    # J

    .line 80
    const/4 v0, 0x4

    invoke-virtual {p0, p1, p2, v0}, Lcom/d0j/engine/vm/VMProcMemoryReader;->read(JI)[B

    move-result-object v1

    .line 81
    .local v1, "raw":[B
    array-length v2, v1

    if-ge v2, v0, :cond_0

    const/high16 v0, 0x7fc00000    # Float.NaN

    return v0

    .line 82
    :cond_0
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v0

    return v0
.end method

.method public readInt(J)I
    .locals 3
    .param p1, "address"    # J

    .line 86
    const/4 v0, 0x4

    invoke-virtual {p0, p1, p2, v0}, Lcom/d0j/engine/vm/VMProcMemoryReader;->read(JI)[B

    move-result-object v1

    .line 87
    .local v1, "raw":[B
    array-length v2, v1

    if-ge v2, v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 88
    :cond_0
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    return v0
.end method

.method public readPointer(J)J
    .locals 4
    .param p1, "address"    # J

    .line 92
    const/16 v0, 0x8

    invoke-virtual {p0, p1, p2, v0}, Lcom/d0j/engine/vm/VMProcMemoryReader;->read(JI)[B

    move-result-object v1

    .line 93
    .local v1, "raw":[B
    array-length v2, v1

    if-ge v2, v0, :cond_0

    const-wide/16 v2, 0x0

    return-wide v2

    .line 94
    :cond_0
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v2

    return-wide v2
.end method

.method public reason()Ljava/lang/String;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/d0j/engine/vm/VMProcMemoryReader;->reason:Ljava/lang/String;

    return-object v0
.end method

.method public window(JII)Ljava/util/Map;
    .locals 7
    .param p1, "base"    # J
    .param p3, "length"    # I
    .param p4, "stride"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JII)",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 115
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 116
    .local v0, "values":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Long;Ljava/lang/Float;>;"
    const/4 v1, 0x4

    if-lt p4, v1, :cond_5

    if-ge p3, p4, :cond_0

    goto :goto_2

    .line 117
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/d0j/engine/vm/VMProcMemoryReader;->read(JI)[B

    move-result-object v1

    .line 118
    .local v1, "buffer":[B
    array-length v2, v1

    if-ge v2, p3, :cond_1

    return-object v0

    .line 119
    :cond_1
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 120
    .local v2, "wrapper":Ljava/nio/ByteBuffer;
    const/4 v3, 0x0

    .local v3, "offset":I
    :goto_0
    add-int v4, v3, p4

    if-gt v4, p3, :cond_4

    .line 121
    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->getFloat(I)F

    move-result v4

    .line 122
    .local v4, "value":F
    invoke-static {v4}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    if-nez v5, :cond_3

    invoke-static {v4}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_1

    .line 123
    :cond_2
    int-to-long v5, v3

    add-long/2addr v5, p1

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 120
    .end local v4    # "value":F
    :cond_3
    :goto_1
    add-int/2addr v3, p4

    goto :goto_0

    .line 125
    .end local v3    # "offset":I
    :cond_4
    return-object v0

    .line 116
    .end local v1    # "buffer":[B
    .end local v2    # "wrapper":Ljava/nio/ByteBuffer;
    :cond_5
    :goto_2
    return-object v0
.end method
