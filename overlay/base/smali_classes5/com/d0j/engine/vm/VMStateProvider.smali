.class public interface abstract Lcom/d0j/engine/vm/VMStateProvider;
.super Ljava/lang/Object;
.source "VMStateProvider.java"


# virtual methods
.method public abstract isReady()Z
.end method

.method public abstract name()Ljava/lang/String;
.end method

.method public abstract read()Lcom/d0j/engine/vm/VMStateSnapshot;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public abstract reason()Ljava/lang/String;
.end method
