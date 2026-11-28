.class public final Lcom/d0j/engine/vm/VMStateHub;
.super Ljava/lang/Object;
.source "VMStateHub.java"


# static fields
.field private static volatile provider:Lcom/d0j/engine/vm/VMStateProvider;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 7
    new-instance v0, Lcom/d0j/engine/vm/VMDemoStateProvider;

    invoke-direct {v0}, Lcom/d0j/engine/vm/VMDemoStateProvider;-><init>()V

    sput-object v0, Lcom/d0j/engine/vm/VMStateHub;->provider:Lcom/d0j/engine/vm/VMStateProvider;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static get()Lcom/d0j/engine/vm/VMStateProvider;
    .locals 1

    .line 12
    sget-object v0, Lcom/d0j/engine/vm/VMStateHub;->provider:Lcom/d0j/engine/vm/VMStateProvider;

    return-object v0
.end method

.method public static set(Lcom/d0j/engine/vm/VMStateProvider;)V
    .locals 0
    .param p0, "next"    # Lcom/d0j/engine/vm/VMStateProvider;

    .line 16
    if-eqz p0, :cond_0

    sput-object p0, Lcom/d0j/engine/vm/VMStateHub;->provider:Lcom/d0j/engine/vm/VMStateProvider;

    .line 17
    :cond_0
    return-void
.end method

.method public static useDemo()V
    .locals 1

    .line 20
    new-instance v0, Lcom/d0j/engine/vm/VMDemoStateProvider;

    invoke-direct {v0}, Lcom/d0j/engine/vm/VMDemoStateProvider;-><init>()V

    invoke-static {v0}, Lcom/d0j/engine/vm/VMStateHub;->set(Lcom/d0j/engine/vm/VMStateProvider;)V

    .line 21
    return-void
.end method

.method public static useProbe(Landroid/content/Context;)V
    .locals 1
    .param p0, "context"    # Landroid/content/Context;

    .line 24
    new-instance v0, Lcom/d0j/engine/vm/VMProbeStateProvider;

    invoke-direct {v0, p0}, Lcom/d0j/engine/vm/VMProbeStateProvider;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/d0j/engine/vm/VMStateHub;->set(Lcom/d0j/engine/vm/VMStateProvider;)V

    .line 25
    return-void
.end method
