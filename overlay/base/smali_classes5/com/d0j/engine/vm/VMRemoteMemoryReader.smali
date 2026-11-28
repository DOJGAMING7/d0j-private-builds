.class public final Lcom/d0j/engine/vm/VMRemoteMemoryReader;
.super Ljava/lang/Object;
.source "VMRemoteMemoryReader.java"

# interfaces
.implements Lcom/d0j/engine/vm/VMMemoryReader;


# instance fields
.field private final app:Landroid/content/Context;

.field private final process:I

.field private reason:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "process"    # I

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    const-string v0, "NOT_PROBED"

    iput-object v0, p0, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->reason:Ljava/lang/String;

    .line 20
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->app:Landroid/content/Context;

    .line 21
    const/4 v0, 0x3

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->process:I

    .line 22
    return-void
.end method

.method private call(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 4
    .param p1, "op"    # Ljava/lang/String;
    .param p2, "args"    # Landroid/os/Bundle;

    .line 33
    new-instance v0, Landroid/os/Bundle;

    if-nez p2, :cond_0

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    goto :goto_0

    :cond_0
    invoke-direct {v0, p2}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    .line 35
    .local v0, "payload":Landroid/os/Bundle;
    :goto_0
    :try_start_0
    iget-object v1, p0, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-direct {p0}, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->uri()Landroid/net/Uri;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, p1, v3, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v1

    .line 36
    .local v1, "response":Landroid/os/Bundle;
    if-nez v1, :cond_1

    .line 37
    const-string v2, "NO_PROVIDER"

    iput-object v2, p0, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->reason:Ljava/lang/String;

    .line 38
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    .line 40
    :cond_1
    return-object v1

    .line 41
    .end local v1    # "response":Landroid/os/Bundle;
    :catch_0
    move-exception v1

    .line 42
    .local v1, "e":Ljava/lang/Exception;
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

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->reason:Ljava/lang/String;

    .line 43
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    return-object v2
.end method

.method private check(Landroid/os/Bundle;)V
    .locals 5
    .param p1, "response"    # Landroid/os/Bundle;

    .line 48
    const-string v0, "ok"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_1

    .line 49
    const-string v0, "code"

    const-string v2, "READ_FAILED"

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 50
    .local v0, "code":Ljava/lang/String;
    const-string v2, "message"

    invoke-virtual {p1, v2, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 51
    .local v2, "message":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ": "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->reason:Ljava/lang/String;

    .line 52
    .end local v0    # "code":Ljava/lang/String;
    .end local v2    # "message":Ljava/lang/String;
    goto :goto_1

    .line 53
    :cond_1
    iput-object v1, p0, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->reason:Ljava/lang/String;

    .line 55
    :goto_1
    return-void
.end method

.method private uri()Landroid/net/Uri;
    .locals 2

    .line 29
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "content://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".vmmem.p"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->process:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public isReady()Z
    .locals 3

    .line 58
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "ping"

    invoke-direct {p0, v1, v0}, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->call(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    .line 59
    .local v0, "response":Landroid/os/Bundle;
    invoke-direct {p0, v0}, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->check(Landroid/os/Bundle;)V

    .line 60
    const-string v1, "ready"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->reason:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v2, 0x1

    :cond_0
    return v2
.end method

.method public maps()Ljava/lang/String;
    .locals 3

    .line 77
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "maps"

    invoke-direct {p0, v1, v0}, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->call(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    .line 78
    .local v0, "response":Landroid/os/Bundle;
    invoke-direct {p0, v0}, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->check(Landroid/os/Bundle;)V

    .line 79
    const-string v2, "[]"

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public moduleBase(Ljava/lang/String;)J
    .locals 5
    .param p1, "moduleName"    # Ljava/lang/String;

    .line 68
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 69
    .local v0, "args":Landroid/os/Bundle;
    if-nez p1, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    move-object v1, p1

    :goto_0
    const-string v2, "name"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    const-string v1, "mapBase"

    invoke-direct {p0, v1, v0}, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->call(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v1

    .line 71
    .local v1, "response":Landroid/os/Bundle;
    invoke-direct {p0, v1}, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->check(Landroid/os/Bundle;)V

    .line 72
    const-string v2, "base"

    const-wide/16 v3, 0x0

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    return-wide v2
.end method

.method public process()I
    .locals 1

    .line 25
    iget v0, p0, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->process:I

    return v0
.end method

.method public read(JI)[B
    .locals 9
    .param p1, "address"    # J
    .param p3, "length"    # I

    .line 107
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 108
    .local v0, "args":Landroid/os/Bundle;
    const-string v1, "address"

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 109
    const-string v1, "length"

    invoke-virtual {v0, v1, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 110
    const-string v1, "read"

    invoke-direct {p0, v1, v0}, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->call(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v1

    .line 111
    .local v1, "response":Landroid/os/Bundle;
    invoke-direct {p0, v1}, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->check(Landroid/os/Bundle;)V

    .line 112
    const-string v2, "hex"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 113
    .local v2, "hex":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    mul-int/lit8 v4, p3, 0x2

    const/4 v5, 0x0

    if-eq v3, v4, :cond_0

    new-array v3, v5, [B

    return-object v3

    .line 114
    :cond_0
    new-array v3, p3, [B

    .line 115
    .local v3, "value":[B
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    if-ge v4, p3, :cond_3

    .line 116
    mul-int/lit8 v6, v4, 0x2

    invoke-virtual {v2, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x10

    invoke-static {v6, v7}, Ljava/lang/Character;->digit(CI)I

    move-result v6

    .line 117
    .local v6, "high":I
    mul-int/lit8 v8, v4, 0x2

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v2, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8, v7}, Ljava/lang/Character;->digit(CI)I

    move-result v7

    .line 118
    .local v7, "low":I
    if-ltz v6, :cond_2

    if-gez v7, :cond_1

    goto :goto_1

    .line 119
    :cond_1
    shl-int/lit8 v8, v6, 0x4

    or-int/2addr v8, v7

    int-to-byte v8, v8

    aput-byte v8, v3, v4

    .line 115
    .end local v6    # "high":I
    .end local v7    # "low":I
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 118
    .restart local v6    # "high":I
    .restart local v7    # "low":I
    :cond_2
    :goto_1
    new-array v5, v5, [B

    return-object v5

    .line 121
    .end local v4    # "i":I
    .end local v6    # "high":I
    .end local v7    # "low":I
    :cond_3
    return-object v3
.end method

.method public readFloat(J)F
    .locals 5
    .param p1, "address"    # J

    .line 83
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 84
    .local v0, "args":Landroid/os/Bundle;
    const-string v1, "address"

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 85
    const-string v1, "readFloat"

    invoke-direct {p0, v1, v0}, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->call(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v1

    .line 86
    .local v1, "response":Landroid/os/Bundle;
    invoke-direct {p0, v1}, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->check(Landroid/os/Bundle;)V

    .line 87
    const-string v2, "value"

    const-wide/high16 v3, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;D)D

    move-result-wide v2

    double-to-float v2, v2

    return v2
.end method

.method public readInt(J)I
    .locals 4
    .param p1, "address"    # J

    .line 91
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 92
    .local v0, "args":Landroid/os/Bundle;
    const-string v1, "address"

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 93
    const-string v1, "readInt"

    invoke-direct {p0, v1, v0}, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->call(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v1

    .line 94
    .local v1, "response":Landroid/os/Bundle;
    invoke-direct {p0, v1}, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->check(Landroid/os/Bundle;)V

    .line 95
    const-string v2, "value"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    return v2
.end method

.method public readPointer(J)J
    .locals 5
    .param p1, "address"    # J

    .line 99
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 100
    .local v0, "args":Landroid/os/Bundle;
    const-string v1, "address"

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 101
    const-string v1, "readPointer"

    invoke-direct {p0, v1, v0}, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->call(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v1

    .line 102
    .local v1, "response":Landroid/os/Bundle;
    invoke-direct {p0, v1}, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->check(Landroid/os/Bundle;)V

    .line 103
    const-string v2, "value"

    const-wide/16 v3, 0x0

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    return-wide v2
.end method

.method public reason()Ljava/lang/String;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->reason:Ljava/lang/String;

    return-object v0
.end method

.method public window(JII)Ljava/util/Map;
    .locals 10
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

    .line 125
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 126
    .local v0, "values":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Long;Ljava/lang/Float;>;"
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 127
    .local v1, "args":Landroid/os/Bundle;
    const-string v2, "base"

    invoke-virtual {v1, v2, p1, p2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 128
    const-string v2, "length"

    invoke-virtual {v1, v2, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 129
    const-string v2, "stride"

    invoke-virtual {v1, v2, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 130
    const-string v2, "window"

    invoke-direct {p0, v2, v1}, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->call(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v2

    .line 131
    .local v2, "response":Landroid/os/Bundle;
    invoke-direct {p0, v2}, Lcom/d0j/engine/vm/VMRemoteMemoryReader;->check(Landroid/os/Bundle;)V

    .line 133
    :try_start_0
    new-instance v3, Lorg/json/JSONArray;

    const-string v4, "values"

    const-string v5, "[]"

    invoke-virtual {v2, v4, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 134
    .local v3, "array":Lorg/json/JSONArray;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_1

    .line 135
    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 136
    .local v5, "item":Lorg/json/JSONObject;
    if-nez v5, :cond_0

    goto :goto_1

    .line 137
    :cond_0
    const-string v6, "address"

    const-wide/16 v7, 0x0

    invoke-virtual {v5, v6, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const-string v7, "value"

    .line 138
    const-wide/16 v8, 0x0

    invoke-virtual {v5, v7, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    double-to-float v7, v7

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    .line 137
    invoke-interface {v0, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 134
    .end local v5    # "item":Lorg/json/JSONObject;
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .end local v3    # "array":Lorg/json/JSONArray;
    .end local v4    # "i":I
    :cond_1
    goto :goto_2

    .line 140
    :catch_0
    move-exception v3

    :goto_2
    nop

    .line 141
    return-object v0
.end method
