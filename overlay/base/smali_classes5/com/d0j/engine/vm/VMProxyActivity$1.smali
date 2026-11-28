.class Lcom/d0j/engine/vm/VMProxyActivity$1;
.super Ljava/lang/Object;
.source "VMProxyActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d0j/engine/vm/VMProxyActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d0j/engine/vm/VMProxyActivity;


# direct methods
.method constructor <init>(Lcom/d0j/engine/vm/VMProxyActivity;)V
    .locals 0
    .param p1, "this$0"    # Lcom/d0j/engine/vm/VMProxyActivity;

    .line 58
    iput-object p1, p0, Lcom/d0j/engine/vm/VMProxyActivity$1;->this$0:Lcom/d0j/engine/vm/VMProxyActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/d0j/engine/vm/VMProxyActivity$1;->this$0:Lcom/d0j/engine/vm/VMProxyActivity;

    invoke-virtual {v0}, Lcom/d0j/engine/vm/VMProxyActivity;->finish()V

    return-void
.end method
