.class public final Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;
.super Ljava/lang/Object;
.source "VMStateSnapshot.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d0j/engine/vm/VMStateSnapshot;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "VMPocket"
.end annotation


# instance fields
.field public id:Ljava/lang/String;

.field public r:D

.field public x:D

.field public y:D


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    const-string v0, ""

    iput-object v0, p0, Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;->id:Ljava/lang/String;

    return-void
.end method

.method public static fromJson(Lorg/json/JSONObject;)Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;
    .locals 6
    .param p0, "value"    # Lorg/json/JSONObject;

    .line 67
    new-instance v0, Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;

    invoke-direct {v0}, Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;-><init>()V

    .line 68
    .local v0, "pocket":Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;
    const-string v1, "id"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;->id:Ljava/lang/String;

    .line 69
    const-string v1, "x"

    const-wide/16 v2, 0x0

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    iput-wide v4, v0, Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;->x:D

    .line 70
    const-string v1, "y"

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    iput-wide v4, v0, Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;->y:D

    .line 71
    const-string v1, "r"

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v1

    iput-wide v1, v0, Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;->r:D

    .line 72
    return-object v0
.end method


# virtual methods
.method public toJson()Lorg/json/JSONObject;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 58
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 59
    .local v0, "value":Lorg/json/JSONObject;
    const-string v1, "id"

    iget-object v2, p0, Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 60
    iget-wide v1, p0, Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;->x:D

    invoke-static {v1, v2}, Lcom/d0j/engine/vm/VMStateSnapshot;->-$$Nest$smfinite(D)D

    move-result-wide v1

    const-string v3, "x"

    invoke-virtual {v0, v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 61
    iget-wide v1, p0, Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;->y:D

    invoke-static {v1, v2}, Lcom/d0j/engine/vm/VMStateSnapshot;->-$$Nest$smfinite(D)D

    move-result-wide v1

    const-string v3, "y"

    invoke-virtual {v0, v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 62
    iget-wide v1, p0, Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;->r:D

    invoke-static {v1, v2}, Lcom/d0j/engine/vm/VMStateSnapshot;->-$$Nest$smfinite(D)D

    move-result-wide v1

    const-string v3, "r"

    invoke-virtual {v0, v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 63
    return-object v0
.end method
