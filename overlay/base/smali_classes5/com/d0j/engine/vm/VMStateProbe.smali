.class public final Lcom/d0j/engine/vm/VMStateProbe;
.super Ljava/lang/Object;
.source "VMStateProbe.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d0j/engine/vm/VMStateProbe$Change;
    }
.end annotation


# instance fields
.field private final captures:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/Float;",
            ">;>;"
        }
    .end annotation
.end field

.field private final reader:Lcom/d0j/engine/vm/VMMemoryReader;


# direct methods
.method public constructor <init>(Lcom/d0j/engine/vm/VMMemoryReader;)V
    .locals 1
    .param p1, "reader"    # Lcom/d0j/engine/vm/VMMemoryReader;

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/d0j/engine/vm/VMStateProbe;->captures:Ljava/util/Map;

    .line 20
    iput-object p1, p0, Lcom/d0j/engine/vm/VMStateProbe;->reader:Lcom/d0j/engine/vm/VMMemoryReader;

    .line 21
    return-void
.end method

.method static synthetic lambda$diff$0(Lcom/d0j/engine/vm/VMStateProbe$Change;Lcom/d0j/engine/vm/VMStateProbe$Change;)I
    .locals 4
    .param p0, "a"    # Lcom/d0j/engine/vm/VMStateProbe$Change;
    .param p1, "b"    # Lcom/d0j/engine/vm/VMStateProbe$Change;

    .line 62
    iget v0, p1, Lcom/d0j/engine/vm/VMStateProbe$Change;->after:F

    iget v1, p1, Lcom/d0j/engine/vm/VMStateProbe$Change;->before:F

    sub-float/2addr v0, v1

    .line 63
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    float-to-double v0, v0

    iget v2, p0, Lcom/d0j/engine/vm/VMStateProbe$Change;->after:F

    iget v3, p0, Lcom/d0j/engine/vm/VMStateProbe$Change;->before:F

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    float-to-double v2, v2

    .line 62
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Double;->compare(DD)I

    move-result v0

    return v0
.end method


# virtual methods
.method public capture(Ljava/lang/String;JII)I
    .locals 2
    .param p1, "label"    # Ljava/lang/String;
    .param p2, "base"    # J
    .param p4, "length"    # I
    .param p5, "stride"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 39
    iget-object v0, p0, Lcom/d0j/engine/vm/VMStateProbe;->reader:Lcom/d0j/engine/vm/VMMemoryReader;

    if-eqz v0, :cond_3

    .line 40
    invoke-interface {v0}, Lcom/d0j/engine/vm/VMMemoryReader;->isReady()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 41
    const/4 v0, 0x4

    if-lt p5, v0, :cond_1

    if-lt p4, p5, :cond_1

    .line 42
    iget-object v0, p0, Lcom/d0j/engine/vm/VMStateProbe;->reader:Lcom/d0j/engine/vm/VMMemoryReader;

    invoke-interface {v0, p2, p3, p4, p5}, Lcom/d0j/engine/vm/VMMemoryReader;->window(JII)Ljava/util/Map;

    move-result-object v0

    .line 43
    .local v0, "values":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Long;Ljava/lang/Float;>;"
    if-nez v0, :cond_0

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    move-object v0, v1

    .line 44
    :cond_0
    iget-object v1, p0, Lcom/d0j/engine/vm/VMStateProbe;->captures:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v1

    return v1

    .line 41
    .end local v0    # "values":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Long;Ljava/lang/Float;>;"
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "BAD_WINDOW"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 40
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v1, p0, Lcom/d0j/engine/vm/VMStateProbe;->reader:Lcom/d0j/engine/vm/VMMemoryReader;

    invoke-interface {v1}, Lcom/d0j/engine/vm/VMMemoryReader;->reason()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 39
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "NO_MEMORY_READER"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public clear()V
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/d0j/engine/vm/VMStateProbe;->captures:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 69
    return-void
.end method

