.class public final Lcom/d0j/engine/vm/VMRemoteInputInjector;
.super Ljava/lang/Object;
.source "VMRemoteInputInjector.java"

# interfaces
.implements Lcom/d0j/engine/vm/VMInputInjector;


# instance fields
.field private final app:Landroid/content/Context;

.field private final process:I

.field private reason:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "process"    # I

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    const-string v0, "NOT_PROBED"

    iput-object v0, p0, Lcom/d0j/engine/vm/VMRemoteInputInjector;->reason:Ljava/lang/String;

    .line 14
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/d0j/engine/vm/VMRemoteInputInjector;->app:Landroid/content/Context;

    .line 15
    const/4 v0, 0x3

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/d0j/engine/vm/VMRemoteInputInjector;->process:I

    .line 16
    return-void
.end method

.method private call(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 5
    .param p1, "op"    # Ljava/lang/String;
    .param p2, "args"    # Landroid/os/Bundle;

    .line 33
    new-instance v0, Landroid/os/Bundle;

    if-nez p2, :cond_0

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    goto :goto_0

    :cond_0
    invoke-direct {v0, p2}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    .line 34
    .local v0, "payload":Landroid/os/Bundle;
    :goto_0
    const-string v1, "op"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    :try_start_0
    iget-object v1, p0, Lcom/d0j/engine/vm/VMRemoteInputInjector;->app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-direct {p0}, Lcom/d0j/engine/vm/VMRemoteInputInjector;->uri()Landroid/net/Uri;

    move-result-object v2

    const-string v3, "INPUT"

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v1

    .line 37
    .local v1, "response":Landroid/os/Bundle;
    if-nez v1, :cond_1

    .line 38
    const-string v2, "NO_INPUT_PROVIDER"

    iput-object v2, p0, Lcom/d0j/engine/vm/VMRemoteInputInjector;->reason:Ljava/lang/String;

    .line 39
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    .line 41
    :cond_1
    return-object v1

    .line 42
    .end local v1    # "response":Landroid/os/Bundle;
    :catch_0
    move-exception v1

    .line 43
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/d0j/engine/vm/VMRemoteInputInjector;->reason:Ljava/lang/String;

    .line 44
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    return-object v2
.end method

.method private check(Landroid/os/Bundle;)V
    .locals 5
    .param p1, "response"    # Landroid/os/Bundle;

    .line 49
    const-string v0, "ok"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_1

    .line 50
    const-string v0, "code"

    const-string v2, "INPUT_FAILED"

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 51
    .local v0, "code":Ljava/lang/String;
    const-string v2, "message"

    invoke-virtual {p1, v2, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 52
    .local v2, "message":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ": "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/d0j/engine/vm/VMRemoteInputInjector;->reason:Ljava/lang/String;

    .line 53
    .end local v0    # "code":Ljava/lang/String;
    .end local v2    # "message":Ljava/lang/String;
    goto :goto_1

    .line 54
    :cond_1
    iput-object v1, p0, Lcom/d0j/engine/vm/VMRemoteInputInjector;->reason:Ljava/lang/String;

    .line 56
    :goto_1
    return-void
.end method

.method private uri()Landroid/net/Uri;
    .locals 2

    .line 29
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "content://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/d0j/engine/vm/VMRemoteInputInjector;->app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".vminput.p"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/d0j/engine/vm/VMRemoteInputInjector;->process:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public boundActivity()Ljava/lang/String;
    .locals 3

    .line 23
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "status"

    invoke-direct {p0, v1, v0}, Lcom/d0j/engine/vm/VMRemoteInputInjector;->call(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    .line 24
    .local v0, "response":Landroid/os/Bundle;
    invoke-direct {p0, v0}, Lcom/d0j/engine/vm/VMRemoteInputInjector;->check(Landroid/os/Bundle;)V

    .line 25
    const-string v1, "boundActivity"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public isReady()Z
    .locals 3

    .line 59
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "ping"

    invoke-direct {p0, v1, v0}, Lcom/d0j/engine/vm/VMRemoteInputInjector;->call(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    .line 60
    .local v0, "response":Landroid/os/Bundle;
    invoke-direct {p0, v0}, Lcom/d0j/engine/vm/VMRemoteInputInjector;->check(Landroid/os/Bundle;)V

    .line 61
    const-string v1, "ready"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/d0j/engine/vm/VMRemoteInputInjector;->reason:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v2, 0x1

    :cond_0
    return v2
.end method

.method public path(Ljava/lang/String;)Z
    .locals 4
    .param p1, "json"    # Ljava/lang/String;

    .line 78
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 79
    .local v0, "args":Landroid/os/Bundle;
    if-nez p1, :cond_0

    const-string v1, "{}"

    goto :goto_0

    :cond_0
    move-object v1, p1

    :goto_0
    const-string v2, "json"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    const-string v1, "path"

    invoke-direct {p0, v1, v0}, Lcom/d0j/engine/vm/VMRemoteInputInjector;->call(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v1

    .line 81
    .local v1, "response":Landroid/os/Bundle;
    invoke-direct {p0, v1}, Lcom/d0j/engine/vm/VMRemoteInputInjector;->check(Landroid/os/Bundle;)V

    .line 82
    const-string v2, "injected"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    return v2
.end method

.method public process()I
    .locals 1

    .line 19
    iget v0, p0, Lcom/d0j/engine/vm/VMRemoteInputInjector;->process:I

    return v0
.end method

.method public reason()Ljava/lang/String;
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/d0j/engine/vm/VMRemoteInputInjector;->reason:Ljava/lang/String;

    return-object v0
.end method

.method public swipe(FFFFJ)Z
    .locals 4
    .param p1, "x1"    # F
    .param p2, "y1"    # F
    .param p3, "x2"    # F
    .param p4, "y2"    # F
    .param p5, "durationMs"    # J

    .line 86
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 87
    .local v0, "args":Landroid/os/Bundle;
    const-string v1, "x1"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 88
    const-string v1, "y1"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 89
    const-string v1, "x2"

    invoke-virtual {v0, v1, p3}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 90
    const-string v1, "y2"

    invoke-virtual {v0, v1, p4}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 91
    const-string v1, "duration"

    invoke-virtual {v0, v1, p5, p6}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 92
    const-string v1, "swipe"

    invoke-direct {p0, v1, v0}, Lcom/d0j/engine/vm/VMRemoteInputInjector;->call(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v1

    .line 93
    .local v1, "response":Landroid/os/Bundle;
    invoke-direct {p0, v1}, Lcom/d0j/engine/vm/VMRemoteInputInjector;->check(Landroid/os/Bundle;)V

    .line 94
    const-string v2, "injected"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    return v2
.end method

.method public tap(FF)Z
    .locals 4
    .param p1, "x"    # F
    .param p2, "y"    # F

    .line 69
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 70
    .local v0, "args":Landroid/os/Bundle;
    const-string v1, "x"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 71
    const-string v1, "y"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 72
    const-string v1, "tap"

    invoke-direct {p0, v1, v0}, Lcom/d0j/engine/vm/VMRemoteInputInjector;->call(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v1

    .line 73
    .local v1, "response":Landroid/os/Bundle;
    invoke-direct {p0, v1}, Lcom/d0j/engine/vm/VMRemoteInputInjector;->check(Landroid/os/Bundle;)V

    .line 74
    const-string v2, "injected"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    return v2
.end method
