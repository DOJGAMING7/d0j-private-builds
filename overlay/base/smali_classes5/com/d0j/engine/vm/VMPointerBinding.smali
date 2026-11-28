.class public final Lcom/d0j/engine/vm/VMPointerBinding;
.super Ljava/lang/Object;
.source "VMPointerBinding.java"


# static fields
.field public static final STATUS_MEASURED:Ljava/lang/String; = "MEASURED"

.field public static final STATUS_UNMEASURED:Ljava/lang/String; = "UNMEASURED"


# instance fields
.field public aimXOffset:Ljava/lang/Long;

.field public aimYOffset:Ljava/lang/Long;

.field public ballActiveOffset:Ljava/lang/Long;

.field public ballIdSource:Ljava/lang/String;

.field public ballStride:Ljava/lang/Long;

.field public ballXOffset:Ljava/lang/Long;

.field public ballYOffset:Ljava/lang/Long;

.field public ballsArrayOffset:Ljava/lang/Long;

.field public cueXOffset:Ljava/lang/Long;

.field public cueYOffset:Ljava/lang/Long;

.field public moduleName:Ljava/lang/String;

.field public packageName:Ljava/lang/String;

.field public pocketStride:Ljava/lang/Long;

.field public pocketXOffset:Ljava/lang/Long;

.field public pocketYOffset:Ljava/lang/Long;

.field public pocketsArrayOffset:Ljava/lang/Long;

.field public powerOffset:Ljava/lang/Long;

.field public status:Ljava/lang/String;

.field public turnOffset:Ljava/lang/Long;

.field public versionCode:I

.field public versionName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    const-string v0, "com.miniclip.eightballpool"

    iput-object v0, p0, Lcom/d0j/engine/vm/VMPointerBinding;->packageName:Ljava/lang/String;

    .line 14
    const-string v0, "56.34.0"

    iput-object v0, p0, Lcom/d0j/engine/vm/VMPointerBinding;->versionName:Ljava/lang/String;

    .line 15
    const/16 v0, 0xfe0

    iput v0, p0, Lcom/d0j/engine/vm/VMPointerBinding;->versionCode:I

    .line 16
    const-string v0, "UNMEASURED"

    iput-object v0, p0, Lcom/d0j/engine/vm/VMPointerBinding;->status:Ljava/lang/String;

    .line 17
    const-string v0, ""

    iput-object v0, p0, Lcom/d0j/engine/vm/VMPointerBinding;->moduleName:Ljava/lang/String;

    .line 18
    const-string v0, "UNMAPPED"

    iput-object v0, p0, Lcom/d0j/engine/vm/VMPointerBinding;->ballIdSource:Ljava/lang/String;

    return-void
.end method

