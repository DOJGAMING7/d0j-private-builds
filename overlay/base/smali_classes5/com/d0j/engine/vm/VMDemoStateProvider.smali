.class public final Lcom/d0j/engine/vm/VMDemoStateProvider;
.super Ljava/lang/Object;
.source "VMDemoStateProvider.java"

# interfaces
.implements Lcom/d0j/engine/vm/VMStateProvider;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addBall(Lcom/d0j/engine/vm/VMStateSnapshot;Ljava/lang/String;DD)V
    .locals 2
    .param p0, "snapshot"    # Lcom/d0j/engine/vm/VMStateSnapshot;
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "x"    # D
    .param p4, "y"    # D

    .line 34
    new-instance v0, Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;

    invoke-direct {v0}, Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;-><init>()V

    .line 35
    .local v0, "ball":Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;
    iput-object p1, v0, Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;->id:Ljava/lang/String;

    .line 36
    iput-wide p2, v0, Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;->x:D

    .line 37
    iput-wide p4, v0, Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;->y:D

    .line 38
    iget-object v1, p0, Lcom/d0j/engine/vm/VMStateSnapshot;->balls:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 39
    return-void
.end method

.method private static addPocket(Lcom/d0j/engine/vm/VMStateSnapshot;Ljava/lang/String;DDD)V
    .locals 2
    .param p0, "snapshot"    # Lcom/d0j/engine/vm/VMStateSnapshot;
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "x"    # D
    .param p4, "y"    # D
    .param p6, "r"    # D

    .line 42
    new-instance v0, Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;

    invoke-direct {v0}, Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;-><init>()V

    .line 43
    .local v0, "pocket":Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;
    iput-object p1, v0, Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;->id:Ljava/lang/String;

    .line 44
    iput-wide p2, v0, Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;->x:D

    .line 45
    iput-wide p4, v0, Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;->y:D

    .line 46
    iput-wide p6, v0, Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;->r:D

    .line 47
    iget-object v1, p0, Lcom/d0j/engine/vm/VMStateSnapshot;->pockets:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 48
    return-void
.end method


# virtual methods
.method public isReady()Z
    .locals 1

    .line 7
    const/4 v0, 0x1

    return v0
.end method

.method public name()Ljava/lang/String;
    .locals 1

    .line 5
    const-string v0, "demo"

    return-object v0
.end method

.method public read()Lcom/d0j/engine/vm/VMStateSnapshot;
    .locals 9

    .line 12
    new-instance v0, Lcom/d0j/engine/vm/VMStateSnapshot;

    invoke-direct {v0}, Lcom/d0j/engine/vm/VMStateSnapshot;-><init>()V

    .line 13
    .local v0, "snapshot":Lcom/d0j/engine/vm/VMStateSnapshot;
    const-string v1, "demo-simulated"

    iput-object v1, v0, Lcom/d0j/engine/vm/VMStateSnapshot;->source:Ljava/lang/String;

    .line 14
    const-string v1, "YOUR_TURN"

    iput-object v1, v0, Lcom/d0j/engine/vm/VMStateSnapshot;->phase:Ljava/lang/String;

    .line 15
    const-string v1, "you"

    iput-object v1, v0, Lcom/d0j/engine/vm/VMStateSnapshot;->turn:Ljava/lang/String;

    .line 16
    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    iput-wide v1, v0, Lcom/d0j/engine/vm/VMStateSnapshot;->confidence:D

    .line 17
    const-wide v1, 0x4072c00000000000L    # 300.0

    iput-wide v1, v0, Lcom/d0j/engine/vm/VMStateSnapshot;->cueX:D

    .line 18
    const-wide v1, 0x4084a00000000000L    # 660.0

    iput-wide v1, v0, Lcom/d0j/engine/vm/VMStateSnapshot;->cueY:D

    .line 20
    const-string v2, "1"

    const-wide v3, 0x4072c00000000000L    # 300.0

    const-wide v5, 0x4072c00000000000L    # 300.0

    move-object v1, v0

    invoke-static/range {v1 .. v6}, Lcom/d0j/engine/vm/VMDemoStateProvider;->addBall(Lcom/d0j/engine/vm/VMStateSnapshot;Ljava/lang/String;DD)V

    .line 21
    const-string v2, "9"

    const-wide v3, 0x407a400000000000L    # 420.0

    const-wide v5, 0x407a400000000000L    # 420.0

    invoke-static/range {v1 .. v6}, Lcom/d0j/engine/vm/VMDemoStateProvider;->addBall(Lcom/d0j/engine/vm/VMStateSnapshot;Ljava/lang/String;DD)V

    .line 22
    const-string v2, "2"

    const-wide v3, 0x4066800000000000L    # 180.0

    invoke-static/range {v1 .. v6}, Lcom/d0j/engine/vm/VMDemoStateProvider;->addBall(Lcom/d0j/engine/vm/VMStateSnapshot;Ljava/lang/String;DD)V

    .line 24
    const-string v2, "TL"

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    const-wide/high16 v7, 0x4032000000000000L    # 18.0

    invoke-static/range {v1 .. v8}, Lcom/d0j/engine/vm/VMDemoStateProvider;->addPocket(Lcom/d0j/engine/vm/VMStateSnapshot;Ljava/lang/String;DDD)V

    .line 25
    const-string v2, "TM"

    const-wide v3, 0x4072c00000000000L    # 300.0

    invoke-static/range {v1 .. v8}, Lcom/d0j/engine/vm/VMDemoStateProvider;->addPocket(Lcom/d0j/engine/vm/VMStateSnapshot;Ljava/lang/String;DDD)V

    .line 26
    const-string v2, "TR"

    const-wide v3, 0x4082c00000000000L    # 600.0

    invoke-static/range {v1 .. v8}, Lcom/d0j/engine/vm/VMDemoStateProvider;->addPocket(Lcom/d0j/engine/vm/VMStateSnapshot;Ljava/lang/String;DDD)V

    .line 27
    const-string v2, "BL"

    const-wide/16 v3, 0x0

    const-wide v5, 0x408c200000000000L    # 900.0

    invoke-static/range {v1 .. v8}, Lcom/d0j/engine/vm/VMDemoStateProvider;->addPocket(Lcom/d0j/engine/vm/VMStateSnapshot;Ljava/lang/String;DDD)V

    .line 28
    const-string v2, "BM"

    const-wide v3, 0x4072c00000000000L    # 300.0

    invoke-static/range {v1 .. v8}, Lcom/d0j/engine/vm/VMDemoStateProvider;->addPocket(Lcom/d0j/engine/vm/VMStateSnapshot;Ljava/lang/String;DDD)V

    .line 29
    const-string v2, "BR"

    const-wide v3, 0x4082c00000000000L    # 600.0

    invoke-static/range {v1 .. v8}, Lcom/d0j/engine/vm/VMDemoStateProvider;->addPocket(Lcom/d0j/engine/vm/VMStateSnapshot;Ljava/lang/String;DDD)V

    .line 30
    return-object v0
.end method

.method public reason()Ljava/lang/String;
    .locals 1

    .line 9
    const-string v0, ""

    return-object v0
.end method