.method public diff(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 9
    .param p1, "beforeLabel"    # Ljava/lang/String;
    .param p2, "afterLabel"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/d0j/engine/vm/VMStateProbe$Change;",
            ">;"
        }
    .end annotation

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 50
    .local v0, "changes":Ljava/util/List;, "Ljava/util/List<Lcom/d0j/engine/vm/VMStateProbe$Change;>;"
    iget-object v1, p0, Lcom/d0j/engine/vm/VMStateProbe;->captures:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    .line 51
    .local v1, "before":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Long;Ljava/lang/Float;>;"
    iget-object v2, p0, Lcom/d0j/engine/vm/VMStateProbe;->captures:Ljava/util/Map;

    invoke-interface {v2, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    .line 52
    .local v2, "after":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Long;Ljava/lang/Float;>;"
    if-eqz v1, :cond_4

    if-nez v2, :cond_0

    goto :goto_1

    .line 53
    :cond_0
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 54
    .local v4, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Long;Ljava/lang/Float;>;"
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Float;

    .line 55
    .local v5, "next":Ljava/lang/Float;
    if-eqz v5, :cond_1

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v6

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    cmpl-float v6, v6, v7

    if-nez v6, :cond_2

    goto :goto_0

    .line 56
    :cond_2
    new-instance v6, Lcom/d0j/engine/vm/VMStateProbe$Change;

    invoke-direct {v6}, Lcom/d0j/engine/vm/VMStateProbe$Change;-><init>()V

    .line 57
    .local v6, "change":Lcom/d0j/engine/vm/VMStateProbe$Change;
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    iput-wide v7, v6, Lcom/d0j/engine/vm/VMStateProbe$Change;->address:J

    .line 58
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    iput v7, v6, Lcom/d0j/engine/vm/VMStateProbe$Change;->before:F

    .line 59
    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v7

    iput v7, v6, Lcom/d0j/engine/vm/VMStateProbe$Change;->after:F

    .line 60
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 61
    .end local v4    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Long;Ljava/lang/Float;>;"
    .end local v5    # "next":Ljava/lang/Float;
    .end local v6    # "change":Lcom/d0j/engine/vm/VMStateProbe$Change;
    goto :goto_0

    .line 62
    :cond_3
    new-instance v3, Lcom/d0j/engine/vm/VMStateProbe$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lcom/d0j/engine/vm/VMStateProbe$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v3}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 64
    return-object v0

    .line 52
    :cond_4
    :goto_1
    return-object v0
.end method

.method public report(Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;
    .locals 7
    .param p1, "beforeLabel"    # Ljava/lang/String;
    .param p2, "afterLabel"    # Ljava/lang/String;
    .param p3, "limit"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 72
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 73
    .local v0, "value":Lorg/json/JSONObject;
    new-instance v1, Lorg/json/JSONArray;

    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/d0j/engine/vm/VMStateProbe;->captures:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {v1, v2}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    const-string v2, "captures"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 74
    invoke-virtual {p0, p1, p2}, Lcom/d0j/engine/vm/VMStateProbe;->diff(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 75
    .local v1, "changes":Ljava/util/List;, "Ljava/util/List<Lcom/d0j/engine/vm/VMStateProbe$Change;>;"
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 76
    .local v2, "array":Lorg/json/JSONArray;
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    invoke-static {p3, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v4, 0x0

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 77
    .local v3, "count":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_0
    if-ge v5, v3, :cond_0

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/d0j/engine/vm/VMStateProbe$Change;

    invoke-virtual {v6}, Lcom/d0j/engine/vm/VMStateProbe$Change;->toJson()Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 78
    .end local v5    # "i":I
    :cond_0
    const-string v5, "changes"

    invoke-virtual {v0, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 79
    const-string v5, "totalChanges"

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    invoke-virtual {v0, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 80
    iget-object v5, p0, Lcom/d0j/engine/vm/VMStateProbe;->reader:Lcom/d0j/engine/vm/VMMemoryReader;

    if-eqz v5, :cond_1

    invoke-interface {v5}, Lcom/d0j/engine/vm/VMMemoryReader;->isReady()Z

    move-result v5

    if-eqz v5, :cond_1

    const/4 v4, 0x1

    :cond_1
    const-string v5, "measured"

    invoke-virtual {v0, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 81
    return-object v0
.end method
