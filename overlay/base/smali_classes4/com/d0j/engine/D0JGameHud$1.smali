.class Lcom/d0j/engine/D0JGameHud$1;
.super Landroid/content/BroadcastReceiver;
.source "D0JGameHud.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d0j/engine/D0JGameHud;->installReceiver()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d0j/engine/D0JGameHud;


# direct methods
.method constructor <init>(Lcom/d0j/engine/D0JGameHud;)V
    .locals 0
    .param p1, "this$0"    # Lcom/d0j/engine/D0JGameHud;

    .line 71
    iput-object p1, p0, Lcom/d0j/engine/D0JGameHud$1;->this$0:Lcom/d0j/engine/D0JGameHud;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 73
    if-nez p2, :cond_0

    return-void

    .line 74
    :cond_0
    iget-object v0, p0, Lcom/d0j/engine/D0JGameHud$1;->this$0:Lcom/d0j/engine/D0JGameHud;

    invoke-static {v0}, Lcom/d0j/engine/D0JGameHud;->-$$Nest$fgetlines(Lcom/d0j/engine/D0JGameHud;)Lcom/d0j/engine/D0JLineLayer;

    move-result-object v0

    const-string v1, "json"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/d0j/engine/D0JLineLayer;->setSpecs(Ljava/lang/String;)V

    .line 75
    return-void
.end method
