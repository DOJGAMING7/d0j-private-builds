.class public final Lcom/d0j/engine/vm/VMNoopInputInjector;
.super Ljava/lang/Object;
.source "VMNoopInputInjector.java"

# interfaces
.implements Lcom/d0j/engine/vm/VMInputInjector;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isReady()Z
    .locals 1

    .line 5
    const/4 v0, 0x0

    return v0
.end method

.method public path(Ljava/lang/String;)Z
    .locals 1
    .param p1, "json"    # Ljava/lang/String;

    .line 13
    const/4 v0, 0x0

    return v0
.end method

.method public reason()Ljava/lang/String;
    .locals 1

    .line 7
    const-string v0, "INPUT_NOT_ATTACHED"

    return-object v0
.end method

.method public swipe(FFFFJ)Z
    .locals 1
    .param p1, "x1"    # F
    .param p2, "y1"    # F
    .param p3, "x2"    # F
    .param p4, "y2"    # F
    .param p5, "durationMs"    # J

    .line 11
    const/4 v0, 0x0

    return v0
.end method

.method public tap(FF)Z
    .locals 1
    .param p1, "x"    # F
    .param p2, "y"    # F

    .line 9
    const/4 v0, 0x0

    return v0
.end method
