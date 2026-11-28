.class Lcom/d0j/engine/D0JSessionService$1;
.super Ljava/lang/Object;
.source "D0JSessionService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d0j/engine/D0JSessionService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d0j/engine/D0JSessionService;


# direct methods
.method constructor <init>(Lcom/d0j/engine/D0JSessionService;)V
    .locals 0
    .param p1, "this$0"    # Lcom/d0j/engine/D0JSessionService;

    .line 46
    iput-object p1, p0, Lcom/d0j/engine/D0JSessionService$1;->this$0:Lcom/d0j/engine/D0JSessionService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 48
    invoke-static {}, Lcom/d0j/engine/D0JSessionService;->-$$Nest$sfgetactive()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 49
    :cond_0
    iget-object v0, p0, Lcom/d0j/engine/D0JSessionService$1;->this$0:Lcom/d0j/engine/D0JSessionService;

    const-string v1, "session_active"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/d0j/engine/D0JPrefs;->getBoolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    .line 50
    iget-object v0, p0, Lcom/d0j/engine/D0JSessionService$1;->this$0:Lcom/d0j/engine/D0JSessionService;

    const-string v1, "SESSION_FLAG_CLEARED"

    invoke-static {v0, v1}, Lcom/d0j/engine/D0JSessionService;->-$$Nest$mstopSessionInternal(Lcom/d0j/engine/D0JSessionService;Ljava/lang/String;)V

    .line 51
    return-void

    .line 53
    :cond_1
    iget-object v0, p0, Lcom/d0j/engine/D0JSessionService$1;->this$0:Lcom/d0j/engine/D0JSessionService;

    invoke-static {v0}, Lcom/d0j/engine/D0JSessionService;->-$$Nest$mgameExited(Lcom/d0j/engine/D0JSessionService;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 54
    iget-object v0, p0, Lcom/d0j/engine/D0JSessionService$1;->this$0:Lcom/d0j/engine/D0JSessionService;

    invoke-static {v0}, Lcom/d0j/engine/D0JSessionService;->-$$Nest$fgetgameExitTicks(Lcom/d0j/engine/D0JSessionService;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lcom/d0j/engine/D0JSessionService;->-$$Nest$fputgameExitTicks(Lcom/d0j/engine/D0JSessionService;I)V

    .line 55
    iget-object v0, p0, Lcom/d0j/engine/D0JSessionService$1;->this$0:Lcom/d0j/engine/D0JSessionService;

    invoke-static {v0}, Lcom/d0j/engine/D0JSessionService;->-$$Nest$fgetgameExitTicks(Lcom/d0j/engine/D0JSessionService;)I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_3

    .line 56
    iget-object v0, p0, Lcom/d0j/engine/D0JSessionService$1;->this$0:Lcom/d0j/engine/D0JSessionService;

    const-string v1, "GAME_EXITED"

    invoke-static {v0, v1}, Lcom/d0j/engine/D0JSessionService;->-$$Nest$mstopSessionInternal(Lcom/d0j/engine/D0JSessionService;Ljava/lang/String;)V

    .line 57
    return-void

    .line 60
    :cond_2
    iget-object v0, p0, Lcom/d0j/engine/D0JSessionService$1;->this$0:Lcom/d0j/engine/D0JSessionService;

    invoke-static {v0, v2}, Lcom/d0j/engine/D0JSessionService;->-$$Nest$fputgameExitTicks(Lcom/d0j/engine/D0JSessionService;I)V

    .line 62
    :cond_3
    iget-object v0, p0, Lcom/d0j/engine/D0JSessionService$1;->this$0:Lcom/d0j/engine/D0JSessionService;

    invoke-static {v0}, Lcom/d0j/engine/D0JSessionService;->-$$Nest$fgetmain(Lcom/d0j/engine/D0JSessionService;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 63
    return-void
.end method
