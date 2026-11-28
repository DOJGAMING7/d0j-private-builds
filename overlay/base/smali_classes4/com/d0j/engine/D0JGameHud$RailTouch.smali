.class final Lcom/d0j/engine/D0JGameHud$RailTouch;
.super Ljava/lang/Object;
.source "D0JGameHud.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d0j/engine/D0JGameHud;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "RailTouch"
.end annotation


# instance fields
.field private downX:F

.field private downY:F

.field private final params:Landroid/widget/FrameLayout$LayoutParams;

.field private startX:I

.field private startY:I

.field private final target:Landroid/view/View;

.field final synthetic this$0:Lcom/d0j/engine/D0JGameHud;


# direct methods
.method constructor <init>(Lcom/d0j/engine/D0JGameHud;Landroid/view/View;Landroid/widget/FrameLayout$LayoutParams;)V
    .locals 0
    .param p2, "target"    # Landroid/view/View;
    .param p3, "params"    # Landroid/widget/FrameLayout$LayoutParams;

    .line 659
    iput-object p1, p0, Lcom/d0j/engine/D0JGameHud$RailTouch;->this$0:Lcom/d0j/engine/D0JGameHud;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 660
    iput-object p2, p0, Lcom/d0j/engine/D0JGameHud$RailTouch;->target:Landroid/view/View;

    .line 661
    iput-object p3, p0, Lcom/d0j/engine/D0JGameHud$RailTouch;->params:Landroid/widget/FrameLayout$LayoutParams;

    .line 662
    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 8
    .param p1, "view"    # Landroid/view/View;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .line 665
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    .line 684
    return v2

    .line 673
    :pswitch_0
    iget-object v0, p0, Lcom/d0j/engine/D0JGameHud$RailTouch;->this$0:Lcom/d0j/engine/D0JGameHud;

    invoke-static {v0}, Lcom/d0j/engine/D0JGameHud;->-$$Nest$fgetdecor(Lcom/d0j/engine/D0JGameHud;)Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v0

    iget-object v3, p0, Lcom/d0j/engine/D0JGameHud$RailTouch;->target:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    sub-int/2addr v0, v3

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 674
    .local v0, "maxX":I
    iget-object v3, p0, Lcom/d0j/engine/D0JGameHud$RailTouch;->this$0:Lcom/d0j/engine/D0JGameHud;

    invoke-static {v3}, Lcom/d0j/engine/D0JGameHud;->-$$Nest$fgetdecor(Lcom/d0j/engine/D0JGameHud;)Landroid/view/ViewGroup;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getHeight()I

    move-result v3

    iget-object v4, p0, Lcom/d0j/engine/D0JGameHud$RailTouch;->target:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 675
    .local v3, "maxY":I
    iget-object v4, p0, Lcom/d0j/engine/D0JGameHud$RailTouch;->params:Landroid/widget/FrameLayout$LayoutParams;

    iget v5, p0, Lcom/d0j/engine/D0JGameHud$RailTouch;->startX:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v6

    iget v7, p0, Lcom/d0j/engine/D0JGameHud$RailTouch;->downX:F

    sub-float/2addr v6, v7

    float-to-int v6, v6

    add-int/2addr v5, v6

    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    iput v5, v4, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 676
    iget-object v4, p0, Lcom/d0j/engine/D0JGameHud$RailTouch;->params:Landroid/widget/FrameLayout$LayoutParams;

    iget v5, p0, Lcom/d0j/engine/D0JGameHud$RailTouch;->startY:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v6

    iget v7, p0, Lcom/d0j/engine/D0JGameHud$RailTouch;->downY:F

    sub-float/2addr v6, v7

    float-to-int v6, v6

    add-int/2addr v5, v6

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v4, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 677
    iget-object v2, p0, Lcom/d0j/engine/D0JGameHud$RailTouch;->target:Landroid/view/View;

    iget-object v4, p0, Lcom/d0j/engine/D0JGameHud$RailTouch;->params:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v2, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 678
    return v1

    .line 680
    .end local v0    # "maxX":I
    .end local v3    # "maxY":I
    :pswitch_1
    iget-object v0, p0, Lcom/d0j/engine/D0JGameHud$RailTouch;->this$0:Lcom/d0j/engine/D0JGameHud;

    invoke-static {v0}, Lcom/d0j/engine/D0JGameHud;->-$$Nest$fgetactivity(Lcom/d0j/engine/D0JGameHud;)Landroid/app/Activity;

    move-result-object v0

    iget-object v2, p0, Lcom/d0j/engine/D0JGameHud$RailTouch;->params:Landroid/widget/FrameLayout$LayoutParams;

    iget v2, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    const-string v3, "float_x"

    invoke-static {v0, v3, v2}, Lcom/d0j/engine/D0JPrefs;->setInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 681
    iget-object v0, p0, Lcom/d0j/engine/D0JGameHud$RailTouch;->this$0:Lcom/d0j/engine/D0JGameHud;

    invoke-static {v0}, Lcom/d0j/engine/D0JGameHud;->-$$Nest$fgetactivity(Lcom/d0j/engine/D0JGameHud;)Landroid/app/Activity;

    move-result-object v0

    iget-object v2, p0, Lcom/d0j/engine/D0JGameHud$RailTouch;->params:Landroid/widget/FrameLayout$LayoutParams;

    iget v2, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    const-string v3, "float_y"

    invoke-static {v0, v3, v2}, Lcom/d0j/engine/D0JPrefs;->setInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 682
    return v1

    .line 667
    :pswitch_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/d0j/engine/D0JGameHud$RailTouch;->downX:F

    .line 668
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iput v0, p0, Lcom/d0j/engine/D0JGameHud$RailTouch;->downY:F

    .line 669
    iget-object v0, p0, Lcom/d0j/engine/D0JGameHud$RailTouch;->params:Landroid/widget/FrameLayout$LayoutParams;

    iget v0, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iput v0, p0, Lcom/d0j/engine/D0JGameHud$RailTouch;->startX:I

    .line 670
    iget-object v0, p0, Lcom/d0j/engine/D0JGameHud$RailTouch;->params:Landroid/widget/FrameLayout$LayoutParams;

    iget v0, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iput v0, p0, Lcom/d0j/engine/D0JGameHud$RailTouch;->startY:I

    .line 671
    return v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