.method public static fromJson(Lorg/json/JSONObject;)Lcom/d0j/engine/vm/VMPointerBinding;
    .locals 3
    .param p0, "value"    # Lorg/json/JSONObject;

    .line 87
    new-instance v0, Lcom/d0j/engine/vm/VMPointerBinding;

    invoke-direct {v0}, Lcom/d0j/engine/vm/VMPointerBinding;-><init>()V

    .line 88
    .local v0, "binding":Lcom/d0j/engine/vm/VMPointerBinding;
    const-string v1, "packageName"

    iget-object v2, v0, Lcom/d0j/engine/vm/VMPointerBinding;->packageName:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/d0j/engine/vm/VMPointerBinding;->packageName:Ljava/lang/String;

    .line 89
    const-string v1, "versionName"

    iget-object v2, v0, Lcom/d0j/engine/vm/VMPointerBinding;->versionName:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/d0j/engine/vm/VMPointerBinding;->versionName:Ljava/lang/String;

    .line 90
    const-string v1, "versionCode"

    iget v2, v0, Lcom/d0j/engine/vm/VMPointerBinding;->versionCode:I

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/d0j/engine/vm/VMPointerBinding;->versionCode:I

    .line 91
    const-string v1, "status"

    const-string v2, "UNMEASURED"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/d0j/engine/vm/VMPointerBinding;->status:Ljava/lang/String;

    .line 92
    const-string v1, "moduleName"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/d0j/engine/vm/VMPointerBinding;->moduleName:Ljava/lang/String;

    .line 93
    const-string v1, "ballIdSource"

    const-string v2, "UNMAPPED"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/d0j/engine/vm/VMPointerBinding;->ballIdSource:Ljava/lang/String;

    .line 94
    const-string v1, "cueXOffset"

    invoke-static {p0, v1}, Lcom/d0j/engine/vm/VMPointerBinding;->readNullable(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, v0, Lcom/d0j/engine/vm/VMPointerBinding;->cueXOffset:Ljava/lang/Long;

    .line 95
    const-string v1, "cueYOffset"

    invoke-static {p0, v1}, Lcom/d0j/engine/vm/VMPointerBinding;->readNullable(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, v0, Lcom/d0j/engine/vm/VMPointerBinding;->cueYOffset:Ljava/lang/Long;

    .line 96
    const-string v1, "ballsArrayOffset"

    invoke-static {p0, v1}, Lcom/d0j/engine/vm/VMPointerBinding;->readNullable(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, v0, Lcom/d0j/engine/vm/VMPointerBinding;->ballsArrayOffset:Ljava/lang/Long;

    .line 97
    const-string v1, "ballStride"

    invoke-static {p0, v1}, Lcom/d0j/engine/vm/VMPointerBinding;->readNullable(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, v0, Lcom/d0j/engine/vm/VMPointerBinding;->ballStride:Ljava/lang/Long;

    .line 98
    const-string v1, "ballXOffset"

    invoke-static {p0, v1}, Lcom/d0j/engine/vm/VMPointerBinding;->readNullable(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, v0, Lcom/d0j/engine/vm/VMPointerBinding;->ballXOffset:Ljava/lang/Long;

    .line 99
    const-string v1, "ballYOffset"

    invoke-static {p0, v1}, Lcom/d0j/engine/vm/VMPointerBinding;->readNullable(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, v0, Lcom/d0j/engine/vm/VMPointerBinding;->ballYOffset:Ljava/lang/Long;

    .line 100
    const-string v1, "ballActiveOffset"

    invoke-static {p0, v1}, Lcom/d0j/engine/vm/VMPointerBinding;->readNullable(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, v0, Lcom/d0j/engine/vm/VMPointerBinding;->ballActiveOffset:Ljava/lang/Long;

    .line 101
    const-string v1, "pocketsArrayOffset"

    invoke-static {p0, v1}, Lcom/d0j/engine/vm/VMPointerBinding;->readNullable(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, v0, Lcom/d0j/engine/vm/VMPointerBinding;->pocketsArrayOffset:Ljava/lang/Long;

    .line 102
    const-string v1, "pocketStride"

    invoke-static {p0, v1}, Lcom/d0j/engine/vm/VMPointerBinding;->readNullable(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, v0, Lcom/d0j/engine/vm/VMPointerBinding;->pocketStride:Ljava/lang/Long;

    .line 103
    const-string v1, "pocketXOffset"

    invoke-static {p0, v1}, Lcom/d0j/engine/vm/VMPointerBinding;->readNullable(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, v0, Lcom/d0j/engine/vm/VMPointerBinding;->pocketXOffset:Ljava/lang/Long;

    .line 104
    const-string v1, "pocketYOffset"

    invoke-static {p0, v1}, Lcom/d0j/engine/vm/VMPointerBinding;->readNullable(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, v0, Lcom/d0j/engine/vm/VMPointerBinding;->pocketYOffset:Ljava/lang/Long;

    .line 105
    const-string v1, "turnOffset"

    invoke-static {p0, v1}, Lcom/d0j/engine/vm/VMPointerBinding;->readNullable(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, v0, Lcom/d0j/engine/vm/VMPointerBinding;->turnOffset:Ljava/lang/Long;

    .line 106
    const-string v1, "powerOffset"

    invoke-static {p0, v1}, Lcom/d0j/engine/vm/VMPointerBinding;->readNullable(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, v0, Lcom/d0j/engine/vm/VMPointerBinding;->powerOffset:Ljava/lang/Long;

    .line 107
    const-string v1, "aimXOffset"

    invoke-static {p0, v1}, Lcom/d0j/engine/vm/VMPointerBinding;->readNullable(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, v0, Lcom/d0j/engine/vm/VMPointerBinding;->aimXOffset:Ljava/lang/Long;

    .line 108
    const-string v1, "aimYOffset"

    invoke-static {p0, v1}, Lcom/d0j/engine/vm/VMPointerBinding;->readNullable(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, v0, Lcom/d0j/engine/vm/VMPointerBinding;->aimYOffset:Ljava/lang/Long;

    .line 109
    return-object v0
.end method

.method private static putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Long;)V
    .locals 2
    .param p0, "value"    # Lorg/json/JSONObject;
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "number"    # Ljava/lang/Long;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 113
    if-nez p2, :cond_0

    sget-object v0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    .line 114
    :cond_0
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p0, p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 115
    :goto_0
    return-void
.end method

.method private static readNullable(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Long;
    .locals 3
    .param p0, "value"    # Lorg/json/JSONObject;
    .param p1, "key"    # Ljava/lang/String;

    .line 118
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 119
    .local v0, "raw":Ljava/lang/Object;
    if-eqz v0, :cond_1

    sget-object v1, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    if-eq v0, v1, :cond_1

    instance-of v1, v0, Ljava/lang/Number;

    if-nez v1, :cond_0

    goto :goto_0

    .line 120
    :cond_0
    move-object v1, v0

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    return-object v1

    .line 119
    :cond_1
    :goto_0
    const/4 v1, 0x0

    return-object v1
.end method

.method public static unmeasured(Ljava/lang/String;I)Lcom/d0j/engine/vm/VMPointerBinding;
    .locals 2
    .param p0, "versionName"    # Ljava/lang/String;
    .param p1, "versionCode"    # I

    .line 52
    new-instance v0, Lcom/d0j/engine/vm/VMPointerBinding;

    invoke-direct {v0}, Lcom/d0j/engine/vm/VMPointerBinding;-><init>()V

    .line 53
    .local v0, "value":Lcom/d0j/engine/vm/VMPointerBinding;
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    iput-object p0, v0, Lcom/d0j/engine/vm/VMPointerBinding;->versionName:Ljava/lang/String;

    .line 54
    :cond_0
    iput p1, v0, Lcom/d0j/engine/vm/VMPointerBinding;->versionCode:I

    .line 55
    const-string v1, "UNMEASURED"

    iput-object v1, v0, Lcom/d0j/engine/vm/VMPointerBinding;->status:Ljava/lang/String;

    .line 56
    return-object v0
.end method


# virtual methods
.method public isUsable()Z
    .locals 2

    .line 37
    const-string v0, "MEASURED"

    iget-object v1, p0, Lcom/d0j/engine/vm/VMPointerBinding;->status:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d0j/engine/vm/VMPointerBinding;->cueXOffset:Ljava/lang/Long;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d0j/engine/vm/VMPointerBinding;->cueYOffset:Ljava/lang/Long;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d0j/engine/vm/VMPointerBinding;->ballsArrayOffset:Ljava/lang/Long;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d0j/engine/vm/VMPointerBinding;->ballStride:Ljava/lang/Long;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d0j/engine/vm/VMPointerBinding;->ballXOffset:Ljava/lang/Long;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d0j/engine/vm/VMPointerBinding;->ballYOffset:Ljava/lang/Long;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public toJson()Lorg/json/JSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 60
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 61
    .local v0, "value":Lorg/json/JSONObject;
    const-string v1, "packageName"

    iget-object v2, p0, Lcom/d0j/engine/vm/VMPointerBinding;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 62
    const-string v1, "versionName"

    iget-object v2, p0, Lcom/d0j/engine/vm/VMPointerBinding;->versionName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 63
    const-string v1, "versionCode"

    iget v2, p0, Lcom/d0j/engine/vm/VMPointerBinding;->versionCode:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 64
    const-string v1, "status"

    iget-object v2, p0, Lcom/d0j/engine/vm/VMPointerBinding;->status:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 65
    const-string v1, "moduleName"

    iget-object v2, p0, Lcom/d0j/engine/vm/VMPointerBinding;->moduleName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 66
    const-string v1, "ballIdSource"

    iget-object v2, p0, Lcom/d0j/engine/vm/VMPointerBinding;->ballIdSource:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 67
    const-string v1, "usable"

    invoke-virtual {p0}, Lcom/d0j/engine/vm/VMPointerBinding;->isUsable()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 68
    const-string v1, "cueXOffset"

    iget-object v2, p0, Lcom/d0j/engine/vm/VMPointerBinding;->cueXOffset:Ljava/lang/Long;

    invoke-static {v0, v1, v2}, Lcom/d0j/engine/vm/VMPointerBinding;->putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Long;)V

    .line 69
    const-string v1, "cueYOffset"

    iget-object v2, p0, Lcom/d0j/engine/vm/VMPointerBinding;->cueYOffset:Ljava/lang/Long;

    invoke-static {v0, v1, v2}, Lcom/d0j/engine/vm/VMPointerBinding;->putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Long;)V

    .line 70
    const-string v1, "ballsArrayOffset"

    iget-object v2, p0, Lcom/d0j/engine/vm/VMPointerBinding;->ballsArrayOffset:Ljava/lang/Long;

    invoke-static {v0, v1, v2}, Lcom/d0j/engine/vm/VMPointerBinding;->putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Long;)V

    .line 71
    const-string v1, "ballStride"

    iget-object v2, p0, Lcom/d0j/engine/vm/VMPointerBinding;->ballStride:Ljava/lang/Long;

    invoke-static {v0, v1, v2}, Lcom/d0j/engine/vm/VMPointerBinding;->putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Long;)V

    .line 72
    const-string v1, "ballXOffset"

    iget-object v2, p0, Lcom/d0j/engine/vm/VMPointerBinding;->ballXOffset:Ljava/lang/Long;

    invoke-static {v0, v1, v2}, Lcom/d0j/engine/vm/VMPointerBinding;->putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Long;)V

    .line 73
    const-string v1, "ballYOffset"

    iget-object v2, p0, Lcom/d0j/engine/vm/VMPointerBinding;->ballYOffset:Ljava/lang/Long;

    invoke-static {v0, v1, v2}, Lcom/d0j/engine/vm/VMPointerBinding;->putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Long;)V

    .line 74
    const-string v1, "ballActiveOffset"

    iget-object v2, p0, Lcom/d0j/engine/vm/VMPointerBinding;->ballActiveOffset:Ljava/lang/Long;

    invoke-static {v0, v1, v2}, Lcom/d0j/engine/vm/VMPointerBinding;->putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Long;)V

    .line 75
    const-string v1, "pocketsArrayOffset"

    iget-object v2, p0, Lcom/d0j/engine/vm/VMPointerBinding;->pocketsArrayOffset:Ljava/lang/Long;

    invoke-static {v0, v1, v2}, Lcom/d0j/engine/vm/VMPointerBinding;->putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Long;)V

    .line 76
    const-string v1, "pocketStride"

    iget-object v2, p0, Lcom/d0j/engine/vm/VMPointerBinding;->pocketStride:Ljava/lang/Long;

    invoke-static {v0, v1, v2}, Lcom/d0j/engine/vm/VMPointerBinding;->putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Long;)V

    .line 77
    const-string v1, "pocketXOffset"

    iget-object v2, p0, Lcom/d0j/engine/vm/VMPointerBinding;->pocketXOffset:Ljava/lang/Long;

    invoke-static {v0, v1, v2}, Lcom/d0j/engine/vm/VMPointerBinding;->putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Long;)V

    .line 78
    const-string v1, "pocketYOffset"

    iget-object v2, p0, Lcom/d0j/engine/vm/VMPointerBinding;->pocketYOffset:Ljava/lang/Long;

    invoke-static {v0, v1, v2}, Lcom/d0j/engine/vm/VMPointerBinding;->putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Long;)V

    .line 79
    const-string v1, "turnOffset"

    iget-object v2, p0, Lcom/d0j/engine/vm/VMPointerBinding;->turnOffset:Ljava/lang/Long;

    invoke-static {v0, v1, v2}, Lcom/d0j/engine/vm/VMPointerBinding;->putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Long;)V

    .line 80
    const-string v1, "powerOffset"

    iget-object v2, p0, Lcom/d0j/engine/vm/VMPointerBinding;->powerOffset:Ljava/lang/Long;

    invoke-static {v0, v1, v2}, Lcom/d0j/engine/vm/VMPointerBinding;->putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Long;)V

    .line 81
    const-string v1, "aimXOffset"

    iget-object v2, p0, Lcom/d0j/engine/vm/VMPointerBinding;->aimXOffset:Ljava/lang/Long;

    invoke-static {v0, v1, v2}, Lcom/d0j/engine/vm/VMPointerBinding;->putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Long;)V

    .line 82
    const-string v1, "aimYOffset"

    iget-object v2, p0, Lcom/d0j/engine/vm/VMPointerBinding;->aimYOffset:Ljava/lang/Long;

    invoke-static {v0, v1, v2}, Lcom/d0j/engine/vm/VMPointerBinding;->putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Long;)V

    .line 83
    return-object v0
