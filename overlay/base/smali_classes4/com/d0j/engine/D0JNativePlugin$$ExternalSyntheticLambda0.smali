.class public final synthetic Lcom/d0j/engine/D0JNativePlugin$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/d0j/engine/D0JNativePlugin;

.field public final synthetic f$1:Lcom/getcapacitor/PluginCall;

.field public final synthetic f$2:Landroid/content/Intent;


# direct methods
.method public synthetic constructor <init>(Lcom/d0j/engine/D0JNativePlugin;Lcom/getcapacitor/PluginCall;Landroid/content/Intent;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/d0j/engine/D0JNativePlugin$$ExternalSyntheticLambda0;->f$0:Lcom/d0j/engine/D0JNativePlugin;

    iput-object p2, p0, Lcom/d0j/engine/D0JNativePlugin$$ExternalSyntheticLambda0;->f$1:Lcom/getcapacitor/PluginCall;

    iput-object p3, p0, Lcom/d0j/engine/D0JNativePlugin$$ExternalSyntheticLambda0;->f$2:Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/d0j/engine/D0JNativePlugin$$ExternalSyntheticLambda0;->f$0:Lcom/d0j/engine/D0JNativePlugin;

    iget-object v1, p0, Lcom/d0j/engine/D0JNativePlugin$$ExternalSyntheticLambda0;->f$1:Lcom/getcapacitor/PluginCall;

    iget-object v2, p0, Lcom/d0j/engine/D0JNativePlugin$$ExternalSyntheticLambda0;->f$2:Landroid/content/Intent;

    invoke-static {v0, v1, v2}, Lcom/d0j/engine/D0JNativePlugin;->$r8$lambda$bvWBaS8dHSPMXIaxp157BHlH9bU(Lcom/d0j/engine/D0JNativePlugin;Lcom/getcapacitor/PluginCall;Landroid/content/Intent;)V

    return-void
.end method
