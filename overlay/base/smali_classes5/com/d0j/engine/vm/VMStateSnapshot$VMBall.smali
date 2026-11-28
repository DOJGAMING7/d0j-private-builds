.class public final Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;
.super Ljava/lang/Object;
.source "VMStateSnapshot.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d0j/engine/vm/VMStateSnapshot;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "VMBall"
.end annotation


# instance fields
.field public active:Z

.field public id:Ljava/lang/String;

.field public x:D

.field public y:D


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    const-string v0, ""

    iput-object v0, p0, Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;->id:Ljava/lang/String;

    .line 30
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;->active:Z

    return-void
.end method

.method public static fromJson(Lorg/json/JSONObject;)Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;
    .locals 6
    .param p0, "value"    # Lorg/json/JSONObject;

    .line 42
    new-instance v0, Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;

    invoke-direct {v0}, Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;-><init>()V

    .line 43
    .local v0, "ball":Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;
    const-string v1, "id"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;->id:Ljava/lang/String;

    .line 44
    const-string v1, "x"

    const-wide/16 v2, 0x0

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    iput-wide v4, v0, Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;->x:D

    .line 45
    const-string v1, "y"

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v1

    iput-wide v1, v0, Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;->y:D

    .line 46
    const-string v1, "active"

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;->active:Z

    .line 47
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

    .line 33
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 34
    .local v0, "value":Lorg/json/JSONObject;
    const-string v1, "id"

    iget-object v2, p0, Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 35
    iget-wide v1, p0, Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;->x:D

    invoke-static {v1, v2}, Lcom/d0j/engine/vm/VMStateSnapshot;->-$$Nest$smfinite(D)D

    move-result-wide v1

    const-string v3, "x"

    invoke-virtual {v0, v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 36
    iget-wide v1, p0, Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;->y:D

    invoke-static {v1, v2}, Lcom/d0j/engine/vm/VMStateSnapshot;->-$$Nest$smfinite(D)D

    move-result-wide v1

    const-string v3, "y"

    invoke-virtual {v0, v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 37
    const-string v1, "active"

    iget-boolean v2, p0, Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;->active:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 38
    return-object v0
.end method