.end method

.method public unusableReason()Ljava/lang/String;
    .locals 2

    .line 44
    const-string v0, "MEASURED"

    iget-object v1, p0, Lcom/d0j/engine/vm/VMPointerBinding;->status:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "BINDINGS_UNMEASURED"

    return-object v0

    .line 45
    :cond_0
    iget-object v0, p0, Lcom/d0j/engine/vm/VMPointerBinding;->cueXOffset:Ljava/lang/Long;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/d0j/engine/vm/VMPointerBinding;->cueYOffset:Ljava/lang/Long;

    if-nez v0, :cond_1

    goto :goto_2

    .line 46
    :cond_1
    iget-object v0, p0, Lcom/d0j/engine/vm/VMPointerBinding;->ballsArrayOffset:Ljava/lang/Long;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/d0j/engine/vm/VMPointerBinding;->ballStride:Ljava/lang/Long;

    if-nez v0, :cond_2

    goto :goto_1

    .line 47
    :cond_2
    iget-object v0, p0, Lcom/d0j/engine/vm/VMPointerBinding;->ballXOffset:Ljava/lang/Long;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/d0j/engine/vm/VMPointerBinding;->ballYOffset:Ljava/lang/Long;

    if-nez v0, :cond_3

    goto :goto_0

    .line 48
    :cond_3
    const-string v0, ""

    return-object v0

    .line 47
    :cond_4
    :goto_0
    const-string v0, "BALL_COORDS_MISSING"

    return-object v0

    .line 46
    :cond_5
    :goto_1
    const-string v0, "BALL_ARRAY_MISSING"

    return-object v0

    .line 45
    :cond_6
    :goto_2
    const-string v0, "CUE_OFFSETS_MISSING"

    return-object v0
.end method
