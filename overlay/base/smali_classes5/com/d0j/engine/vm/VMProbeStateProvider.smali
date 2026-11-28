.class public final Lcom/d0j/engine/vm/VMProbeStateProvider;
.super Ljava/lang/Object;
.source "VMProbeStateProvider.java"

# interfaces
.implements Lcom/d0j/engine/vm/VMStateProvider;


# static fields
.field private static final MAX_BALLS:I = 0x10

.field private static final MAX_POCKETS:I = 0x8


# instance fields
.field private reader:Lcom/d0j/engine/vm/VMMemoryReader;

.field private final store:Lcom/d0j/engine/vm/VMBindingStore;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    new-instance v0, Lcom/d0j/engine/vm/VMBindingStore;

    invoke-direct {v0, p1}, Lcom/d0j/engine/vm/VMBindingStore;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/d0j/engine/vm/VMProbeStateProvider;->store:Lcom/d0j/engine/vm/VMBindingStore;

    .line 14
    return-void
.end method

.method private static valid(F)Z
    .locals 1
    .param p0, "value"    # F

    .line 99
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    cmpl-float v0, p0, v0

    if-lez v0, :cond_0

    const v0, 0x47c35000    # 100000.0f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method public isReady()Z
    .locals 2

    .line 31
    iget-object v0, p0, Lcom/d0j/engine/vm/VMProbeStateProvider;->store:Lcom/d0j/engine/vm/VMBindingStore;

    invoke-virtual {v0}, Lcom/d0j/engine/vm/VMBindingStore;->load()Lcom/d0j/engine/vm/VMPointerBinding;

    move-result-object v0

    .line 32
    .local v0, "binding":Lcom/d0j/engine/vm/VMPointerBinding;
    invoke-virtual {v0}, Lcom/d0j/engine/vm/VMPointerBinding;->isUsable()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/d0j/engine/vm/VMProbeStateProvider;->reader:Lcom/d0j/engine/vm/VMMemoryReader;

    if-eqz v1, :cond_0

    invoke-interface {v1}, Lcom/d0j/engine/vm/VMMemoryReader;->isReady()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public name()Ljava/lang/String;
    .locals 1

    .line 28
    const-string v0, "vm-probe"

    return-object v0
.end method

