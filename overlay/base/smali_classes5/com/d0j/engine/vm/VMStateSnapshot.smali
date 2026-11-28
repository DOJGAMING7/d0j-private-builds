.class public final Lcom/d0j/engine/vm/VMStateSnapshot;
.super Ljava/lang/Object;
.source "VMStateSnapshot.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;,
        Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;
    }
.end annotation


# instance fields
.field public aimX:D

.field public aimY:D

.field public final balls:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;",
            ">;"
        }
    .end annotation
.end field

.field public build:Ljava/lang/String;

.field public capturedAt:J

.field public confidence:D

.field public cueX:D

.field public cueY:D

.field public packageName:Ljava/lang/String;

.field public phase:Ljava/lang/String;

.field public final pockets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;",
            ">;"
        }
    .end annotation
.end field

.field public power:D

.field public source:Ljava/lang/String;

.field public turn:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$smfinite(D)D
    .locals 0

    invoke-static {p0, p1}, Lcom/d0j/engine/vm/VMStateSnapshot;->finite(D)D

    move-result-wide p0

    return-wide p0
.end method

.method public constructor <init>()V
    .locals 2

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    const-string v0, "com.miniclip.eightballpool"

    iput-object v0, p0, Lcom/d0j/engine/vm/VMStateSnapshot;->packageName:Ljava/lang/String;

    .line 12
    const-string v0, "56.34.0"

    iput-object v0, p0, Lcom/d0j/engine/vm/VMStateSnapshot;->build:Ljava/lang/String;

    .line 13
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/d0j/engine/vm/VMStateSnapshot;->capturedAt:J

    .line 16
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/d0j/engine/vm/VMStateSnapshot;->balls:Ljava/util/List;

    .line 17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/d0j/engine/vm/VMStateSnapshot;->pockets:Ljava/util/List;

    .line 18
    const-string v0, ""

    iput-object v0, p0, Lcom/d0j/engine/vm/VMStateSnapshot;->turn:Ljava/lang/String;

    .line 22
    iput-object v0, p0, Lcom/d0j/engine/vm/VMStateSnapshot;->phase:Ljava/lang/String;

    .line 23
    const-string v0, "unknown"

    iput-object v0, p0, Lcom/d0j/engine/vm/VMStateSnapshot;->source:Ljava/lang/String;

    return-void
.end method

.method private static finite(D)D
    .locals 2
    .param p0, "value"    # D

    .line 134
    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0, p1}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move-wide v0, p0

    goto :goto_1

    :cond_1
    :goto_0
    const-wide/16 v0, 0x0

    :goto_1
    return-wide v0
.end method

