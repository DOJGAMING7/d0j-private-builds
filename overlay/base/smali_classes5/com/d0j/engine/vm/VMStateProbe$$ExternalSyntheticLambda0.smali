.class public final synthetic Lcom/d0j/engine/vm/VMStateProbe$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/d0j/engine/vm/VMStateProbe$Change;

    check-cast p2, Lcom/d0j/engine/vm/VMStateProbe$Change;

    invoke-static {p1, p2}, Lcom/d0j/engine/vm/VMStateProbe;->lambda$diff$0(Lcom/d0j/engine/vm/VMStateProbe$Change;Lcom/d0j/engine/vm/VMStateProbe$Change;)I

    move-result p1

    return p1
.end method
