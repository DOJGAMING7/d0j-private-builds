.class public final Lcom/d0j/engine/vm/VMRegisteredApp;
.super Ljava/lang/Object;
.source "VMRegisteredApp.java"


# instance fields
.field public final activities:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public apkPath:Ljava/lang/String;

.field public label:Ljava/lang/String;

.field public launchActivity:Ljava/lang/String;

.field public nativeLibraryDir:Ljava/lang/String;

.field public packageName:Ljava/lang/String;

.field public processIndex:I

.field public final splitApkPaths:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public versionCode:J

.field public versionName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    const-string v0, ""

    iput-object v0, p0, Lcom/d0j/engine/vm/VMRegisteredApp;->packageName:Ljava/lang/String;

    .line 12
    iput-object v0, p0, Lcom/d0j/engine/vm/VMRegisteredApp;->label:Ljava/lang/String;

    .line 13
    iput-object v0, p0, Lcom/d0j/engine/vm/VMRegisteredApp;->apkPath:Ljava/lang/String;

    .line 14
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/d0j/engine/vm/VMRegisteredApp;->splitApkPaths:Ljava/util/List;

    .line 15
    iput-object v0, p0, Lcom/d0j/engine/vm/VMRegisteredApp;->nativeLibraryDir:Ljava/lang/String;

    .line 16
    iput-object v0, p0, Lcom/d0j/engine/vm/VMRegisteredApp;->versionName:Ljava/lang/String;

    .line 17
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/d0j/engine/vm/VMRegisteredApp;->versionCode:J

    .line 18
    const/4 v1, 0x0

    iput v1, p0, Lcom/d0j/engine/vm/VMRegisteredApp;->processIndex:I

    .line 19
    iput-object v0, p0, Lcom/d0j/engine/vm/VMRegisteredApp;->launchActivity:Ljava/lang/String;

    .line 20
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/d0j/engine/vm/VMRegisteredApp;->activities:Ljava/util/List;

    return-void
.end method

.method public static fromJson(Lorg/json/JSONObject;)Lcom/d0j/engine/vm/VMRegisteredApp;
    .locals 7
    .param p0, "value"    # Lorg/json/JSONObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 49
    new-instance v0, Lcom/d0j/engine/vm/VMRegisteredApp;

    invoke-direct {v0}, Lcom/d0j/engine/vm/VMRegisteredApp;-><init>()V

    .line 50
    .local v0, "entry":Lcom/d0j/engine/vm/VMRegisteredApp;
    const-string v1, "packageName"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/d0j/engine/vm/VMRegisteredApp;->packageName:Ljava/lang/String;

    .line 51
    const-string v1, "label"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/d0j/engine/vm/VMRegisteredApp;->label:Ljava/lang/String;

    .line 52
    const-string v1, "apkPath"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/d0j/engine/vm/VMRegisteredApp;->apkPath:Ljava/lang/String;

    .line 53
    const-string v1, "nativeLibraryDir"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/d0j/engine/vm/VMRegisteredApp;->nativeLibraryDir:Ljava/lang/String;

    .line 54
    const-string v1, "splitApkPaths"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 55
    .local v1, "splits":Lorg/json/JSONArray;
    if-eqz v1, :cond_0

    .line 56
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_0

    iget-object v4, v0, Lcom/d0j/engine/vm/VMRegisteredApp;->splitApkPaths:Ljava/util/List;

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 58
    .end local v3    # "i":I
    :cond_0
    const-string v3, "versionName"

    invoke-virtual {p0, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/d0j/engine/vm/VMRegisteredApp;->versionName:Ljava/lang/String;

    .line 59
    const-string v3, "versionCode"

    const-wide/16 v4, 0x0

    invoke-virtual {p0, v3, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    iput-wide v3, v0, Lcom/d0j/engine/vm/VMRegisteredApp;->versionCode:J

    .line 60
    const-string v3, "processIndex"

    const/4 v4, 0x0

    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, v0, Lcom/d0j/engine/vm/VMRegisteredApp;->processIndex:I

    .line 61
    const-string v3, "launchActivity"

    invoke-virtual {p0, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/d0j/engine/vm/VMRegisteredApp;->launchActivity:Ljava/lang/String;

    .line 62
    const-string v3, "activities"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 63
    .local v3, "array":Lorg/json/JSONArray;
    if-eqz v3, :cond_1

    .line 64
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_1

    iget-object v5, v0, Lcom/d0j/engine/vm/VMRegisteredApp;->activities:Ljava/util/List;

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 66
    .end local v4    # "i":I
    :cond_1
    return-object v0
.end method


# virtual methods
.method public apkClassPath()Ljava/lang/String;
    .locals 4

    .line 40
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/d0j/engine/vm/VMRegisteredApp;->apkPath:Ljava/lang/String;

    if-nez v1, :cond_0

    const-string v1, ""

    :cond_0
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 41
    .local v0, "builder":Ljava/lang/StringBuilder;
    iget-object v1, p0, Lcom/d0j/engine/vm/VMRegisteredApp;->splitApkPaths:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 42
    .local v2, "split":Ljava/lang/String;
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    .line 43
    :cond_2
    const/16 v3, 0x3a

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 44
    .end local v2    # "split":Ljava/lang/String;
    goto :goto_0

    .line 45
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public toJson()Lorg/json/JSONObject;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 23
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 24
    .local v0, "value":Lorg/json/JSONObject;
    const-string v1, "packageName"

    iget-object v2, p0, Lcom/d0j/engine/vm/VMRegisteredApp;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 25
    const-string v1, "label"

    iget-object v2, p0, Lcom/d0j/engine/vm/VMRegisteredApp;->label:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 26
    const-string v1, "apkPath"

    iget-object v2, p0, Lcom/d0j/engine/vm/VMRegisteredApp;->apkPath:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 27
    new-instance v1, Lorg/json/JSONArray;

    iget-object v2, p0, Lcom/d0j/engine/vm/VMRegisteredApp;->splitApkPaths:Ljava/util/List;

    invoke-direct {v1, v2}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    const-string v2, "splitApkPaths"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 28
    const-string v1, "nativeLibraryDir"

    iget-object v2, p0, Lcom/d0j/engine/vm/VMRegisteredApp;->nativeLibraryDir:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 29
    const-string v1, "versionName"

    iget-object v2, p0, Lcom/d0j/engine/vm/VMRegisteredApp;->versionName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 30
    const-string v1, "versionCode"

    iget-wide v2, p0, Lcom/d0j/engine/vm/VMRegisteredApp;->versionCode:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 31
    const-string v1, "processIndex"

    iget v2, p0, Lcom/d0j/engine/vm/VMRegisteredApp;->processIndex:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 32
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ":p"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/d0j/engine/vm/VMRegisteredApp;->processIndex:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "process"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 33
    const-string v1, "launchActivity"

    iget-object v2, p0, Lcom/d0j/engine/vm/VMRegisteredApp;->launchActivity:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 34
    new-instance v1, Lorg/json/JSONArray;

    iget-object v2, p0, Lcom/d0j/engine/vm/VMRegisteredApp;->activities:Ljava/util/List;

    invoke-direct {v1, v2}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    const-string v2, "activities"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 35
    return-object v0
.end method
