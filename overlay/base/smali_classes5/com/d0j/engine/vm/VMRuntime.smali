.class public final Lcom/d0j/engine/vm/VMRuntime;
.super Ljava/lang/Object;
.source "VMRuntime.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d0j/engine/vm/VMRuntime$StubInstrumentation;
    }
.end annotation


# static fields
.field private static volatile implementation:Lcom/d0j/engine/vm/VMInstrumentation;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 7
    new-instance v0, Lcom/d0j/engine/vm/VMRuntime$StubInstrumentation;

    invoke-direct {v0}, Lcom/d0j/engine/vm/VMRuntime$StubInstrumentation;-><init>()V

    sput-object v0, Lcom/d0j/engine/vm/VMRuntime;->implementation:Lcom/d0j/engine/vm/VMInstrumentation;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static get()Lcom/d0j/engine/vm/VMInstrumentation;
    .locals 1

    .line 12
    sget-object v0, Lcom/d0j/engine/vm/VMRuntime;->implementation:Lcom/d0j/engine/vm/VMInstrumentation;

    return-object v0
.end method

.method public static install(Lcom/d0j/engine/vm/VMInstrumentation;)V
    .locals 0
    .param p0, "next"    # Lcom/d0j/engine/vm/VMInstrumentation;

    .line 16
    if-eqz p0, :cond_0

    sput-object p0, Lcom/d0j/engine/vm/VMRuntime;->implementation:Lcom/d0j/engine/vm/VMInstrumentation;

    .line 17
    :cond_0
    return-void
.end method

.method public static isReady()Z
    .locals 1

    .line 24
    sget-object v0, Lcom/d0j/engine/vm/VMRuntime;->implementation:Lcom/d0j/engine/vm/VMInstrumentation;

    invoke-interface {v0}, Lcom/d0j/engine/vm/VMInstrumentation;->isReady()Z

    move-result v0

    return v0
.end method

.method public static resetToStub()V
    .locals 1

    .line 20
    new-instance v0, Lcom/d0j/engine/vm/VMRuntime$StubInstrumentation;

    invoke-direct {v0}, Lcom/d0j/engine/vm/VMRuntime$StubInstrumentation;-><init>()V

    sput-object v0, Lcom/d0j/engine/vm/VMRuntime;->implementation:Lcom/d0j/engine/vm/VMInstrumentation;

    .line 21
    return-void
.end method