.method public read()Lcom/d0j/engine/vm/VMStateSnapshot;
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 44
    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lcom/d0j/engine/vm/VMProbeStateProvider;->isReady()Z

    move-result v1

    if-eqz v1, :cond_d

    .line 45
    iget-object v1, v0, Lcom/d0j/engine/vm/VMProbeStateProvider;->store:Lcom/d0j/engine/vm/VMBindingStore;

    invoke-virtual {v1}, Lcom/d0j/engine/vm/VMBindingStore;->load()Lcom/d0j/engine/vm/VMPointerBinding;

    move-result-object v1

    .line 46
    .local v1, "binding":Lcom/d0j/engine/vm/VMPointerBinding;
    iget-object v2, v0, Lcom/d0j/engine/vm/VMProbeStateProvider;->reader:Lcom/d0j/engine/vm/VMMemoryReader;

    iget-object v3, v1, Lcom/d0j/engine/vm/VMPointerBinding;->moduleName:Ljava/lang/String;

    invoke-interface {v2, v3}, Lcom/d0j/engine/vm/VMMemoryReader;->moduleBase(Ljava/lang/String;)J

    move-result-wide v2

    .line 47
    .local v2, "module":J
    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-eqz v6, :cond_c

    .line 49
    new-instance v6, Lcom/d0j/engine/vm/VMStateSnapshot;

    invoke-direct {v6}, Lcom/d0j/engine/vm/VMStateSnapshot;-><init>()V

    .line 50
    .local v6, "snapshot":Lcom/d0j/engine/vm/VMStateSnapshot;
    iget-object v7, v1, Lcom/d0j/engine/vm/VMPointerBinding;->packageName:Ljava/lang/String;

    iput-object v7, v6, Lcom/d0j/engine/vm/VMStateSnapshot;->packageName:Ljava/lang/String;

    .line 51
    iget-object v7, v1, Lcom/d0j/engine/vm/VMPointerBinding;->versionName:Ljava/lang/String;

    iput-object v7, v6, Lcom/d0j/engine/vm/VMStateSnapshot;->build:Ljava/lang/String;

    .line 52
    const-string v7, "vm-probe"

    iput-object v7, v6, Lcom/d0j/engine/vm/VMStateSnapshot;->source:Ljava/lang/String;

    .line 53
    const-string v7, "MEASURED"

    iput-object v7, v6, Lcom/d0j/engine/vm/VMStateSnapshot;->phase:Ljava/lang/String;

    .line 54
    const-wide/high16 v7, 0x3fe0000000000000L    # 0.5

    iput-wide v7, v6, Lcom/d0j/engine/vm/VMStateSnapshot;->confidence:D

    .line 55
    iget-object v7, v0, Lcom/d0j/engine/vm/VMProbeStateProvider;->reader:Lcom/d0j/engine/vm/VMMemoryReader;

    iget-object v8, v1, Lcom/d0j/engine/vm/VMPointerBinding;->cueXOffset:Ljava/lang/Long;

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    add-long/2addr v8, v2

    invoke-interface {v7, v8, v9}, Lcom/d0j/engine/vm/VMMemoryReader;->readFloat(J)F

    move-result v7

    float-to-double v7, v7

    iput-wide v7, v6, Lcom/d0j/engine/vm/VMStateSnapshot;->cueX:D

    .line 56
    iget-object v7, v0, Lcom/d0j/engine/vm/VMProbeStateProvider;->reader:Lcom/d0j/engine/vm/VMMemoryReader;

    iget-object v8, v1, Lcom/d0j/engine/vm/VMPointerBinding;->cueYOffset:Ljava/lang/Long;

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    add-long/2addr v8, v2

    invoke-interface {v7, v8, v9}, Lcom/d0j/engine/vm/VMMemoryReader;->readFloat(J)F

    move-result v7

    float-to-double v7, v7

    iput-wide v7, v6, Lcom/d0j/engine/vm/VMStateSnapshot;->cueY:D

    .line 58
    iget-object v7, v1, Lcom/d0j/engine/vm/VMPointerBinding;->ballsArrayOffset:Ljava/lang/Long;

    if-eqz v7, :cond_5

    iget-object v7, v1, Lcom/d0j/engine/vm/VMPointerBinding;->ballStride:Ljava/lang/Long;

    if-eqz v7, :cond_5

    .line 59
    iget-object v7, v0, Lcom/d0j/engine/vm/VMProbeStateProvider;->reader:Lcom/d0j/engine/vm/VMMemoryReader;

    iget-object v8, v1, Lcom/d0j/engine/vm/VMPointerBinding;->ballsArrayOffset:Ljava/lang/Long;

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    add-long/2addr v8, v2

    invoke-interface {v7, v8, v9}, Lcom/d0j/engine/vm/VMMemoryReader;->readPointer(J)J

    move-result-wide v7

    .line 60
    .local v7, "array":J
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_0
    cmp-long v10, v7, v4

    if-eqz v10, :cond_4

    const/16 v10, 0x10

    if-ge v9, v10, :cond_4

    .line 61
    int-to-long v10, v9

    iget-object v12, v1, Lcom/d0j/engine/vm/VMPointerBinding;->ballStride:Ljava/lang/Long;

    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    mul-long v10, v10, v12

    add-long/2addr v10, v7

    .line 62
    .local v10, "address":J
    iget-object v12, v0, Lcom/d0j/engine/vm/VMProbeStateProvider;->reader:Lcom/d0j/engine/vm/VMMemoryReader;

    iget-object v13, v1, Lcom/d0j/engine/vm/VMPointerBinding;->ballXOffset:Ljava/lang/Long;

    invoke-virtual {v13}, Ljava/lang/Long;->longValue()J

    move-result-wide v13

    add-long/2addr v13, v10

    invoke-interface {v12, v13, v14}, Lcom/d0j/engine/vm/VMMemoryReader;->readFloat(J)F

    move-result v12

    .line 63
    .local v12, "x":F
    iget-object v13, v0, Lcom/d0j/engine/vm/VMProbeStateProvider;->reader:Lcom/d0j/engine/vm/VMMemoryReader;

    iget-object v14, v1, Lcom/d0j/engine/vm/VMPointerBinding;->ballYOffset:Ljava/lang/Long;

    invoke-virtual {v14}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    add-long/2addr v14, v10

    invoke-interface {v13, v14, v15}, Lcom/d0j/engine/vm/VMMemoryReader;->readFloat(J)F

    move-result v13

    .line 64
    .local v13, "y":F
    invoke-static {v12}, Lcom/d0j/engine/vm/VMProbeStateProvider;->valid(F)Z

    move-result v14

    if-eqz v14, :cond_3

    invoke-static {v13}, Lcom/d0j/engine/vm/VMProbeStateProvider;->valid(F)Z

    move-result v14

    if-nez v14, :cond_0

    goto :goto_3

    .line 65
    :cond_0
    new-instance v14, Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;

    invoke-direct {v14}, Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;-><init>()V

    .line 66
    .local v14, "ball":Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "#"

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    add-int/lit8 v5, v9, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v14, Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;->id:Ljava/lang/String;

    .line 67
    float-to-double v4, v12

    iput-wide v4, v14, Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;->x:D

    .line 68
    float-to-double v4, v13

    iput-wide v4, v14, Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;->y:D

    .line 69
    iget-object v4, v1, Lcom/d0j/engine/vm/VMPointerBinding;->ballActiveOffset:Ljava/lang/Long;

    if-eqz v4, :cond_2

    iget-object v4, v0, Lcom/d0j/engine/vm/VMProbeStateProvider;->reader:Lcom/d0j/engine/vm/VMMemoryReader;

    iget-object v5, v1, Lcom/d0j/engine/vm/VMPointerBinding;->ballActiveOffset:Ljava/lang/Long;

    .line 70
    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v16

    move-wide/from16 v18, v7

    .end local v7    # "array":J
    .local v18, "array":J
    add-long v7, v10, v16

    invoke-interface {v4, v7, v8}, Lcom/d0j/engine/vm/VMMemoryReader;->readInt(J)I

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    goto :goto_2

    .line 69
    .end local v18    # "array":J
    .restart local v7    # "array":J
    :cond_2
    move-wide/from16 v18, v7

    .line 70
    .end local v7    # "array":J
    .restart local v18    # "array":J
    :goto_1
    const/4 v4, 0x1

    :goto_2
    iput-boolean v4, v14, Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;->active:Z

    .line 71
    iget-object v4, v6, Lcom/d0j/engine/vm/VMStateSnapshot;->balls:Ljava/util/List;

    invoke-interface {v4, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 60
    .end local v10    # "address":J
    .end local v12    # "x":F
    .end local v13    # "y":F
    .end local v14    # "ball":Lcom/d0j/engine/vm/VMStateSnapshot$VMBall;
    add-int/lit8 v9, v9, 0x1

    move-wide/from16 v7, v18

    const-wide/16 v4, 0x0

    goto/16 :goto_0

    .line 64
    .end local v18    # "array":J
    .restart local v7    # "array":J
    .restart local v10    # "address":J
    .restart local v12    # "x":F
    .restart local v13    # "y":F
    :cond_3
    move-wide/from16 v18, v7

    .end local v7    # "array":J
    .restart local v18    # "array":J
    goto :goto_3

    .line 60
    .end local v10    # "address":J
    .end local v12    # "x":F
    .end local v13    # "y":F
    .end local v18    # "array":J
    .restart local v7    # "array":J
    :cond_4
    move-wide/from16 v18, v7

    .line 75
    .end local v7    # "array":J
    .end local v9    # "i":I
    :cond_5
    :goto_3
    iget-object v4, v1, Lcom/d0j/engine/vm/VMPointerBinding;->pocketsArrayOffset:Ljava/lang/Long;

    if-eqz v4, :cond_7

    iget-object v4, v1, Lcom/d0j/engine/vm/VMPointerBinding;->pocketStride:Ljava/lang/Long;

    if-eqz v4, :cond_7

    iget-object v4, v1, Lcom/d0j/engine/vm/VMPointerBinding;->pocketXOffset:Ljava/lang/Long;

    if-eqz v4, :cond_7

    iget-object v4, v1, Lcom/d0j/engine/vm/VMPointerBinding;->pocketYOffset:Ljava/lang/Long;

    if-eqz v4, :cond_7

    .line 77
    iget-object v4, v0, Lcom/d0j/engine/vm/VMProbeStateProvider;->reader:Lcom/d0j/engine/vm/VMMemoryReader;

    iget-object v5, v1, Lcom/d0j/engine/vm/VMPointerBinding;->pocketsArrayOffset:Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    add-long/2addr v7, v2

    invoke-interface {v4, v7, v8}, Lcom/d0j/engine/vm/VMMemoryReader;->readPointer(J)J

    move-result-wide v4

    .line 78
    .local v4, "array":J
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_4
    const-wide/16 v8, 0x0

    cmp-long v10, v4, v8

    if-eqz v10, :cond_7

    const/16 v10, 0x8

    if-ge v7, v10, :cond_7

    .line 79
    int-to-long v10, v7

    iget-object v12, v1, Lcom/d0j/engine/vm/VMPointerBinding;->pocketStride:Ljava/lang/Long;

    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    mul-long v10, v10, v12

    add-long/2addr v10, v4

    .line 80
    .restart local v10    # "address":J
    iget-object v12, v0, Lcom/d0j/engine/vm/VMProbeStateProvider;->reader:Lcom/d0j/engine/vm/VMMemoryReader;

    iget-object v13, v1, Lcom/d0j/engine/vm/VMPointerBinding;->pocketXOffset:Ljava/lang/Long;

    invoke-virtual {v13}, Ljava/lang/Long;->longValue()J

    move-result-wide v13

    add-long/2addr v13, v10

    invoke-interface {v12, v13, v14}, Lcom/d0j/engine/vm/VMMemoryReader;->readFloat(J)F

    move-result v12

    .line 81
    .restart local v12    # "x":F
    iget-object v13, v0, Lcom/d0j/engine/vm/VMProbeStateProvider;->reader:Lcom/d0j/engine/vm/VMMemoryReader;

    iget-object v14, v1, Lcom/d0j/engine/vm/VMPointerBinding;->pocketYOffset:Ljava/lang/Long;

    invoke-virtual {v14}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    add-long/2addr v14, v10

    invoke-interface {v13, v14, v15}, Lcom/d0j/engine/vm/VMMemoryReader;->readFloat(J)F

    move-result v13

    .line 82
    .restart local v13    # "y":F
    invoke-static {v12}, Lcom/d0j/engine/vm/VMProbeStateProvider;->valid(F)Z

    move-result v14

    if-eqz v14, :cond_7

    invoke-static {v13}, Lcom/d0j/engine/vm/VMProbeStateProvider;->valid(F)Z

    move-result v14

    if-nez v14, :cond_6

    goto :goto_5

    .line 83
    :cond_6
    new-instance v14, Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;

    invoke-direct {v14}, Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;-><init>()V

    .line 84
    .local v14, "pocket":Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "P"

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    add-int/lit8 v9, v7, 0x1

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v14, Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;->id:Ljava/lang/String;

    .line 85
    float-to-double v8, v12

    iput-wide v8, v14, Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;->x:D

    .line 86
    float-to-double v8, v13

    iput-wide v8, v14, Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;->y:D

    .line 87
    iget-object v8, v6, Lcom/d0j/engine/vm/VMStateSnapshot;->pockets:Ljava/util/List;

    invoke-interface {v8, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 78
    .end local v10    # "address":J
    .end local v12    # "x":F
    .end local v13    # "y":F
    .end local v14    # "pocket":Lcom/d0j/engine/vm/VMStateSnapshot$VMPocket;
    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    .line 91
    .end local v4    # "array":J
    .end local v7    # "i":I
    :cond_7
    :goto_5
    iget-object v4, v1, Lcom/d0j/engine/vm/VMPointerBinding;->turnOffset:Ljava/lang/Long;

    if-eqz v4, :cond_8

    iget-object v4, v0, Lcom/d0j/engine/vm/VMProbeStateProvider;->reader:Lcom/d0j/engine/vm/VMMemoryReader;

    iget-object v5, v1, Lcom/d0j/engine/vm/VMPointerBinding;->turnOffset:Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    add-long/2addr v7, v2

    invoke-interface {v4, v7, v8}, Lcom/d0j/engine/vm/VMMemoryReader;->readInt(J)I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v6, Lcom/d0j/engine/vm/VMStateSnapshot;->turn:Ljava/lang/String;

    .line 92
    :cond_8
    iget-object v4, v1, Lcom/d0j/engine/vm/VMPointerBinding;->powerOffset:Ljava/lang/Long;

    if-eqz v4, :cond_9

    iget-object v4, v0, Lcom/d0j/engine/vm/VMProbeStateProvider;->reader:Lcom/d0j/engine/vm/VMMemoryReader;

    iget-object v5, v1, Lcom/d0j/engine/vm/VMPointerBinding;->powerOffset:Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    add-long/2addr v7, v2

    invoke-interface {v4, v7, v8}, Lcom/d0j/engine/vm/VMMemoryReader;->readFloat(J)F

    move-result v4

    float-to-double v4, v4

    iput-wide v4, v6, Lcom/d0j/engine/vm/VMStateSnapshot;->power:D

    .line 93
    :cond_9
    iget-object v4, v1, Lcom/d0j/engine/vm/VMPointerBinding;->aimXOffset:Ljava/lang/Long;

    if-eqz v4, :cond_a

    iget-object v4, v0, Lcom/d0j/engine/vm/VMProbeStateProvider;->reader:Lcom/d0j/engine/vm/VMMemoryReader;

    iget-object v5, v1, Lcom/d0j/engine/vm/VMPointerBinding;->aimXOffset:Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    add-long/2addr v7, v2

    invoke-interface {v4, v7, v8}, Lcom/d0j/engine/vm/VMMemoryReader;->readFloat(J)F

    move-result v4

    float-to-double v4, v4

    iput-wide v4, v6, Lcom/d0j/engine/vm/VMStateSnapshot;->aimX:D

    .line 94
    :cond_a
    iget-object v4, v1, Lcom/d0j/engine/vm/VMPointerBinding;->aimYOffset:Ljava/lang/Long;

    if-eqz v4, :cond_b

    iget-object v4, v0, Lcom/d0j/engine/vm/VMProbeStateProvider;->reader:Lcom/d0j/engine/vm/VMMemoryReader;

    iget-object v5, v1, Lcom/d0j/engine/vm/VMPointerBinding;->aimYOffset:Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    add-long/2addr v7, v2

    invoke-interface {v4, v7, v8}, Lcom/d0j/engine/vm/VMMemoryReader;->readFloat(J)F

    move-result v4

    float-to-double v4, v4

    iput-wide v4, v6, Lcom/d0j/engine/vm/VMStateSnapshot;->aimY:D

    .line 95
    :cond_b
    return-object v6

    .line 47
    .end local v6    # "snapshot":Lcom/d0j/engine/vm/VMStateSnapshot;
    :cond_c
    new-instance v4, Ljava/lang/IllegalStateException;

    const-string v5, "MODULE_BASE_UNKNOWN"

    invoke-direct {v4, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 44
    .end local v1    # "binding":Lcom/d0j/engine/vm/VMPointerBinding;
    .end local v2    # "module":J
    :cond_d
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-virtual/range {p0 .. p0}, Lcom/d0j/engine/vm/VMProbeStateProvider;->reason()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public reader()Lcom/d0j/engine/vm/VMMemoryReader;
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/d0j/engine/vm/VMProbeStateProvider;->reader:Lcom/d0j/engine/vm/VMMemoryReader;

    return-object v0
.end method

.method public reason()Ljava/lang/String;
    .locals 2

    .line 36
    iget-object v0, p0, Lcom/d0j/engine/vm/VMProbeStateProvider;->store:Lcom/d0j/engine/vm/VMBindingStore;

    invoke-virtual {v0}, Lcom/d0j/engine/vm/VMBindingStore;->load()Lcom/d0j/engine/vm/VMPointerBinding;

    move-result-object v0

    .line 37
    .local v0, "binding":Lcom/d0j/engine/vm/VMPointerBinding;
    invoke-virtual {v0}, Lcom/d0j/engine/vm/VMPointerBinding;->isUsable()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/d0j/engine/vm/VMPointerBinding;->unusableReason()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 38
    :cond_0
    iget-object v1, p0, Lcom/d0j/engine/vm/VMProbeStateProvider;->reader:Lcom/d0j/engine/vm/VMMemoryReader;

    if-nez v1, :cond_1

    const-string v1, "NO_MEMORY_READER"

    return-object v1

    .line 39
    :cond_1
    invoke-interface {v1}, Lcom/d0j/engine/vm/VMMemoryReader;->isReady()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/d0j/engine/vm/VMProbeStateProvider;->reader:Lcom/d0j/engine/vm/VMMemoryReader;

    invoke-interface {v1}, Lcom/d0j/engine/vm/VMMemoryReader;->reason()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 40
    :cond_2
    const-string v1, ""

    return-object v1
.end method

.method public setReader(Lcom/d0j/engine/vm/VMMemoryReader;)V
    .locals 0
    .param p1, "next"    # Lcom/d0j/engine/vm/VMMemoryReader;

    .line 17
    iput-object p1, p0, Lcom/d0j/engine/vm/VMProbeStateProvider;->reader:Lcom/d0j/engine/vm/VMMemoryReader;

    .line 18
    return-void
.end method

.method public store()Lcom/d0j/engine/vm/VMBindingStore;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/d0j/engine/vm/VMProbeStateProvider;->store:Lcom/d0j/engine/vm/VMBindingStore;

    return-object v0
.end method
