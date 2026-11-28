.class public final Lcom/d0j/engine/vm/VMRuntime$StubInstrumentation;
.super Ljava/lang/Object;
.source "VMRuntime.java"

# interfaces
.implements Lcom/d0j/engine/vm/VMInstrumentation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d0j/engine/vm/VMRuntime;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "StubInstrumentation"
.end annotation


# static fields
.field public static final REASON:Ljava/lang/String; = "FRAMEWORK_HOOK_NOT_ATTACHED"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isReady()Z
    .locals 1

    .line 30
    const/4 v0, 0x0

    return v0
.end method

.method public missingReason()Ljava/lang/String;
    .locals 1

    .line 32
    const-string v0, "FRAMEWORK_HOOK_NOT_ATTACHED"

    return-object v0
.end method

.method public startActivity(Landroid/content/Context;Lcom/d0j/engine/vm/VMRegisteredApp;Ljava/lang/String;I)Z
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "app"    # Lcom/d0j/engine/vm/VMRegisteredApp;
    .param p3, "activityName"    # Ljava/lang/String;
    .param p4, "processIndex"    # I

    .line 35
    const/4 v0, 0x0

    return v0
.end method

.method public stop(Ljava/lang/String;)V
    .locals 0
    .param p1, "packageName"    # Ljava/lang/String;

    .line 38
    return-void
.end method
