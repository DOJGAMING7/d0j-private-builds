.class public final Lcom/d0j/engine/vm/VMMemoryProvider;
.super Landroid/content/ContentProvider;
.source "VMMemoryProvider.java"


# static fields
.field public static final AUTHORITY_PREFIX:Ljava/lang/String; = ".vmmem.p"

.field private static reader:Lcom/d0j/engine/vm/VMProcMemoryReader;

.field private static reason:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 24
    const-string v0, "NOT_ATTACHED"

    sput-object v0, Lcom/d0j/engine/vm/VMMemoryProvider;->reason:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    return-void
.end method

.method private static ensureReader()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/d0j/engine/vm/VMCore$VMException;
        }
    .end annotation

    .line 151
    sget-object v0, Lcom/d0j/engine/vm/VMMemoryProvider;->reader:Lcom/d0j/engine/vm/VMProcMemoryReader;

    if-eqz v0, :cond_0

    return-void

    .line 153
    :cond_0
    :try_start_0
    new-instance v0, Lcom/d0j/engine/vm/VMProcMemoryReader;

    invoke-direct {v0}, Lcom/d0j/engine/vm/VMProcMemoryReader;-><init>()V

    sput-object v0, Lcom/d0j/engine/vm/VMMemoryProvider;->reader:Lcom/d0j/engine/vm/VMProcMemoryReader;

    .line 154
    const-string v0, ""

    sput-object v0, Lcom/d0j/engine/vm/VMMemoryProvider;->reason:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 158
    nop

    .line 159
    return-void

    .line 155
    :catch_0
    move-exception v0

    .line 156
    .local v0, "e":Ljava/lang/Exception;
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

    sput-object v1, Lcom/d0j/engine/vm/VMMemoryProvider;->reason:Ljava/lang/String;

    .line 157
    new-instance v1, Lcom/d0j/engine/vm/VMCore$VMException;

    const-string v2, "READER_UNAVAILABLE"

    sget-object v3, Lcom/d0j/engine/vm/VMMemoryProvider;->reason:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Lcom/d0j/engine/vm/VMCore$VMException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v1
.end method