.method public static fromJson(Lorg/json/JSONObject;)Lcom/d0j/engine/vm/VMStateSnapshot;
    .locals 9
    .param p0, "value"    # Lorg/json/JSONObject;

    .line 105
    new-instance v0, Lcom/d0j/engine/vm/VMStateSnapshot;

    invoke-direct {v0}, Lcom/d0j/engine/vm/VMStateSnapshot;-><init>()V

    .line 106
    .local v0, "snapshot":Lcom/d0j/engine/vm/VMStateSnapshot;
    const-string v1, "packageName"

    iget-object v2, v0, Lcom/d0j/engine/vm/VMStateSnapshot;->packageName:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/d0j/engine/vm/VMStateSnapshot;->packageName:Ljava/lang/String;

    .line 107
    const-string v1, "build"

    iget-object v2, v0, Lcom/d0j/engine/vm/VMStateSnapshot;->build:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/d0j/engine/vm/VMStateSnapshot;->build:Ljava/lang/String;

    .line 108
    const-string v1, "capturedAt"

    iget-wide v2, v0, Lcom/d0j/engine/vm/VMStateSnapshot;->capturedAt:J

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/d0j/engine/vm/VMStateSnapshot;->capturedAt:J

    .line 109
    const-string v1, "cueX"

    const-wide/16 v2, 0x0

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    iput-wide v4, v0, Lcom/d0j/engine/vm/VMStateSnapshot;->cueX:D

    .line 110
    const-string v1, "cueY"

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    iput-wide v4, v0, Lcom/d0j/engine/vm/VMStateSnapshot;->cueY:D

    .line 111
    const-string v1, "balls"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 112
    .local v1, "ballArray":Lorg/json/JSONArray;
    if-eqz v1, :cond_0

    .line 113
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_0

    .line 114
    iget-object v5, v0, Lcom/d0j/engine/vm/VMStateSnapshot;->balls:Ljava/util/List;

    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    invoke-static {v6}, Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;->fromJson(Lorg/json/JSONObject;)Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 113
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 117
    .end local v4    # "i":I
    :cond_0
    const-string v4, "pockets"

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 118
    .local v4, "pocketArray":Lorg/json/JSONArray;
    if-eqz v4, :cond_1

    .line 119
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_1
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_1

    .line 120
    iget-object v6, v0, Lcom/d0j/engine/vm/VMStateSnapshot;->pockets:Ljava/util/List;

    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    invoke-static {v7}, Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;->fromJson(Lorg/json/JSONObject;)Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 119
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 123
    .end local v5    # "i":I
    :cond_1
    const-string v5, "turn"

    const-string v6, ""

    invoke-virtual {p0, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v0, Lcom/d0j/engine/vm/VMStateSnapshot;->turn:Ljava/lang/String;

    .line 124
    const-string v5, "power"

    invoke-virtual {p0, v5, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    iput-wide v7, v0, Lcom/d0j/engine/vm/VMStateSnapshot;->power:D

    .line 125
    const-string v5, "aimX"

    invoke-virtual {p0, v5, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    iput-wide v7, v0, Lcom/d0j/engine/vm/VMStateSnapshot;->aimX:D

    .line 126
    const-string v5, "aimY"

    invoke-virtual {p0, v5, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    iput-wide v7, v0, Lcom/d0j/engine/vm/VMStateSnapshot;->aimY:D

    .line 127
    const-string v5, "phase"

    invoke-virtual {p0, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v0, Lcom/d0j/engine/vm/VMStateSnapshot;->phase:Ljava/lang/String;

    .line 128
    const-string v5, "source"

    const-string v6, "unknown"

    invoke-virtual {p0, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v0, Lcom/d0j/engine/vm/VMStateSnapshot;->source:Ljava/lang/String;

    .line 129
    const-string v5, "confidence"

    invoke-virtual {p0, v5, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    iput-wide v2, v0, Lcom/d0j/engine/vm/VMStateSnapshot;->confidence:D

    .line 130
    return-object v0
.end method


# virtual methods
.method public isComplete()Z
    .locals 5

    .line 77
    iget-wide v0, p0, Lcom/d0j/engine/vm/VMStateSnapshot;->cueX:D

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-lez v4, :cond_0

    iget-wide v0, p0, Lcom/d0j/engine/vm/VMStateSnapshot;->cueY:D

    cmpl-double v4, v0, v2

    if-lez v4, :cond_0

    iget-object v0, p0, Lcom/d0j/engine/vm/VMStateSnapshot;->balls:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/d0j/engine/vm/VMStateSnapshot;->pockets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public toJson()Lorg/json/JSONObject;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 81
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 82
    .local v0, "value":Lorg/json/JSONObject;
    const-string v1, "packageName"

    iget-object v2, p0, Lcom/d0j/engine/vm/VMStateSnapshot;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 83
    const-string v1, "build"

    iget-object v2, p0, Lcom/d0j/engine/vm/VMStateSnapshot;->build:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 84
    const-string v1, "capturedAt"

    iget-wide v2, p0, Lcom/d0j/engine/vm/VMStateSnapshot;->capturedAt:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 85
    iget-wide v1, p0, Lcom/d0j/engine/vm/VMStateSnapshot;->cueX:D

    invoke-static {v1, v2}, Lcom/d0j/engine/vm/VMStateSnapshot;->finite(D)D

    move-result-wide v1

    const-string v3, "cueX"

    invoke-virtual {v0, v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 86
    iget-wide v1, p0, Lcom/d0j/engine/vm/VMStateSnapshot;->cueY:D

    invoke-static {v1, v2}, Lcom/d0j/engine/vm/VMStateSnapshot;->finite(D)D

    move-result-wide v1

    const-string v3, "cueY"

    invoke-virtual {v0, v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 87
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 88
    .local v1, "ballArray":Lorg/json/JSONArray;
    iget-object v2, p0, Lcom/d0j/engine/vm/VMStateSnapshot;->balls:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;

    .local v3, "ball":Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;
    invoke-virtual {v3}, Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;->toJson()Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 89
    .end local v3    # "ball":Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;
    :cond_0
    const-string v2, "balls"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 90
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 91
    .local v2, "pocketArray":Lorg/json/JSONArray;
    iget-object v3, p0, Lcom/d0j/engine/vm/VMStateSnapshot;->pockets:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;

    .local v4, "pocket":Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;
    invoke-virtual {v4}, Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;->toJson()Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_1

    .line 92
    .end local v4    # "pocket":Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;
    :cond_1
    const-string v3, "pockets"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 93
    const-string v3, "turn"

    iget-object v4, p0, Lcom/d0j/engine/vm/VMStateSnapshot;->turn:Ljava/lang/String;

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 94
    iget-wide v3, p0, Lcom/d0j/engine/vm/VMStateSnapshot;->power:D

    invoke-static {v3, v4}, Lcom/d0j/engine/vm/VMStateSnapshot;->finite(D)D

    move-result-wide v3

    const-string v5, "power"

    invoke-virtual {v0, v5, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 95
    iget-wide v3, p0, Lcom/d0j/engine/vm/VMStateSnapshot;->aimX:D

    invoke-static {v3, v4}, Lcom/d0j/engine/vm/VMStateSnapshot;->finite(D)D

    move-result-wide v3

    const-string v5, "aimX"

    invoke-virtual {v0, v5, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 96
    iget-wide v3, p0, Lcom/d0j/engine/vm/VMStateSnapshot;->aimY:D

    invoke-static {v3, v4}, Lcom/d0j/engine/vm/VMStateSnapshot;->finite(D)D

    move-result-wide v3

    const-string v5, "aimY"

    invoke-virtual {v0, v5, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 97
    const-string v3, "phase"

    iget-object v4, p0, Lcom/d0j/engine/vm/VMStateSnapshot;->phase:Ljava/lang/String;

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 98
    const-string v3, "source"

    iget-object v4, p0, Lcom/d0j/engine/vm/VMStateSnapshot;->source:Ljava/lang/String;

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 99
    iget-wide v3, p0, Lcom/d0j/engine/vm/VMStateSnapshot;->confidence:D

    invoke-static {v3, v4}, Lcom/d0j/engine/vm/VMStateSnapshot;->finite(D)D

    move-result-wide v3

    const-string v5, "confidence"

    invoke-virtual {v0, v5, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 100
    const-string v3, "complete"

    invoke-virtual {p0}, Lcom/d0j/engine/vm/VMStateSnapshot;->isComplete()Z

    move-result v4

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 101
    return-object v0
.end method
