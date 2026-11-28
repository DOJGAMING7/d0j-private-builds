.class public final Lcom/d0j/engine/vm/VMCore$VMException;
.super Ljava/lang/RuntimeException;
.source "VMCore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d0j/engine/vm/VMCore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "VMException"
.end annotation


# instance fields
.field public final code:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "code"    # Ljava/lang/String;
    .param p2, "message"    # Ljava/lang/String;

    .line 501
    invoke-direct {p0, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 502
    iput-object p1, p0, Lcom/d0j/engine/vm/VMCore$VMException;->code:Ljava/lang/String;

    .line 503
    return-void
.end method
