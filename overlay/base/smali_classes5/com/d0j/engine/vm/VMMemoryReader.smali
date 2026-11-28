.class public interface abstract Lcom/d0j/engine/vm/VMMemoryReader;
.super Ljava/lang/Object;
.source "VMMemoryReader.java"


# virtual methods
.method public abstract isReady()Z
.end method

.method public abstract moduleBase(Ljava/lang/String;)J
.end method

.method public abstract read(JI)[B
.end method

.method public abstract readFloat(J)F
.end method

.method public abstract readInt(J)I
.end method

.method public abstract readPointer(J)J
.end method

.method public abstract reason()Ljava/lang/String;
.end method

.method public abstract window(JII)Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JII)",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end method