.method private static hex([B)Ljava/lang/String;
    .locals 6
    .param p0, "bytes"    # [B

    .line 203
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 204
    .local v0, "value":Ljava/lang/StringBuilder;
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    .line 205
    .local v3, "b":B
    shr-int/lit8 v4, v3, 0x4

    and-int/lit8 v4, v4, 0xf

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 206
    and-int/lit8 v4, v3, 0xf

    invoke-static {v4, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 204
    .end local v3    # "b":B
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 208
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method static processFromAuthority(Ljava/lang/String;)I
    .locals 5
    .param p0, "authority"    # Ljava/lang/String;

    .line 185
    const-string v0, ".vmmem.p"

    if-nez p0, :cond_0

    const/4 v1, -0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    .line 186
    .local v1, "at":I
    :goto_0
    const/4 v2, 0x0

    if-gez v1, :cond_1

    return v2

    .line 187
    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 189
    .local v0, "tail":Ljava/lang/String;
    :try_start_0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x3

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return v2

    .line 190
    :catch_0
    move-exception v3

    .line 191
    .local v3, "ignored":Ljava/lang/NumberFormatException;
    return v2
.end method

.method private processIndex()I
    .locals 8

    .line 167
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Landroid/content/ComponentName;

    .line 168
    invoke-virtual {p0}, Lcom/d0j/engine/vm/VMMemoryProvider;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 169
    .local v1, "component":Landroid/content/ComponentName;
    nop

    .line 170
    invoke-virtual {p0}, Lcom/d0j/engine/vm/VMMemoryProvider;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Landroid/content/pm/PackageManager;->getProviderInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ProviderInfo;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 171
    .local v2, "info":Landroid/content/pm/ProviderInfo;
    const-string v3, ""

    if-eqz v2, :cond_0

    :try_start_1
    iget-object v4, v2, Landroid/content/pm/ProviderInfo;->metaData:Landroid/os/Bundle;

    if-eqz v4, :cond_0

    .line 172
    iget-object v4, v2, Landroid/content/pm/ProviderInfo;->metaData:Landroid/os/Bundle;

    const-string v5, "vm.process"

    invoke-virtual {v4, v5, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 173
    .local v4, "label":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_0

    invoke-virtual {v4, v0}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v7, 0x70

    if-ne v5, v7, :cond_0

    .line 174
    invoke-virtual {v4, v6}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0xa

    invoke-static {v5, v6}, Ljava/lang/Character;->digit(CI)I

    move-result v5

    .line 175
    .local v5, "index":I
    if-ltz v5, :cond_0

    const/4 v6, 0x3

    if-gt v5, v6, :cond_0

    return v5

    .line 178
    .end local v4    # "label":Ljava/lang/String;
    .end local v5    # "index":I
    :cond_0
    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    iget-object v3, v2, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    :goto_0
    invoke-static {v3}, Lcom/d0j/engine/vm/VMMemoryProvider;->processFromAuthority(Ljava/lang/String;)I

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return v0

    .line 179
    .end local v1    # "component":Landroid/content/ComponentName;
    .end local v2    # "info":Landroid/content/pm/ProviderInfo;
    :catch_0
    move-exception v1

    .line 180
    .local v1, "ignored":Ljava/lang/Exception;
    return v0
.end method

.method private static putJson(Landroid/os/Bundle;Lorg/json/JSONObject;)V
    .locals 3
    .param p0, "out"    # Landroid/os/Bundle;
    .param p1, "value"    # Lorg/json/JSONObject;

    .line 196
    const-string v0, "json"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 197
    const-string v0, "state"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 198
    const-string v0, "reason"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 199
    const/4 v0, 0x0

    const-string v1, "ready"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p0, v1, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 200
    return-void
.end method

.method private static readMaps(I)Ljava/lang/String;
    .locals 15
    .param p0, "limit"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 110
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 111
    .local v0, "array":Lorg/json/JSONArray;
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    const-string v3, "/proc/self/maps"

    invoke-direct {v2, v3}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 114
    .local v1, "reader":Ljava/io/BufferedReader;
    :goto_0
    :try_start_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    move-object v3, v2

    .local v3, "line":Ljava/lang/String;
    if-eqz v2, :cond_6

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v2, p0, :cond_6

    .line 115
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    const-string v4, "\\s+"

    invoke-virtual {v2, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 116
    .local v2, "parts":[Ljava/lang/String;
    array-length v4, v2

    const/4 v5, 0x2

    if-ge v4, v5, :cond_0

    goto :goto_0

    .line 117
    :cond_0
    const/4 v4, 0x0

    aget-object v5, v2, v4

    .line 118
    .local v5, "range":Ljava/lang/String;
    const/16 v6, 0x2d

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    .line 119
    .local v6, "dash":I
    if-gtz v6, :cond_1

    goto :goto_0

    .line 120
    :cond_1
    invoke-virtual {v5, v4, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 121
    .local v4, "start":Ljava/lang/String;
    add-int/lit8 v7, v6, 0x1

    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    .line 122
    .local v7, "end":Ljava/lang/String;
    const/4 v8, 0x1

    aget-object v8, v2, v8

    .line 123
    .local v8, "perms":Ljava/lang/String;
    const-string v9, "r"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v9, :cond_2

    goto :goto_0

    .line 126
    :cond_2
    const/16 v9, 0x10

    :try_start_1
    invoke-static {v7, v9}, Lcom/d0j/engine/vm/VMMemoryProvider$$ExternalSyntheticBackport2;->m(Ljava/lang/String;I)J

    move-result-wide v10

    invoke-static {v4, v9}, Lcom/d0j/engine/vm/VMMemoryProvider$$ExternalSyntheticBackport3;->m(Ljava/lang/String;I)J

    move-result-wide v12
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    sub-long/2addr v10, v12

    .line 129
    .local v10, "size":J
    nop

    .line 130
    const-wide/16 v12, 0x1000

    cmp-long v9, v10, v12

    if-gez v9, :cond_3

    goto :goto_0

    .line 131
    :cond_3
    :try_start_2
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    .line 132
    .local v9, "path":Ljava/lang/StringBuilder;
    const/4 v12, 0x5

    .local v12, "i":I
    :goto_1
    array-length v13, v2

    if-ge v12, v13, :cond_5

    .line 133
    const/4 v13, 0x5

    if-le v12, v13, :cond_4

    const/16 v13, 0x20

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 134
    :cond_4
    aget-object v13, v2, v12

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 132
    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    .line 136
    .end local v12    # "i":I
    :cond_5
    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    .line 137
    .local v12, "item":Lorg/json/JSONObject;
    const-string v13, "start"

    invoke-virtual {v12, v13, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 138
    const-string v13, "end"

    invoke-virtual {v12, v13, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 139
    const-string v13, "perms"

    invoke-virtual {v12, v13, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 140
    const-string v13, "size"

    invoke-virtual {v12, v13, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 141
    const-string v13, "path"

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 142
    invoke-virtual {v0, v12}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 143
    nop

    .end local v2    # "parts":[Ljava/lang/String;
    .end local v4    # "start":Ljava/lang/String;
    .end local v5    # "range":Ljava/lang/String;
    .end local v6    # "dash":I
    .end local v7    # "end":Ljava/lang/String;
    .end local v8    # "perms":Ljava/lang/String;
    .end local v9    # "path":Ljava/lang/StringBuilder;
    .end local v10    # "size":J
    .end local v12    # "item":Lorg/json/JSONObject;
    goto/16 :goto_0

    .line 127
    .restart local v2    # "parts":[Ljava/lang/String;
    .restart local v4    # "start":Ljava/lang/String;
    .restart local v5    # "range":Ljava/lang/String;
    .restart local v6    # "dash":I
    .restart local v7    # "end":Ljava/lang/String;
    .restart local v8    # "perms":Ljava/lang/String;
    :catch_0
    move-exception v9

    .line 128
    .local v9, "ignored":Ljava/lang/Exception;
    goto/16 :goto_0

    .line 145
    .end local v2    # "parts":[Ljava/lang/String;
    .end local v3    # "line":Ljava/lang/String;
    .end local v4    # "start":Ljava/lang/String;
    .end local v5    # "range":Ljava/lang/String;
    .end local v6    # "dash":I
    .end local v7    # "end":Ljava/lang/String;
    .end local v8    # "perms":Ljava/lang/String;
    .end local v9    # "ignored":Ljava/lang/Exception;
    :cond_6
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 146
    nop

    .line 147
    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 145
    :catchall_0
    move-exception v2

    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 146
    throw v2
.end method

.method private static requireReader()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/d0j/engine/vm/VMCore$VMException;
        }
    .end annotation

    .line 162
    sget-object v0, Lcom/d0j/engine/vm/VMMemoryProvider;->reader:Lcom/d0j/engine/vm/VMProcMemoryReader;

    if-eqz v0, :cond_0

    .line 163
    return-void

    .line 162
    :cond_0
    new-instance v0, Lcom/d0j/engine/vm/VMCore$VMException;

    const-string v1, "READER_UNAVAILABLE"

    sget-object v2, Lcom/d0j/engine/vm/VMMemoryProvider;->reason:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/d0j/engine/vm/VMCore$VMException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 18
    .param p1, "method"    # Ljava/lang/String;
    .param p2, "arg"    # Ljava/lang/String;
    .param p3, "extras"    # Landroid/os/Bundle;

    .line 32
    const-string v0, "maps"

    const-string v1, "ping"

    const-string v2, "message"

    const-string v3, "code"

    const-string v4, "ok"

    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    .line 33
    .local v5, "out":Landroid/os/Bundle;
    if-nez p3, :cond_0

    new-instance v6, Landroid/os/Bundle;

    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    goto :goto_0

    :cond_0
    move-object/from16 v6, p3

    .line 34
    .local v6, "args":Landroid/os/Bundle;
    :goto_0
    invoke-direct/range {p0 .. p0}, Lcom/d0j/engine/vm/VMMemoryProvider;->processIndex()I

    move-result v7

    .line 36
    .local v7, "process":I
    const/4 v8, 0x0

    :try_start_0
    const-string v9, "MEM"
    :try_end_0
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_0 .. :try_end_0} :catch_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_6

    move-object/from16 v10, p1

    :try_start_1
    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9
    :try_end_1
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_4

    if-nez v9, :cond_1

    .line 37
    :try_start_2
    invoke-virtual {v5, v4, v8}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 38
    const-string v0, "UNSUPPORTED_METHOD"

    invoke-virtual {v5, v3, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 39
    return-object v5

    .line 100
    :catch_0
    move-exception v0

    move-object/from16 v16, v6

    move/from16 v17, v7

    goto/16 :goto_7

    .line 96
    :catch_1
    move-exception v0

    move-object/from16 v16, v6

    move/from16 v17, v7

    goto/16 :goto_9

    .line 41
    :cond_1
    :try_start_3
    const-string v9, "op"

    invoke-virtual {v6, v9, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 42
    .local v9, "op":Ljava/lang/String;
    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_3
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_3 .. :try_end_3} :catch_5
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_4

    if-eqz v1, :cond_5

    .line 43
    :try_start_4
    invoke-static {}, Lcom/d0j/engine/vm/VMMemoryProvider;->ensureReader()V

    .line 44
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 45
    .local v0, "value":Lorg/json/JSONObject;
    const-string v1, "process"

    invoke-virtual {v0, v1, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 46
    const-string v1, "pid"

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v12

    invoke-virtual {v0, v1, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 47
    const-string v1, "ready"

    sget-object v12, Lcom/d0j/engine/vm/VMMemoryProvider;->reader:Lcom/d0j/engine/vm/VMProcMemoryReader;

    if-eqz v12, :cond_2

    invoke-virtual {v12}, Lcom/d0j/engine/vm/VMProcMemoryReader;->isReady()Z

    move-result v12

    if-eqz v12, :cond_2

    const/4 v12, 0x1

    goto :goto_1

    :cond_2
    const/4 v12, 0x0

    :goto_1
    invoke-virtual {v0, v1, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 48
    const-string v1, "reason"

    sget-object v12, Lcom/d0j/engine/vm/VMMemoryProvider;->reader:Lcom/d0j/engine/vm/VMProcMemoryReader;

    if-nez v12, :cond_3

    sget-object v12, Lcom/d0j/engine/vm/VMMemoryProvider;->reason:Ljava/lang/String;

    goto :goto_2

    :cond_3
    invoke-virtual {v12}, Lcom/d0j/engine/vm/VMProcMemoryReader;->reason()Ljava/lang/String;

    move-result-object v12

    :goto_2
    invoke-virtual {v0, v1, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 49
    const-string v1, "state"

    sget-object v12, Lcom/d0j/engine/vm/VMMemoryProvider;->reader:Lcom/d0j/engine/vm/VMProcMemoryReader;

    if-eqz v12, :cond_4

    invoke-virtual {v12}, Lcom/d0j/engine/vm/VMProcMemoryReader;->isReady()Z

    move-result v12

    if-eqz v12, :cond_4

    const-string v12, "READER_READY"

    goto :goto_3

    :cond_4
    const-string v12, "READER_PENDING"

    :goto_3
    invoke-virtual {v0, v1, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 50
    invoke-static {v5, v0}, Lcom/d0j/engine/vm/VMMemoryProvider;->putJson(Landroid/os/Bundle;Lorg/json/JSONObject;)V
    :try_end_4
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 51
    .end local v0    # "value":Lorg/json/JSONObject;
    move-object/from16 v16, v6

    move/from16 v17, v7

    goto/16 :goto_5

    :cond_5
    :try_start_5
    const-string v1, "mapBase"

    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_5
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_5 .. :try_end_5} :catch_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_4

    const-string v12, "base"

    if-eqz v1, :cond_6

    .line 52
    :try_start_6
    invoke-static {}, Lcom/d0j/engine/vm/VMMemoryProvider;->ensureReader()V

    .line 53
    invoke-static {}, Lcom/d0j/engine/vm/VMMemoryProvider;->requireReader()V

    .line 54
    sget-object v0, Lcom/d0j/engine/vm/VMMemoryProvider;->reader:Lcom/d0j/engine/vm/VMProcMemoryReader;

    const-string v1, "name"

    const-string v13, ""

    invoke-virtual {v6, v1, v13}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/d0j/engine/vm/VMProcMemoryReader;->moduleBase(Ljava/lang/String;)J

    move-result-wide v0

    invoke-virtual {v5, v12, v0, v1}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V
    :try_end_6
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    move-object/from16 v16, v6

    move/from16 v17, v7

    goto/16 :goto_5

    .line 55
    :cond_6
    :try_start_7
    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_7
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_7 .. :try_end_7} :catch_5
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_4

    if-eqz v1, :cond_7

    .line 56
    :try_start_8
    invoke-static {}, Lcom/d0j/engine/vm/VMMemoryProvider;->ensureReader()V

    .line 57
    invoke-static {}, Lcom/d0j/engine/vm/VMMemoryProvider;->requireReader()V

    .line 58
    const-string v1, "limit"

    const/16 v12, 0x78

    invoke-virtual {v6, v1, v12}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Lcom/d0j/engine/vm/VMMemoryProvider;->readMaps(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_8
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_8 .. :try_end_8} :catch_1
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    move-object/from16 v16, v6

    move/from16 v17, v7

    goto/16 :goto_5

    .line 59
    :cond_7
    :try_start_9
    const-string v0, "readFloat"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_9
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_9 .. :try_end_9} :catch_5
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_4

    const-string v1, "value"

    const-wide/16 v13, 0x0

    const-string v15, "address"

    if-eqz v0, :cond_8

    .line 60
    :try_start_a
    invoke-static {}, Lcom/d0j/engine/vm/VMMemoryProvider;->ensureReader()V

    .line 61
    invoke-static {}, Lcom/d0j/engine/vm/VMMemoryProvider;->requireReader()V

    .line 62
    sget-object v0, Lcom/d0j/engine/vm/VMMemoryProvider;->reader:Lcom/d0j/engine/vm/VMProcMemoryReader;

    invoke-virtual {v6, v15, v13, v14}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v12

    invoke-virtual {v0, v12, v13}, Lcom/d0j/engine/vm/VMProcMemoryReader;->readFloat(J)F

    move-result v0

    float-to-double v12, v0

    invoke-virtual {v5, v1, v12, v13}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V
    :try_end_a
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_a .. :try_end_a} :catch_1
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_0

    move-object/from16 v16, v6

    move/from16 v17, v7

    goto/16 :goto_5

    .line 63
    :cond_8
    :try_start_b
    const-string v0, "readInt"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_b
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_b .. :try_end_b} :catch_5
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_4

    if-eqz v0, :cond_9

    .line 64
    :try_start_c
    invoke-static {}, Lcom/d0j/engine/vm/VMMemoryProvider;->ensureReader()V

    .line 65
    invoke-static {}, Lcom/d0j/engine/vm/VMMemoryProvider;->requireReader()V

    .line 66
    sget-object v0, Lcom/d0j/engine/vm/VMMemoryProvider;->reader:Lcom/d0j/engine/vm/VMProcMemoryReader;

    invoke-virtual {v6, v15, v13, v14}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v12

    invoke-virtual {v0, v12, v13}, Lcom/d0j/engine/vm/VMProcMemoryReader;->readInt(J)I

    move-result v0

    invoke-virtual {v5, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_c
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_c .. :try_end_c} :catch_1
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_0

    move-object/from16 v16, v6

    move/from16 v17, v7

    goto/16 :goto_5

    .line 67
    :cond_9
    :try_start_d
    const-string v0, "readPointer"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_d
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_d .. :try_end_d} :catch_5
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_4

    if-eqz v0, :cond_a

    .line 68
    :try_start_e
    invoke-static {}, Lcom/d0j/engine/vm/VMMemoryProvider;->ensureReader()V

    .line 69
    invoke-static {}, Lcom/d0j/engine/vm/VMMemoryProvider;->requireReader()V

    .line 70
    sget-object v0, Lcom/d0j/engine/vm/VMMemoryProvider;->reader:Lcom/d0j/engine/vm/VMProcMemoryReader;

    invoke-virtual {v6, v15, v13, v14}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v12

    invoke-virtual {v0, v12, v13}, Lcom/d0j/engine/vm/VMProcMemoryReader;->readPointer(J)J

    move-result-wide v12

    invoke-virtual {v5, v1, v12, v13}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V
    :try_end_e
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_e .. :try_end_e} :catch_1
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_0

    move-object/from16 v16, v6

    move/from16 v17, v7

    goto/16 :goto_5

    .line 71
    :cond_a
    :try_start_f
    const-string v0, "read"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_f
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_f .. :try_end_f} :catch_5
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_4

    const-string v11, "length"

    if-eqz v0, :cond_b

    .line 72
    :try_start_10
    invoke-static {}, Lcom/d0j/engine/vm/VMMemoryProvider;->ensureReader()V

    .line 73
    invoke-static {}, Lcom/d0j/engine/vm/VMMemoryProvider;->requireReader()V

    .line 74
    sget-object v0, Lcom/d0j/engine/vm/VMMemoryProvider;->reader:Lcom/d0j/engine/vm/VMProcMemoryReader;

    invoke-virtual {v6, v15, v13, v14}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v12

    invoke-virtual {v6, v11, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v12, v13, v1}, Lcom/d0j/engine/vm/VMProcMemoryReader;->read(JI)[B

    move-result-object v0

    .line 75
    .local v0, "bytes":[B
    const-string v1, "hex"

    invoke-static {v0}, Lcom/d0j/engine/vm/VMMemoryProvider;->hex([B)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5, v1, v11}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_10
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_10 .. :try_end_10} :catch_1
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_0

    .line 76
    .end local v0    # "bytes":[B
    move-object/from16 v16, v6

    move/from16 v17, v7

    goto/16 :goto_5

    :cond_b
    :try_start_11
    const-string v0, "window"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 77
    invoke-static {}, Lcom/d0j/engine/vm/VMMemoryProvider;->ensureReader()V

    .line 78
    invoke-static {}, Lcom/d0j/engine/vm/VMMemoryProvider;->requireReader()V

    .line 79
    sget-object v0, Lcom/d0j/engine/vm/VMMemoryProvider;->reader:Lcom/d0j/engine/vm/VMProcMemoryReader;

    invoke-virtual {v6, v12, v13, v14}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v12

    .line 80
    invoke-virtual {v6, v11, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v11

    const-string v14, "stride"

    const/4 v8, 0x4

    invoke-virtual {v6, v14, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v8

    .line 79
    invoke-virtual {v0, v12, v13, v11, v8}, Lcom/d0j/engine/vm/VMProcMemoryReader;->window(JII)Ljava/util/Map;

    move-result-object v0

    .line 81
    .local v0, "values":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Long;Ljava/lang/Float;>;"
    new-instance v8, Lorg/json/JSONArray;

    invoke-direct {v8}, Lorg/json/JSONArray;-><init>()V

    .line 82
    .local v8, "array":Lorg/json/JSONArray;
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_4
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_c

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/Map$Entry;

    .line 83
    .local v12, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Long;Ljava/lang/Float;>;"
    new-instance v13, Lorg/json/JSONObject;

    invoke-direct {v13}, Lorg/json/JSONObject;-><init>()V

    .line 84
    .local v13, "item":Lorg/json/JSONObject;
    invoke-interface {v12}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Long;
    :try_end_11
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_11 .. :try_end_11} :catch_5
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_4

    move-object/from16 v16, v6

    move/from16 v17, v7

    .end local v6    # "args":Landroid/os/Bundle;
    .end local v7    # "process":I
    .local v16, "args":Landroid/os/Bundle;
    .local v17, "process":I
    :try_start_12
    invoke-virtual {v14}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    invoke-virtual {v13, v15, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 85
    invoke-interface {v12}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    float-to-double v6, v6

    invoke-virtual {v13, v1, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 86
    invoke-virtual {v8, v13}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 87
    move-object/from16 v6, v16

    move/from16 v7, v17

    .end local v12    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Long;Ljava/lang/Float;>;"
    .end local v13    # "item":Lorg/json/JSONObject;
    goto :goto_4

    .line 88
    .end local v16    # "args":Landroid/os/Bundle;
    .end local v17    # "process":I
    .restart local v6    # "args":Landroid/os/Bundle;
    .restart local v7    # "process":I
    :cond_c
    move-object/from16 v16, v6

    move/from16 v17, v7

    .end local v6    # "args":Landroid/os/Bundle;
    .end local v7    # "process":I
    .restart local v16    # "args":Landroid/os/Bundle;
    .restart local v17    # "process":I
    const-string v1, "values"

    invoke-virtual {v8}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v1, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    .end local v0    # "values":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Long;Ljava/lang/Float;>;"
    .end local v8    # "array":Lorg/json/JSONArray;
    nop

    .line 95
    :goto_5
    const/4 v0, 0x1

    invoke-virtual {v5, v4, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .end local v9    # "op":Ljava/lang/String;
    goto/16 :goto_a

    .line 100
    :catch_2
    move-exception v0

    goto :goto_7

    .line 96
    :catch_3
    move-exception v0

    goto :goto_9

    .line 90
    .end local v16    # "args":Landroid/os/Bundle;
    .end local v17    # "process":I
    .restart local v6    # "args":Landroid/os/Bundle;
    .restart local v7    # "process":I
    .restart local v9    # "op":Ljava/lang/String;
    :cond_d
    move-object/from16 v16, v6

    move/from16 v17, v7

    .end local v6    # "args":Landroid/os/Bundle;
    .end local v7    # "process":I
    .restart local v16    # "args":Landroid/os/Bundle;
    .restart local v17    # "process":I
    const/4 v1, 0x0

    invoke-virtual {v5, v4, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 91
    const-string v0, "UNKNOWN_OP"

    invoke-virtual {v5, v3, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown memory op: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v2, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_12
    .catch Lcom/d0j/engine/vm/VMCore$VMException; {:try_start_12 .. :try_end_12} :catch_3
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_2

    .line 93
    return-object v5

    .line 100
    .end local v9    # "op":Ljava/lang/String;
    .end local v16    # "args":Landroid/os/Bundle;
    .end local v17    # "process":I
    .restart local v6    # "args":Landroid/os/Bundle;
    .restart local v7    # "process":I
    :catch_4
    move-exception v0

    goto :goto_6

    .line 96
    :catch_5
    move-exception v0

    goto :goto_8

    .line 100
    :catch_6
    move-exception v0

    move-object/from16 v10, p1

    :goto_6
    move-object/from16 v16, v6

    move/from16 v17, v7

    .line 101
    .end local v6    # "args":Landroid/os/Bundle;
    .end local v7    # "process":I
    .local v0, "e":Ljava/lang/Exception;
    .restart local v16    # "args":Landroid/os/Bundle;
    .restart local v17    # "process":I
    :goto_7
    const/4 v1, 0x0

    invoke-virtual {v5, v4, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 102
    const-string v1, "MEM_ERROR"

    invoke-virtual {v5, v3, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ": "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_b

    .line 96
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v16    # "args":Landroid/os/Bundle;
    .end local v17    # "process":I
    .restart local v6    # "args":Landroid/os/Bundle;
    .restart local v7    # "process":I
    :catch_7
    move-exception v0

    move-object/from16 v10, p1

    :goto_8
    move-object/from16 v16, v6

    move/from16 v17, v7

    .line 97
    .end local v6    # "args":Landroid/os/Bundle;
    .end local v7    # "process":I
    .local v0, "e":Lcom/d0j/engine/vm/VMCore$VMException;
    .restart local v16    # "args":Landroid/os/Bundle;
    .restart local v17    # "process":I
    :goto_9
    const/4 v1, 0x0

    invoke-virtual {v5, v4, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 98
    iget-object v1, v0, Lcom/d0j/engine/vm/VMCore$VMException;->code:Ljava/lang/String;

    invoke-virtual {v5, v3, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    invoke-virtual {v0}, Lcom/d0j/engine/vm/VMCore$VMException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    .end local v0    # "e":Lcom/d0j/engine/vm/VMCore$VMException;
    :goto_a
    nop

    .line 105
    :goto_b
    return-object v5
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;

    .line 218
    const/4 v0, 0x0

    return v0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;

    .line 214
    const/4 v0, 0x0

    return-object v0
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;

    .line 216
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()Z
    .locals 2

    .line 27
    invoke-virtual {p0}, Lcom/d0j/engine/vm/VMMemoryProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0}, Lcom/d0j/engine/vm/VMMemoryProvider;->processIndex()I

    move-result v1

    invoke-static {v0, v1}, Lcom/d0j/engine/vm/VMLifecycleMonitor;->install(Landroid/content/Context;I)V

    .line 28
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

    .line 212
    const/4 v0, 0x0

    return-object v0
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;

    .line 220
    const/4 v0, 0x0

    return v0
.end method
