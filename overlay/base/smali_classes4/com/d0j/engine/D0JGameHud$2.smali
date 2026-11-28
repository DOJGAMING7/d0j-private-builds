.class Lcom/d0j/engine/D0JGameHud$2;
.super Ljava/lang/Object;
.source "D0JGameHud.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d0j/engine/D0JGameHud;->addSeek(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/d0j/engine/D0JGameHud;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$label:Ljava/lang/String;

.field final synthetic val$min:I

.field final synthetic val$suffix:Ljava/lang/String;

.field final synthetic val$text:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/d0j/engine/D0JGameHud;ILandroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "this$0"    # Lcom/d0j/engine/D0JGameHud;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 604
    iput-object p1, p0, Lcom/d0j/engine/D0JGameHud$2;->this$0:Lcom/d0j/engine/D0JGameHud;

    iput p2, p0, Lcom/d0j/engine/D0JGameHud$2;->val$min:I

    iput-object p3, p0, Lcom/d0j/engine/D0JGameHud$2;->val$text:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/d0j/engine/D0JGameHud$2;->val$label:Ljava/lang/String;

    iput-object p5, p0, Lcom/d0j/engine/D0JGameHud$2;->val$suffix:Ljava/lang/String;

    iput-object p6, p0, Lcom/d0j/engine/D0JGameHud$2;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 4
    .param p1, "bar"    # Landroid/widget/SeekBar;
    .param p2, "progress"    # I
    .param p3, "fromUser"    # Z

    .line 606
    if-nez p3, :cond_0

    return-void

    .line 607
    :cond_0
    iget v0, p0, Lcom/d0j/engine/D0JGameHud$2;->val$min:I

    add-int/2addr v0, p2

    .line 608
    .local v0, "next":I
    iget-object v1, p0, Lcom/d0j/engine/D0JGameHud$2;->val$text:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/d0j/engine/D0JGameHud$2;->val$label:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/d0j/engine/D0JGameHud$2;->val$suffix:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 609
    iget-object v1, p0, Lcom/d0j/engine/D0JGameHud$2;->this$0:Lcom/d0j/engine/D0JGameHud;

    invoke-static {v1}, Lcom/d0j/engine/D0JGameHud;->-$$Nest$fgetactivity(Lcom/d0j/engine/D0JGameHud;)Landroid/app/Activity;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "config_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/d0j/engine/D0JGameHud$2;->val$key:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/d0j/engine/D0JPrefs;->setString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 610
    new-instance v1, Lcom/getcapacitor/JSObject;

    invoke-direct {v1}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 612
    .local v1, "patch":Lcom/getcapacitor/JSObject;
    :try_start_0
    iget-object v2, p0, Lcom/d0j/engine/D0JGameHud$2;->val$key:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 613
    :catch_0
    move-exception v2

    :goto_0
    nop

    .line 614
    invoke-static {v1}, Lcom/d0j/engine/D0JNativePlugin;->notifyConfigChanged(Lcom/getcapacitor/JSObject;)V

    .line 615
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0
    .param p1, "bar"    # Landroid/widget/SeekBar;

    .line 616
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0
    .param p1, "bar"    # Landroid/widget/SeekBar;

    .line 617
    return-void
.end method
