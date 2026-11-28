.class public final Lcom/d0j/engine/D0JGameHud;
.super Ljava/lang/Object;
.source "D0JGameHud.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d0j/engine/D0JGameHud$RailTouch;
    }
.end annotation


# static fields
.field public static final ACTION_LINES:Ljava/lang/String; = "com.d0j.engine.action.GAME_LINES"

.field private static currentRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/d0j/engine/D0JGameHud;",
            ">;"
        }
    .end annotation
.end field

.field private static hostRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final activity:Landroid/app/Activity;

.field private final container:Landroid/widget/FrameLayout;

.field private final decor:Landroid/view/ViewGroup;

.field private lineReceiver:Landroid/content/BroadcastReceiver;

.field private lines:Lcom/d0j/engine/D0JLineLayer;

.field private menu:Landroid/view/View;

.field private menuContent:Landroid/widget/LinearLayout;

.field private menuTab:Ljava/lang/String;

.field private playButton:Landroid/widget/Button;

.field private queueButton:Landroid/widget/Button;

.field private rail:Landroid/view/View;

.field private sessionPackage:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$DNJzYV9Fd3EoO5HuZiqfVkv7t6M(Lcom/d0j/engine/D0JGameHud;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/d0j/engine/D0JGameHud;->lambda$installRail$0(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$NNELJbrboP4xyl1vdY953a1tup4(Lcom/d0j/engine/D0JGameHud;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/d0j/engine/D0JGameHud;->lambda$tabButton$3(Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$TkbqBDwwFfHy5v7O7CIPJzvW_G8(Lcom/d0j/engine/D0JGameHud;Ljava/lang/String;Landroid/widget/CompoundButton;Z)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/d0j/engine/D0JGameHud;->lambda$addToggle$5(Ljava/lang/String;Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$US8h_yxUzseR0rV-KYAFlmGXwCg(Lcom/d0j/engine/D0JGameHud;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/d0j/engine/D0JGameHud;->lambda$addAction$4(Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$XzGV6pksAQr5Fkd8-Fnst-b0FAU(Lcom/d0j/engine/D0JGameHud;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/d0j/engine/D0JGameHud;->lambda$quickButton$1(Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$v6xn0cedFWR9LwwBd4CkHQMgO8Y(Lcom/d0j/engine/D0JGameHud;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/d0j/engine/D0JGameHud;->lambda$addChoice$6(Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$zuVDwR7dAW_olJaxBGg6iAR0Khg(Lcom/d0j/engine/D0JGameHud;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/d0j/engine/D0JGameHud;->lambda$showMenu$2(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetactivity(Lcom/d0j/engine/D0JGameHud;)Landroid/app/Activity;
    .locals 0

    iget-object p0, p0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdecor(Lcom/d0j/engine/D0JGameHud;)Landroid/view/ViewGroup;
    .locals 0

    iget-object p0, p0, Lcom/d0j/engine/D0JGameHud;->decor:Landroid/view/ViewGroup;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlines(Lcom/d0j/engine/D0JGameHud;)Lcom/d0j/engine/D0JLineLayer;
    .locals 0

    iget-object p0, p0, Lcom/d0j/engine/D0JGameHud;->lines:Lcom/d0j/engine/D0JLineLayer;

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 40
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/d0j/engine/D0JGameHud;->hostRef:Ljava/lang/ref/WeakReference;

    .line 41
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/d0j/engine/D0JGameHud;->currentRef:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 4
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "packageName"    # Ljava/lang/String;

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    const-string v0, "status"

    iput-object v0, p0, Lcom/d0j/engine/D0JGameHud;->menuTab:Ljava/lang/String;

    .line 53
    const-string v0, "com.miniclip.eightballpool"

    iput-object v0, p0, Lcom/d0j/engine/D0JGameHud;->sessionPackage:Ljava/lang/String;

    .line 57
    iput-object p1, p0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    .line 58
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/d0j/engine/D0JGameHud;->decor:Landroid/view/ViewGroup;

    .line 59
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/d0j/engine/D0JGameHud;->sessionPackage:Ljava/lang/String;

    .line 60
    :cond_0
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/d0j/engine/D0JGameHud;->container:Landroid/widget/FrameLayout;

    .line 61
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 62
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 64
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 65
    invoke-direct {p0}, Lcom/d0j/engine/D0JGameHud;->installLines()V

    .line 66
    invoke-direct {p0}, Lcom/d0j/engine/D0JGameHud;->installRail()V

    .line 67
    invoke-direct {p0}, Lcom/d0j/engine/D0JGameHud;->installReceiver()V

    .line 68
    return-void
.end method

.method private addAction(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "hint"    # Ljava/lang/String;
    .param p3, "command"    # Ljava/lang/String;

    .line 501
    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 502
    .local v0, "button":Landroid/widget/Button;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 503
    const/16 v1, 0xa

    invoke-direct {p0, v1}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v2

    const/4 v3, 0x7

    invoke-direct {p0, v3}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v5, v3}, Landroid/widget/Button;->setPadding(IIII)V

    .line 504
    const/4 v2, 0x2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {v0, v2, v3}, Landroid/widget/Button;->setTextSize(IF)V

    .line 505
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 506
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 507
    const-string v2, "#1B1B1F"

    const-string v3, "#3BD62B"

    invoke-direct {p0, v2, v3, v1}, Lcom/d0j/engine/D0JGameHud;->box(Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 508
    const-string v1, "#7CFC3A"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 509
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 511
    .local v1, "lp":Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, 0x4

    invoke-direct {p0, v2}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 512
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 513
    new-instance v2, Lcom/d0j/engine/D0JGameHud$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, p3}, Lcom/d0j/engine/D0JGameHud$$ExternalSyntheticLambda3;-><init>(Lcom/d0j/engine/D0JGameHud;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 522
    iget-object v2, p0, Lcom/d0j/engine/D0JGameHud;->menuContent:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 523
    return-void
.end method

.method private addChoice(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 16
    .param p1, "label"    # Ljava/lang/String;
    .param p2, "key"    # Ljava/lang/String;
    .param p3, "options"    # [Ljava/lang/String;

    .line 549
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    invoke-direct/range {p0 .. p0}, Lcom/d0j/engine/D0JGameHud;->row()Landroid/widget/LinearLayout;

    move-result-object v3

    .line 550
    .local v3, "wrap":Landroid/widget/LinearLayout;
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 551
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, v0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 552
    .local v4, "text":Landroid/widget/TextView;
    move-object/from16 v5, p1

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 553
    const-string v6, "#F2F2F5"

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 554
    const/high16 v6, 0x41300000    # 11.0f

    const/4 v7, 0x2

    invoke-virtual {v4, v7, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 555
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 556
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v8, v0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-direct {v6, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 557
    .local v6, "chips":Landroid/widget/LinearLayout;
    const/4 v8, 0x0

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 558
    iget-object v9, v0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    aget-object v10, v2, v8

    invoke-static {v9, v1, v10}, Lcom/d0j/engine/D0JPrefs;->getConfigString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 559
    .local v9, "current":Ljava/lang/String;
    array-length v10, v2

    const/4 v11, 0x0

    :goto_0
    if-ge v11, v10, :cond_3

    aget-object v12, v2, v11

    .line 560
    .local v12, "option":Ljava/lang/String;
    new-instance v13, Landroid/widget/Button;

    iget-object v14, v0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-direct {v13, v14}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 561
    .local v13, "chip":Landroid/widget/Button;
    invoke-virtual {v13, v8}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 562
    invoke-virtual {v13, v8}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 563
    invoke-virtual {v13, v8}, Landroid/widget/Button;->setMinHeight(I)V

    .line 564
    const/4 v14, 0x7

    invoke-direct {v0, v14}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v15

    const/4 v8, 0x3

    invoke-direct {v0, v8}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v7

    invoke-direct {v0, v14}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v14

    invoke-direct {v0, v8}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v8

    invoke-virtual {v13, v15, v7, v14, v8}, Landroid/widget/Button;->setPadding(IIII)V

    .line 565
    const/high16 v7, 0x41100000    # 9.0f

    const/4 v8, 0x2

    invoke-virtual {v13, v8, v7}, Landroid/widget/Button;->setTextSize(IF)V

    .line 566
    invoke-virtual {v13, v12}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 567
    invoke-virtual {v12, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    .line 568
    .local v7, "on":Z
    if-eqz v7, :cond_0

    const-string v14, "#232326"

    goto :goto_1

    :cond_0
    const-string v14, "#1D1D21"

    :goto_1
    if-eqz v7, :cond_1

    const-string v15, "#3BD62B"

    goto :goto_2

    :cond_1
    const-string v15, "#303036"

    :goto_2
    const/16 v8, 0x8

    invoke-direct {v0, v14, v15, v8}, Lcom/d0j/engine/D0JGameHud;->box(Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v13, v8}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 569
    if-eqz v7, :cond_2

    const-string v8, "#7CFC3A"

    goto :goto_3

    :cond_2
    const-string v8, "#D8D8DE"

    :goto_3
    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v13, v8}, Landroid/widget/Button;->setTextColor(I)V

    .line 570
    new-instance v8, Lcom/d0j/engine/D0JGameHud$$ExternalSyntheticLambda4;

    invoke-direct {v8, v0, v1, v12}, Lcom/d0j/engine/D0JGameHud$$ExternalSyntheticLambda4;-><init>(Lcom/d0j/engine/D0JGameHud;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v13, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 579
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v8, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 581
    .local v8, "lp":Landroid/widget/LinearLayout$LayoutParams;
    const/4 v14, 0x5

    invoke-direct {v0, v14}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v14

    iput v14, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 582
    invoke-virtual {v6, v13, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 559
    .end local v7    # "on":Z
    .end local v8    # "lp":Landroid/widget/LinearLayout$LayoutParams;
    .end local v12    # "option":Ljava/lang/String;
    .end local v13    # "chip":Landroid/widget/Button;
    add-int/lit8 v11, v11, 0x1

    const/4 v7, 0x2

    const/4 v8, 0x0

    goto :goto_0

    .line 584
    :cond_3
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 585
    iget-object v7, v0, Lcom/d0j/engine/D0JGameHud;->menuContent:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 586
    return-void
.end method

.method private addInfo(Ljava/lang/String;)V
    .locals 6
    .param p1, "text"    # Ljava/lang/String;

    .line 487
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 488
    .local v0, "view":Landroid/widget/TextView;
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 489
    const-string v1, "#B4B4BC"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 490
    const/4 v1, 0x2

    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 491
    const/16 v1, 0xa

    invoke-direct {p0, v1}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v2

    const/4 v3, 0x7

    invoke-direct {p0, v3}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v5, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 492
    const-string v2, "#19191D"

    const-string v3, "#292930"

    invoke-direct {p0, v2, v3, v1}, Lcom/d0j/engine/D0JGameHud;->box(Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 493
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 495
    .local v1, "lp":Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, 0x4

    invoke-direct {p0, v2}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 496
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 497
    iget-object v2, p0, Lcom/d0j/engine/D0JGameHud;->menuContent:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 498
    return-void
.end method

.method private addSection(Ljava/lang/String;)V
    .locals 6
    .param p1, "title"    # Ljava/lang/String;

    .line 471
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 472
    .local v0, "view":Landroid/widget/TextView;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u258d "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 473
    const-string v1, "#F2F2F5"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 474
    const/4 v1, 0x2

    const/high16 v2, 0x41300000    # 11.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 475
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 476
    const/16 v1, 0xa

    invoke-direct {p0, v1}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v2

    const/16 v3, 0x9

    invoke-direct {p0, v3}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v5, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 477
    const-string v2, "#202024"

    const-string v3, "#303036"

    invoke-direct {p0, v2, v3, v1}, Lcom/d0j/engine/D0JGameHud;->box(Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 478
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 480
    .local v1, "lp":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v2, 0x8

    invoke-direct {p0, v2}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 481
    const/4 v2, 0x4

    invoke-direct {p0, v2}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 482
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 483
    iget-object v2, p0, Lcom/d0j/engine/D0JGameHud;->menuContent:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 484
    return-void
.end method

.method private addSeek(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V
    .locals 17
    .param p1, "label"    # Ljava/lang/String;
    .param p2, "key"    # Ljava/lang/String;
    .param p3, "min"    # I
    .param p4, "max"    # I
    .param p5, "fallback"    # I
    .param p6, "suffix"    # Ljava/lang/String;

    .line 589
    move-object/from16 v8, p0

    invoke-direct/range {p0 .. p0}, Lcom/d0j/engine/D0JGameHud;->row()Landroid/widget/LinearLayout;

    move-result-object v9

    .line 590
    .local v9, "wrap":Landroid/widget/LinearLayout;
    const/4 v0, 0x1

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 591
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, v8, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v10, v0

    .line 592
    .local v10, "text":Landroid/widget/TextView;
    iget-object v0, v8, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-static/range {p5 .. p5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v11, p2

    invoke-static {v0, v11, v1}, Lcom/d0j/engine/D0JPrefs;->getConfigString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 593
    .local v12, "raw":Ljava/lang/String;
    move/from16 v1, p5

    .line 595
    .local v1, "value":I
    :try_start_0
    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move v1, v0

    .line 596
    goto :goto_0

    :catch_0
    move-exception v0

    move v0, v1

    .line 597
    .end local v1    # "value":I
    .local v0, "value":I
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v13, p1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v14, p6

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 598
    const-string v1, "#F2F2F5"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 599
    const/4 v1, 0x2

    const/high16 v2, 0x41300000    # 11.0f

    invoke-virtual {v10, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 600
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 601
    new-instance v1, Landroid/widget/SeekBar;

    iget-object v2, v8, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    move-object v15, v1

    .line 602
    .local v15, "seek":Landroid/widget/SeekBar;
    sub-int v1, p4, p3

    invoke-virtual {v15, v1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 603
    sub-int v1, p4, p3

    sub-int v2, v0, p3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v15, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 604
    new-instance v7, Lcom/d0j/engine/D0JGameHud$2;

    move-object v1, v7

    move-object/from16 v2, p0

    move/from16 v3, p3

    move-object v4, v10

    move-object/from16 v5, p1

    move-object/from16 v6, p6

    move/from16 v16, v0

    move-object v0, v7

    .end local v0    # "value":I
    .local v16, "value":I
    move-object/from16 v7, p2

    invoke-direct/range {v1 .. v7}, Lcom/d0j/engine/D0JGameHud$2;-><init>(Lcom/d0j/engine/D0JGameHud;ILandroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v15, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 619
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 621
    iget-object v0, v8, Lcom/d0j/engine/D0JGameHud;->menuContent:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 622
    return-void
.end method

.method private addToggle(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 6
    .param p1, "label"    # Ljava/lang/String;
    .param p2, "key"    # Ljava/lang/String;
    .param p3, "fallback"    # Z

    .line 526
    invoke-direct {p0}, Lcom/d0j/engine/D0JGameHud;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 527
    .local v0, "row":Landroid/widget/LinearLayout;
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 528
    .local v1, "text":Landroid/widget/TextView;
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 529
    const-string v2, "#F2F2F5"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 530
    const/4 v2, 0x2

    const/high16 v3, 0x41300000    # 11.0f

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 531
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-direct {v2, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 533
    new-instance v2, Landroid/widget/Switch;

    iget-object v3, p0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 534
    .local v2, "toggle":Landroid/widget/Switch;
    iget-object v3, p0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-static {v3, p2, p3}, Lcom/d0j/engine/D0JPrefs;->getConfigBoolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/Switch;->setChecked(Z)V

    .line 535
    new-instance v3, Lcom/d0j/engine/D0JGameHud$$ExternalSyntheticLambda6;

    invoke-direct {v3, p0, p2}, Lcom/d0j/engine/D0JGameHud$$ExternalSyntheticLambda6;-><init>(Lcom/d0j/engine/D0JGameHud;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 544
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 545
    iget-object v3, p0, Lcom/d0j/engine/D0JGameHud;->menuContent:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 546
    return-void
.end method

.method public static declared-synchronized attach(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 5
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "packageName"    # Ljava/lang/String;

    const-class v0, Lcom/d0j/engine/D0JGameHud;

    monitor-enter v0

    .line 90
    if-nez p0, :cond_0

    monitor-exit v0

    return-void

    .line 91
    :cond_0
    :try_start_0
    sget-object v1, Lcom/d0j/engine/D0JGameHud;->currentRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/d0j/engine/D0JGameHud;

    .line 92
    .local v1, "existing":Lcom/d0j/engine/D0JGameHud;
    sget-object v2, Lcom/d0j/engine/D0JGameHud;->hostRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/Activity;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 93
    .local v2, "oldHost":Landroid/app/Activity;
    if-eqz v1, :cond_1

    if-ne v2, p0, :cond_1

    monitor-exit v0

    return-void

    .line 94
    :cond_1
    if-eqz v1, :cond_2

    :try_start_1
    invoke-direct {v1}, Lcom/d0j/engine/D0JGameHud;->removeViews()V

    .line 95
    :cond_2
    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v3, Lcom/d0j/engine/D0JGameHud;->hostRef:Ljava/lang/ref/WeakReference;

    .line 96
    new-instance v3, Lcom/d0j/engine/D0JGameHud;

    invoke-direct {v3, p0, p1}, Lcom/d0j/engine/D0JGameHud;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    .line 97
    .local v3, "next":Lcom/d0j/engine/D0JGameHud;
    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v4, Lcom/d0j/engine/D0JGameHud;->currentRef:Ljava/lang/ref/WeakReference;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 98
    monitor-exit v0

    return-void

    .line 89
    .end local v1    # "existing":Lcom/d0j/engine/D0JGameHud;
    .end local v2    # "oldHost":Landroid/app/Activity;
    .end local v3    # "next":Lcom/d0j/engine/D0JGameHud;
    .end local p0    # "activity":Landroid/app/Activity;
    .end local p1    # "packageName":Ljava/lang/String;
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private box(Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;
    .locals 3
    .param p1, "fill"    # Ljava/lang/String;
    .param p2, "stroke"    # Ljava/lang/String;
    .param p3, "radius"    # I

    .line 638
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 639
    .local v0, "drawable":Landroid/graphics/drawable/GradientDrawable;
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 640
    invoke-direct {p0, p3}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 641
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 642
    return-object v0
.end method

.method public static clearLines()V
    .locals 2

    .line 129
    sget-object v0, Lcom/d0j/engine/D0JGameHud;->currentRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/d0j/engine/D0JGameHud;

    .line 130
    .local v0, "hud":Lcom/d0j/engine/D0JGameHud;
    if-eqz v0, :cond_0

    iget-object v1, v0, Lcom/d0j/engine/D0JGameHud;->lines:Lcom/d0j/engine/D0JLineLayer;

    invoke-virtual {v1}, Lcom/d0j/engine/D0JLineLayer;->clear()V

    .line 131
    :cond_0
    return-void
.end method

.method public static declared-synchronized detach(Landroid/app/Activity;)V
    .locals 5
    .param p0, "activity"    # Landroid/app/Activity;

    const-class v0, Lcom/d0j/engine/D0JGameHud;

    monitor-enter v0

    .line 101
    :try_start_0
    sget-object v1, Lcom/d0j/engine/D0JGameHud;->hostRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 102
    .local v1, "host":Landroid/app/Activity;
    if-eqz p0, :cond_0

    if-eqz v1, :cond_0

    if-eq v1, p0, :cond_0

    monitor-exit v0

    return-void

    .line 103
    :cond_0
    :try_start_1
    sget-object v2, Lcom/d0j/engine/D0JGameHud;->currentRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/d0j/engine/D0JGameHud;

    .line 104
    .local v2, "current":Lcom/d0j/engine/D0JGameHud;
    if-eqz v2, :cond_1

    invoke-direct {v2}, Lcom/d0j/engine/D0JGameHud;->removeViews()V

    .line 105
    :cond_1
    new-instance v3, Ljava/lang/ref/WeakReference;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v3, Lcom/d0j/engine/D0JGameHud;->hostRef:Ljava/lang/ref/WeakReference;

    .line 106
    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, v4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v3, Lcom/d0j/engine/D0JGameHud;->currentRef:Ljava/lang/ref/WeakReference;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 107
    monitor-exit v0

    return-void

    .line 100
    .end local v1    # "host":Landroid/app/Activity;
    .end local v2    # "current":Lcom/d0j/engine/D0JGameHud;
    .end local p0    # "activity":Landroid/app/Activity;
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private dp(I)I
    .locals 3
    .param p1, "value"    # I

    .line 646
    int-to-float v0, p1

    iget-object v1, p0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    .line 647
    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 646
    const/4 v2, 0x1

    invoke-static {v2, v0, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private installLines()V
    .locals 4

    .line 150
    new-instance v0, Lcom/d0j/engine/D0JLineLayer;

    iget-object v1, p0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/d0j/engine/D0JLineLayer;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/d0j/engine/D0JGameHud;->lines:Lcom/d0j/engine/D0JLineLayer;

    .line 151
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/d0j/engine/D0JLineLayer;->setWillNotDraw(Z)V

    .line 152
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v0, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 154
    .local v0, "lp":Landroid/widget/FrameLayout$LayoutParams;
    iget-object v2, p0, Lcom/d0j/engine/D0JGameHud;->container:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/d0j/engine/D0JGameHud;->lines:Lcom/d0j/engine/D0JLineLayer;

    invoke-virtual {v2, v3, v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 155
    return-void
.end method

.method private installRail()V
    .locals 8

    .line 158
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 159
    .local v0, "railView":Landroid/widget/LinearLayout;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 160
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 161
    const/4 v1, 0x4

    invoke-direct {p0, v1}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 162
    const-string v1, "#303038"

    const/16 v2, 0x12

    const-string v3, "#121215"

    invoke-direct {p0, v3, v1, v2}, Lcom/d0j/engine/D0JGameHud;->box(Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 164
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 165
    .local v1, "handle":Landroid/widget/TextView;
    const-string v2, "SNAKE"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 166
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 167
    const-string v3, "#3BD62B"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 168
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 169
    const/high16 v3, 0x41000000    # 8.0f

    const/4 v4, 0x2

    invoke-virtual {v1, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 170
    const v3, 0x3da3d70a    # 0.08f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 171
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 172
    const/16 v5, 0x14

    invoke-direct {p0, v5}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {v3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 171
    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 174
    const-string v3, "PLAY"

    const-string v5, "autoPlay"

    invoke-direct {p0, v3, v5}, Lcom/d0j/engine/D0JGameHud;->quickButton(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    iput-object v3, p0, Lcom/d0j/engine/D0JGameHud;->playButton:Landroid/widget/Button;

    .line 175
    const-string v3, "QUEUE"

    const-string v5, "autoQueue"

    invoke-direct {p0, v3, v5}, Lcom/d0j/engine/D0JGameHud;->quickButton(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    iput-object v3, p0, Lcom/d0j/engine/D0JGameHud;->queueButton:Landroid/widget/Button;

    .line 176
    const-string v3, "MENU"

    const/4 v5, 0x0

    invoke-direct {p0, v3, v5}, Lcom/d0j/engine/D0JGameHud;->quickButton(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    .line 177
    .local v3, "menuButton":Landroid/widget/Button;
    new-instance v5, Lcom/d0j/engine/D0JGameHud$$ExternalSyntheticLambda0;

    invoke-direct {v5, p0}, Lcom/d0j/engine/D0JGameHud$$ExternalSyntheticLambda0;-><init>(Lcom/d0j/engine/D0JGameHud;)V

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 179
    iget-object v5, p0, Lcom/d0j/engine/D0JGameHud;->playButton:Landroid/widget/Button;

    invoke-direct {p0}, Lcom/d0j/engine/D0JGameHud;->rowParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 180
    iget-object v5, p0, Lcom/d0j/engine/D0JGameHud;->queueButton:Landroid/widget/Button;

    invoke-direct {p0}, Lcom/d0j/engine/D0JGameHud;->rowParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 181
    invoke-direct {p0}, Lcom/d0j/engine/D0JGameHud;->rowParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 183
    new-instance v5, Landroid/widget/TextView;

    iget-object v6, p0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-direct {v5, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 184
    .local v5, "marker":Landroid/widget/TextView;
    const-string v6, "LOCAL PREVIEW\nSIMULATED"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 185
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 186
    const/high16 v2, 0x40e00000    # 7.0f

    invoke-virtual {v5, v4, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 187
    const-string v2, "#9A9AA2"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 188
    invoke-direct {p0}, Lcom/d0j/engine/D0JGameHud;->rowParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 190
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 191
    const/16 v4, 0x42

    invoke-direct {p0, v4}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v4

    const/4 v6, -0x2

    invoke-direct {v2, v4, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 192
    .local v2, "lp":Landroid/widget/FrameLayout$LayoutParams;
    const v4, 0x800033

    iput v4, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 193
    iget-object v4, p0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    const/16 v6, 0x8

    invoke-direct {p0, v6}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v6

    const-string v7, "float_x"

    invoke-static {v4, v7, v6}, Lcom/d0j/engine/D0JPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    iput v4, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 194
    iget-object v4, p0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    const/16 v6, 0x46

    invoke-direct {p0, v6}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v6

    const-string v7, "float_y"

    invoke-static {v4, v7, v6}, Lcom/d0j/engine/D0JPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    iput v4, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 195
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 196
    new-instance v4, Lcom/d0j/engine/D0JGameHud$RailTouch;

    invoke-direct {v4, p0, v0, v2}, Lcom/d0j/engine/D0JGameHud$RailTouch;-><init>(Lcom/d0j/engine/D0JGameHud;Landroid/view/View;Landroid/widget/FrameLayout$LayoutParams;)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 197
    iget-object v4, p0, Lcom/d0j/engine/D0JGameHud;->container:Landroid/widget/FrameLayout;

    invoke-virtual {v4, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 198
    iput-object v0, p0, Lcom/d0j/engine/D0JGameHud;->rail:Landroid/view/View;

    .line 199
    invoke-direct {p0}, Lcom/d0j/engine/D0JGameHud;->styleQuickButtons()V

    .line 200
    return-void
.end method

.method private installReceiver()V
    .locals 4

    .line 71
    new-instance v0, Lcom/d0j/engine/D0JGameHud$1;

    invoke-direct {v0, p0}, Lcom/d0j/engine/D0JGameHud$1;-><init>(Lcom/d0j/engine/D0JGameHud;)V

    iput-object v0, p0, Lcom/d0j/engine/D0JGameHud;->lineReceiver:Landroid/content/BroadcastReceiver;

    .line 77
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "com.d0j.engine.action.GAME_LINES"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 79
    .local v0, "filter":Landroid/content/IntentFilter;
    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_0

    .line 80
    iget-object v1, p0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/d0j/engine/D0JGameHud;->lineReceiver:Landroid/content/BroadcastReceiver;

    const/4 v3, 0x4

    invoke-virtual {v1, v2, v0, v3}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_0

    .line 82
    :cond_0
    iget-object v1, p0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/d0j/engine/D0JGameHud;->lineReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 86
    :goto_0
    goto :goto_1

    .line 84
    :catch_0
    move-exception v1

    .line 85
    .local v1, "ignored":Ljava/lang/Exception;
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/d0j/engine/D0JGameHud;->lineReceiver:Landroid/content/BroadcastReceiver;

    .line 87
    .end local v1    # "ignored":Ljava/lang/Exception;
    :goto_1
    return-void
.end method

.method public static isAttached()Z
    .locals 1

    .line 109
    sget-object v0, Lcom/d0j/engine/D0JGameHud;->currentRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private synthetic lambda$addAction$4(Ljava/lang/String;Landroid/view/View;)V
    .locals 4
    .param p1, "command"    # Ljava/lang/String;
    .param p2, "v"    # Landroid/view/View;

    .line 514
    invoke-static {p1}, Lcom/d0j/engine/D0JNativePlugin;->notifyMenuCommand(Ljava/lang/String;)V

    .line 515
    const-string v0, "stop"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 517
    :try_start_0
    iget-object v0, p0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    const-class v3, Lcom/d0j/engine/D0JSessionService;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "com.d0j.engine.action.STOP_SESSION"

    .line 518
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 517
    invoke-virtual {v0, v1}, Landroid/app/Activity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 519
    :catch_0
    move-exception v0

    :goto_0
    nop

    .line 521
    :cond_0
    return-void
.end method

.method private synthetic lambda$addChoice$6(Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .locals 3
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "option"    # Ljava/lang/String;
    .param p3, "v"    # Landroid/view/View;

    .line 571
    iget-object v0, p0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "config_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p2}, Lcom/d0j/engine/D0JPrefs;->setString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 572
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 574
    .local v0, "patch":Lcom/getcapacitor/JSObject;
    :try_start_0
    invoke-virtual {v0, p1, p2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 575
    :goto_0
    goto :goto_1

    :catch_0
    move-exception v1

    goto :goto_0

    .line 576
    :goto_1
    invoke-static {v0}, Lcom/d0j/engine/D0JNativePlugin;->notifyConfigChanged(Lcom/getcapacitor/JSObject;)V

    .line 577
    iget-object v1, p0, Lcom/d0j/engine/D0JGameHud;->menuTab:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/d0j/engine/D0JGameHud;->renderMenuTab(Ljava/lang/String;)V

    .line 578
    return-void
.end method

.method private synthetic lambda$addToggle$5(Ljava/lang/String;Landroid/widget/CompoundButton;Z)V
    .locals 3
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "button"    # Landroid/widget/CompoundButton;
    .param p3, "checked"    # Z

    .line 536
    iget-object v0, p0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "config_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/d0j/engine/D0JPrefs;->setString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 537
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 539
    .local v0, "patch":Lcom/getcapacitor/JSObject;
    :try_start_0
    invoke-virtual {v0, p1, p3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 540
    :goto_0
    goto :goto_1

    :catch_0
    move-exception v1

    goto :goto_0

    .line 541
    :goto_1
    invoke-static {v0}, Lcom/d0j/engine/D0JNativePlugin;->notifyConfigChanged(Lcom/getcapacitor/JSObject;)V

    .line 542
    const-string v1, "autoPlay"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "autoQueue"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    invoke-direct {p0}, Lcom/d0j/engine/D0JGameHud;->styleQuickButtons()V

    .line 543
    :cond_1
    return-void
.end method

.method private synthetic lambda$installRail$0(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 177
    invoke-direct {p0}, Lcom/d0j/engine/D0JGameHud;->toggleMenu()V

    return-void
.end method

.method private synthetic lambda$quickButton$1(Ljava/lang/String;Landroid/view/View;)V
    .locals 0
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "v"    # Landroid/view/View;

    .line 218
    invoke-direct {p0, p1}, Lcom/d0j/engine/D0JGameHud;->toggleQuick(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$showMenu$2(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 345
    invoke-direct {p0}, Lcom/d0j/engine/D0JGameHud;->removeMenu()V

    return-void
.end method

.method private synthetic lambda$tabButton$3(Ljava/lang/String;Landroid/view/View;)V
    .locals 2
    .param p1, "tab"    # Ljava/lang/String;
    .param p2, "v"    # Landroid/view/View;

    .line 378
    iput-object p1, p0, Lcom/d0j/engine/D0JGameHud;->menuTab:Ljava/lang/String;

    .line 379
    iget-object v0, p0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    const-string v1, "menu_tab"

    invoke-static {v0, v1, p1}, Lcom/d0j/engine/D0JPrefs;->setString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 380
    invoke-direct {p0, p1}, Lcom/d0j/engine/D0JGameHud;->renderMenuTab(Ljava/lang/String;)V

    .line 381
    invoke-direct {p0}, Lcom/d0j/engine/D0JGameHud;->styleTabs()V

    .line 382
    return-void
.end method

.method public static pushLines(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "json"    # Ljava/lang/String;

    .line 113
    if-nez p0, :cond_0

    return-void

    .line 115
    :cond_0
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.d0j.engine.action.GAME_LINES"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 116
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "json"

    .line 117
    if-nez p1, :cond_1

    const-string v2, "{}"

    goto :goto_0

    :cond_1
    move-object v2, p1

    :goto_0
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 118
    .local v0, "intent":Landroid/content/Intent;
    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .end local v0    # "intent":Landroid/content/Intent;
    goto :goto_1

    .line 119
    :catch_0
    move-exception v0

    :goto_1
    nop

    .line 120
    invoke-static {p1}, Lcom/d0j/engine/D0JGameHud;->setLines(Ljava/lang/String;)V

    .line 121
    return-void
.end method

.method private quickButton(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/Button;
    .locals 4
    .param p1, "label"    # Ljava/lang/String;
    .param p2, "key"    # Ljava/lang/String;

    .line 210
    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 211
    .local v0, "button":Landroid/widget/Button;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 212
    const/4 v2, 0x2

    const/high16 v3, 0x41100000    # 9.0f

    invoke-virtual {v0, v2, v3}, Landroid/widget/Button;->setTextSize(IF)V

    .line 213
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 214
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/Button;->setPadding(IIII)V

    .line 215
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setMinHeight(I)V

    .line 216
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 217
    if-nez p2, :cond_0

    move-object v1, p1

    goto :goto_0

    :cond_0
    move-object v1, p2

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 218
    if-eqz p2, :cond_1

    new-instance v1, Lcom/d0j/engine/D0JGameHud$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p2}, Lcom/d0j/engine/D0JGameHud$$ExternalSyntheticLambda1;-><init>(Lcom/d0j/engine/D0JGameHud;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 219
    :cond_1
    return-object v0
.end method

.method public static refreshQuickControls()V
    .locals 1

    .line 134
    sget-object v0, Lcom/d0j/engine/D0JGameHud;->currentRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/d0j/engine/D0JGameHud;

    .line 135
    .local v0, "hud":Lcom/d0j/engine/D0JGameHud;
    if-eqz v0, :cond_0

    invoke-direct {v0}, Lcom/d0j/engine/D0JGameHud;->styleQuickButtons()V

    .line 136
    :cond_0
    return-void
.end method

.method private removeMenu()V
    .locals 2

    .line 255
    iget-object v0, p0, Lcom/d0j/engine/D0JGameHud;->menu:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 256
    :cond_0
    iget-object v1, p0, Lcom/d0j/engine/D0JGameHud;->container:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 257
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/d0j/engine/D0JGameHud;->menu:Landroid/view/View;

    .line 258
    iput-object v0, p0, Lcom/d0j/engine/D0JGameHud;->menuContent:Landroid/widget/LinearLayout;

    .line 259
    return-void
.end method

.method private removeViews()V
    .locals 2

    .line 139
    iget-object v0, p0, Lcom/d0j/engine/D0JGameHud;->lineReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    .line 140
    :try_start_0
    iget-object v1, p0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 141
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/d0j/engine/D0JGameHud;->lineReceiver:Landroid/content/BroadcastReceiver;

    .line 144
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/d0j/engine/D0JGameHud;->container:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 145
    iget-object v0, p0, Lcom/d0j/engine/D0JGameHud;->decor:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/d0j/engine/D0JGameHud;->container:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 146
    :catch_1
    move-exception v0

    :goto_1
    nop

    .line 147
    return-void
.end method

.method private renderMenuTab(Ljava/lang/String;)V
    .locals 12
    .param p1, "tab"    # Ljava/lang/String;

    .line 406
    iget-object v0, p0, Lcom/d0j/engine/D0JGameHud;->menuContent:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 407
    :cond_0
    iput-object p1, p0, Lcom/d0j/engine/D0JGameHud;->menuTab:Ljava/lang/String;

    .line 408
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 409
    invoke-direct {p0}, Lcom/d0j/engine/D0JGameHud;->styleTabs()V

    .line 410
    const-string v0, "status"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v7, "stop"

    const-string v8, "STOP SESSION"

    const-string v1, "SESSION"

    const-string v9, "safe halt"

    if-eqz v0, :cond_1

    .line 411
    invoke-direct {p0, v1}, Lcom/d0j/engine/D0JGameHud;->addSection(Ljava/lang/String;)V

    .line 412
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Target: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/d0j/engine/D0JGameHud;->sessionPackage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/d0j/engine/D0JGameHud;->addInfo(Ljava/lang/String;)V

    .line 413
    const-string v0, "Controls: in-window \u00b7 no system overlay"

    invoke-direct {p0, v0}, Lcom/d0j/engine/D0JGameHud;->addInfo(Ljava/lang/String;)V

    .line 414
    const-string v0, "Lines: LOCAL PREVIEW \u00b7 SIMULATED"

    invoke-direct {p0, v0}, Lcom/d0j/engine/D0JGameHud;->addInfo(Ljava/lang/String;)V

    .line 415
    const-string v0, "non-blocking"

    const-string v1, "runTest"

    const-string v2, "RUN QUICK TEST"

    invoke-direct {p0, v2, v0, v1}, Lcom/d0j/engine/D0JGameHud;->addAction(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 416
    const-string v0, "read-only status"

    const-string v1, "vmStatus"

    const-string v2, "VM HOST STATUS"

    invoke-direct {p0, v2, v0, v1}, Lcom/d0j/engine/D0JGameHud;->addAction(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 417
    const-string v0, "daemon"

    const-string v1, "vmStart"

    const-string v2, "START VM HOST"

    invoke-direct {p0, v2, v0, v1}, Lcom/d0j/engine/D0JGameHud;->addAction(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 418
    const-string v0, "attemptable, not device verified"

    const-string v1, "vmAttach"

    const-string v2, "ATTACH VM HOOKS"

    invoke-direct {p0, v2, v0, v1}, Lcom/d0j/engine/D0JGameHud;->addAction(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 419
    const-string v0, "per-hook detail"

    const-string v1, "vmHooks"

    const-string v2, "VM HOOK STATUS"

    invoke-direct {p0, v2, v0, v1}, Lcom/d0j/engine/D0JGameHud;->addAction(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 420
    invoke-direct {p0, v8, v9, v7}, Lcom/d0j/engine/D0JGameHud;->addAction(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 421
    const-string v0, "probe / settings"

    const-string v1, "openMenu"

    const-string v2, "OPEN CLIENT MENU"

    invoke-direct {p0, v2, v0, v1}, Lcom/d0j/engine/D0JGameHud;->addAction(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 422
    const-string v0, "Quick test never blocks launch."

    invoke-direct {p0, v0}, Lcom/d0j/engine/D0JGameHud;->addInfo(Ljava/lang/String;)V

    .line 423
    return-void

    .line 425
    :cond_1
    const-string v0, "lines"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v10, "local script"

    const-string v11, "measured state only"

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    .line 426
    const-string v0, "LINE PREDICTION"

    invoke-direct {p0, v0}, Lcom/d0j/engine/D0JGameHud;->addSection(Ljava/lang/String;)V

    .line 427
    const-string v0, "Show lines"

    const-string v1, "showLines"

    invoke-direct {p0, v0, v1, v2}, Lcom/d0j/engine/D0JGameHud;->addToggle(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 428
    const-string v0, "Keep lines after shot"

    const-string v1, "keepLines"

    invoke-direct {p0, v0, v1, v2}, Lcom/d0j/engine/D0JGameHud;->addToggle(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 429
    const-string v0, "Show pockets"

    const-string v1, "showPockets"

    invoke-direct {p0, v0, v1, v2}, Lcom/d0j/engine/D0JGameHud;->addToggle(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 430
    const-string v1, "Default power"

    const-string v2, "power"

    const/4 v3, 0x0

    const/16 v4, 0x64

    const/16 v5, 0x4a

    const-string v6, "%"

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/d0j/engine/D0JGameHud;->addSeek(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V

    .line 431
    const-string v1, "Line opacity"

    const-string v2, "lineOpacity"

    const/16 v3, 0xa

    const/16 v5, 0x55

    const-string v6, "%"

    invoke-direct/range {v0 .. v6}, Lcom/d0j/engine/D0JGameHud;->addSeek(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V

    .line 432
    const-string v0, "RUN LINES FROM STATE"

    const-string v1, "runLiveLines"

    invoke-direct {p0, v0, v11, v1}, Lcom/d0j/engine/D0JGameHud;->addAction(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 433
    const-string v0, "RUN ALL PREDICTION LINES"

    const-string v1, "runLineTest"

    invoke-direct {p0, v0, v10, v1}, Lcom/d0j/engine/D0JGameHud;->addAction(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 434
    const-string v0, "local preview"

    const-string v1, "liveStart"

    const-string v2, "START LIVE LINES"

    invoke-direct {p0, v2, v0, v1}, Lcom/d0j/engine/D0JGameHud;->addAction(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 435
    const-string v0, "STOP LIVE LINES"

    const-string v1, "liveStop"

    invoke-direct {p0, v0, v9, v1}, Lcom/d0j/engine/D0JGameHud;->addAction(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 436
    const-string v0, "local table"

    const-string v1, "openTable"

    const-string v2, "LINE DEMO"

    invoke-direct {p0, v2, v0, v1}, Lcom/d0j/engine/D0JGameHud;->addAction(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 437
    const-string v0, "Endpoint colours are local previews. Live state is not measured."

    invoke-direct {p0, v0}, Lcom/d0j/engine/D0JGameHud;->addInfo(Ljava/lang/String;)V

    .line 438
    return-void

    .line 440
    :cond_2
    const-string v0, "autoplay"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_3

    .line 441
    const-string v1, "AUTO PLAY"

    invoke-direct {p0, v1}, Lcom/d0j/engine/D0JGameHud;->addSection(Ljava/lang/String;)V

    .line 442
    const-string v1, "Auto play"

    const-string v2, "autoPlay"

    invoke-direct {p0, v1, v2, v4}, Lcom/d0j/engine/D0JGameHud;->addToggle(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 443
    const-string v1, "Pro Fast"

    const-string v2, "Fast Mode"

    const-string v3, "Pro Player"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "Mode"

    const-string v3, "autoPlayMode"

    invoke-direct {p0, v2, v3, v1}, Lcom/d0j/engine/D0JGameHud;->addChoice(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 444
    const-string v1, "Failed break"

    const-string v2, "failedBreak"

    invoke-direct {p0, v1, v2, v4}, Lcom/d0j/engine/D0JGameHud;->addToggle(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 445
    const-string v1, "RUN RATIMODA"

    invoke-direct {p0, v1, v10, v0}, Lcom/d0j/engine/D0JGameHud;->addAction(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 446
    const-string v0, "START LIVE AUTO"

    const-string v1, "autoLiveStart"

    invoke-direct {p0, v0, v11, v1}, Lcom/d0j/engine/D0JGameHud;->addAction(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 447
    const-string v0, "STOP LIVE AUTO"

    const-string v1, "autoLiveStop"

    invoke-direct {p0, v0, v9, v1}, Lcom/d0j/engine/D0JGameHud;->addAction(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 448
    const-string v0, "Pro Player shapes input like a human. No blind taps."

    invoke-direct {p0, v0}, Lcom/d0j/engine/D0JGameHud;->addInfo(Ljava/lang/String;)V

    .line 449
    return-void

    .line 451
    :cond_3
    const-string v0, "queue"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 452
    const-string v0, "AUTO QUEUE"

    invoke-direct {p0, v0}, Lcom/d0j/engine/D0JGameHud;->addSection(Ljava/lang/String;)V

    .line 453
    const-string v0, "Auto queue"

    const-string v2, "autoQueue"

    invoke-direct {p0, v0, v2, v4}, Lcom/d0j/engine/D0JGameHud;->addToggle(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 454
    const-string v0, "ONE"

    const-string v2, "INFINITE"

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "Queue mode"

    const-string v2, "queueMode"

    invoke-direct {p0, v1, v2, v0}, Lcom/d0j/engine/D0JGameHud;->addChoice(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 455
    const-string v1, "Match limit"

    const-string v2, "matchLimit"

    const/4 v3, 0x1

    const/16 v4, 0x14

    const/4 v5, 0x3

    const-string v6, ""

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/d0j/engine/D0JGameHud;->addSeek(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V

    .line 456
    const-string v1, "Delay"

    const-string v2, "queueDelay"

    const/16 v4, 0xa

    const/4 v5, 0x2

    const-string v6, "s"

    invoke-direct/range {v0 .. v6}, Lcom/d0j/engine/D0JGameHud;->addSeek(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V

    .line 457
    invoke-direct {p0, v8, v9, v7}, Lcom/d0j/engine/D0JGameHud;->addAction(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 458
    const-string v0, "Queue navigation requires measured in-game state."

    invoke-direct {p0, v0}, Lcom/d0j/engine/D0JGameHud;->addInfo(Ljava/lang/String;)V

    .line 459
    return-void

    .line 461
    :cond_4
    const-string v0, "SETTINGS"

    invoke-direct {p0, v0}, Lcom/d0j/engine/D0JGameHud;->addSection(Ljava/lang/String;)V

    .line 462
    const-string v0, "Persistent notification"

    const-string v1, "notificationsEnabled"

    invoke-direct {p0, v0, v1, v2}, Lcom/d0j/engine/D0JGameHud;->addToggle(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 463
    const-string v0, "Temp notifications"

    const-string v1, "tempNotifications"

    invoke-direct {p0, v0, v1, v2}, Lcom/d0j/engine/D0JGameHud;->addToggle(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 464
    const-string v0, "Run test on launch"

    const-string v1, "runTestOnLaunch"

    invoke-direct {p0, v0, v1, v2}, Lcom/d0j/engine/D0JGameHud;->addToggle(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 465
    const-string v0, "Android 13+"

    const-string v1, "requestNotifications"

    const-string v2, "NOTIFICATION PERM"

    invoke-direct {p0, v2, v0, v1}, Lcom/d0j/engine/D0JGameHud;->addAction(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 466
    const-string v0, "optional auto-stop"

    const-string v1, "requestUsage"

    const-string v2, "USAGE ACCESS"

    invoke-direct {p0, v2, v0, v1}, Lcom/d0j/engine/D0JGameHud;->addAction(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 467
    const-string v0, "A1: no accessibility, no auto-back, no key server."

    invoke-direct {p0, v0}, Lcom/d0j/engine/D0JGameHud;->addInfo(Ljava/lang/String;)V

    .line 468
    return-void
.end method

.method private row()Landroid/widget/LinearLayout;
    .locals 6

    .line 625
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 626
    .local v0, "row":Landroid/widget/LinearLayout;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 627
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 628
    const/16 v1, 0xa

    invoke-direct {p0, v1}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v2

    const/16 v3, 0x8

    invoke-direct {p0, v3}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 629
    const-string v2, "#19191D"

    const-string v3, "#292930"

    invoke-direct {p0, v2, v3, v1}, Lcom/d0j/engine/D0JGameHud;->box(Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 630
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 632
    .local v1, "lp":Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, 0x4

    invoke-direct {p0, v2}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 633
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 634
    return-object v0
.end method

.method private rowParams()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 203
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 204
    const/16 v1, 0x2a

    invoke-direct {p0, v1}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v1

    const/4 v2, -0x1

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 205
    .local v0, "lp":Landroid/widget/LinearLayout$LayoutParams;
    const/4 v1, 0x3

    invoke-direct {p0, v1}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 206
    return-object v0
.end method

.method public static setLines(Ljava/lang/String;)V
    .locals 2
    .param p0, "json"    # Ljava/lang/String;

    .line 124
    sget-object v0, Lcom/d0j/engine/D0JGameHud;->currentRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/d0j/engine/D0JGameHud;

    .line 125
    .local v0, "hud":Lcom/d0j/engine/D0JGameHud;
    if-eqz v0, :cond_0

    iget-object v1, v0, Lcom/d0j/engine/D0JGameHud;->lines:Lcom/d0j/engine/D0JLineLayer;

    invoke-virtual {v1, p0}, Lcom/d0j/engine/D0JLineLayer;->setSpecs(Ljava/lang/String;)V

    .line 126
    :cond_0
    return-void
.end method

.method private showMenu()V
    .locals 25

    .line 262
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/d0j/engine/D0JGameHud;->menu:Landroid/view/View;

    if-eqz v1, :cond_0

    return-void

    .line 263
    :cond_0
    const/16 v1, 0x230

    invoke-direct {v0, v1}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v1

    iget-object v2, v0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    const/16 v3, 0x14

    invoke-direct {v0, v3}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v3

    sub-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 264
    .local v1, "width":I
    const/16 v2, 0x26c

    invoke-direct {v0, v2}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v2

    iget-object v3, v0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    const/16 v4, 0x64

    invoke-direct {v0, v4}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v4

    sub-int/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 266
    .local v2, "height":I
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 267
    .local v3, "root":Landroid/widget/LinearLayout;
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 268
    const-string v5, "#0E0E11"

    const/16 v6, 0x16

    const-string v7, "#303038"

    invoke-direct {v0, v5, v7, v6}, Lcom/d0j/engine/D0JGameHud;->box(Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 269
    const/4 v5, 0x7

    invoke-direct {v0, v5}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v6

    invoke-direct {v0, v5}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v8

    invoke-direct {v0, v5}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v9

    invoke-direct {v0, v5}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v10

    invoke-virtual {v3, v6, v8, v9, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 271
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v8, v0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-direct {v6, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 272
    .local v6, "main":Landroid/widget/LinearLayout;
    const/4 v8, 0x1

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 273
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v9, v4, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 274
    const-string v9, "#101013"

    const-string v12, "#24242A"

    const/16 v13, 0x12

    invoke-direct {v0, v9, v12, v13}, Lcom/d0j/engine/D0JGameHud;->box(Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 276
    new-instance v9, Landroid/widget/LinearLayout;

    iget-object v12, v0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-direct {v9, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 277
    .local v9, "header":Landroid/widget/LinearLayout;
    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 278
    const/16 v12, 0x10

    invoke-virtual {v9, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 279
    const/16 v12, 0x8

    invoke-direct {v0, v12}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v14

    const/4 v15, 0x6

    invoke-direct {v0, v15}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v15

    invoke-direct {v0, v12}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v13

    invoke-direct {v0, v12}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v5

    invoke-virtual {v9, v14, v15, v13, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 280
    new-instance v5, Landroid/widget/ImageView;

    iget-object v13, v0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-direct {v5, v13}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 281
    .local v5, "logo":Landroid/widget/ImageView;
    sget v13, Lcom/d0j/engine/R$drawable;->ic_snake_badge:I

    invoke-virtual {v5, v13}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 282
    sget-object v13, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v5, v13}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 283
    const/4 v13, 0x3

    invoke-direct {v0, v13}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v14

    invoke-direct {v0, v13}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v15

    invoke-direct {v0, v13}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v10

    invoke-direct {v0, v13}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v12

    invoke-virtual {v5, v14, v15, v10, v12}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 284
    const-string v10, "#08080A"

    const/16 v12, 0xe

    invoke-direct {v0, v10, v7, v12}, Lcom/d0j/engine/D0JGameHud;->box(Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 285
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x2a

    invoke-direct {v0, v10}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v14

    invoke-direct {v0, v10}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v10

    invoke-direct {v7, v14, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 287
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v10, v0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-direct {v7, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 288
    .local v7, "copy":Landroid/widget/LinearLayout;
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 289
    const/16 v10, 0xa

    invoke-direct {v0, v10}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v10

    invoke-virtual {v7, v10, v4, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 290
    new-instance v10, Landroid/widget/TextView;

    iget-object v14, v0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-direct {v10, v14}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 291
    .local v10, "title":Landroid/widget/TextView;
    const-string v14, "SNAKE ENGINE"

    invoke-virtual {v10, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 292
    const-string v14, "#3BD62B"

    invoke-static {v14}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v10, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 293
    const/high16 v14, 0x41600000    # 14.0f

    const/4 v15, 0x2

    invoke-virtual {v10, v15, v14}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 294
    sget-object v14, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v10, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 295
    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 296
    new-instance v14, Landroid/widget/TextView;

    iget-object v13, v0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-direct {v14, v13}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v13, v14

    .line 297
    .local v13, "sub":Landroid/widget/TextView;
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "In-window controls \u00b7 "

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    iget-object v14, v0, Lcom/d0j/engine/D0JGameHud;->sessionPackage:Ljava/lang/String;

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v13, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 298
    const-string v12, "#9A9AA2"

    invoke-static {v12}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v12

    invoke-virtual {v13, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 299
    const/high16 v12, 0x41100000    # 9.0f

    invoke-virtual {v13, v15, v12}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 300
    invoke-virtual {v7, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 301
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v12, v4, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v7, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 303
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 305
    new-instance v12, Landroid/widget/ScrollView;

    iget-object v14, v0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-direct {v12, v14}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 306
    .local v12, "scroll":Landroid/widget/ScrollView;
    new-instance v14, Landroid/widget/LinearLayout;

    iget-object v15, v0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-direct {v14, v15}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v14, v0, Lcom/d0j/engine/D0JGameHud;->menuContent:Landroid/widget/LinearLayout;

    .line 307
    invoke-virtual {v14, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 308
    iget-object v14, v0, Lcom/d0j/engine/D0JGameHud;->menuContent:Landroid/widget/LinearLayout;

    const/4 v15, 0x4

    invoke-direct {v0, v15}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v8

    const/16 v15, 0x8

    invoke-direct {v0, v15}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v11

    invoke-virtual {v14, v4, v8, v4, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 309
    iget-object v8, v0, Lcom/d0j/engine/D0JGameHud;->menuContent:Landroid/widget/LinearLayout;

    invoke-virtual {v12, v8}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 310
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v14, -0x1

    invoke-direct {v8, v14, v4, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v12, v8}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 312
    invoke-virtual {v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 313
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 315
    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v11, v0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-direct {v8, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 316
    .local v8, "side":Landroid/widget/LinearLayout;
    const/4 v11, 0x1

    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 317
    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 318
    const/4 v11, 0x5

    invoke-direct {v0, v11}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v14

    const/4 v15, 0x7

    invoke-direct {v0, v15}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v4

    move-object/from16 v23, v5

    .end local v5    # "logo":Landroid/widget/ImageView;
    .local v23, "logo":Landroid/widget/ImageView;
    invoke-direct {v0, v11}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v5

    invoke-direct {v0, v15}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v15

    invoke-virtual {v8, v14, v4, v5, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 319
    const-string v4, "#151518"

    const-string v5, "#2C2C31"

    const/16 v14, 0x12

    invoke-direct {v0, v4, v5, v14}, Lcom/d0j/engine/D0JGameHud;->box(Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v8, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 320
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x44

    invoke-direct {v0, v5}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v5

    const/4 v14, -0x1

    invoke-direct {v4, v5, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 322
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, v0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 323
    .local v4, "app":Landroid/widget/TextView;
    const-string v5, "8BP"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 324
    const/16 v5, 0x11

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 325
    const-string v5, "#7CFC3A"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 326
    const/high16 v5, 0x41300000    # 11.0f

    const/4 v14, 0x2

    invoke-virtual {v4, v14, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 327
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 328
    const-string v5, "#202024"

    const-string v14, "#34343A"

    const/16 v15, 0xe

    invoke-direct {v0, v5, v14, v15}, Lcom/d0j/engine/D0JGameHud;->box(Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 329
    const/16 v5, 0x30

    invoke-direct {v0, v5}, Lcom/d0j/engine/D0JGameHud;->squareParams(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v8, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 331
    new-array v5, v11, [[Ljava/lang/String;

    const-string v14, "STATUS"

    const-string v15, "Status"

    const-string v11, "status"

    filled-new-array {v11, v14, v15}, [Ljava/lang/String;

    move-result-object v14

    const/4 v15, 0x0

    aput-object v14, v5, v15

    const-string v14, "LINES"

    const-string v15, "Lines"

    move-object/from16 v18, v4

    .end local v4    # "app":Landroid/widget/TextView;
    .local v18, "app":Landroid/widget/TextView;
    const-string v4, "lines"

    filled-new-array {v4, v14, v15}, [Ljava/lang/String;

    move-result-object v4

    const/4 v14, 0x1

    aput-object v4, v5, v14

    const-string v4, "AUTO"

    const-string v14, "Auto Play"

    const-string v15, "autoplay"

    filled-new-array {v15, v4, v14}, [Ljava/lang/String;

    move-result-object v4

    const/4 v14, 0x2

    aput-object v4, v5, v14

    const-string v4, "QUEUE"

    const-string v14, "Auto Queue"

    const-string v15, "queue"

    filled-new-array {v15, v4, v14}, [Ljava/lang/String;

    move-result-object v4

    const/4 v14, 0x3

    aput-object v4, v5, v14

    const-string v4, "SET"

    const-string v14, "Settings"

    const-string v15, "settings"

    filled-new-array {v15, v4, v14}, [Ljava/lang/String;

    move-result-object v4

    const/4 v14, 0x4

    aput-object v4, v5, v14

    move-object v4, v5

    .line 338
    .local v4, "tabs":[[Ljava/lang/String;
    array-length v5, v4

    const/4 v15, 0x0

    :goto_0
    if-ge v15, v5, :cond_1

    aget-object v19, v4, v15

    .line 339
    .local v19, "tab":[Ljava/lang/String;
    const/16 v20, 0x1

    aget-object v14, v19, v20

    move-object/from16 v22, v4

    const/16 v21, 0x2

    .end local v4    # "tabs":[[Ljava/lang/String;
    .local v22, "tabs":[[Ljava/lang/String;
    aget-object v4, v19, v21

    move/from16 v24, v5

    const/16 v17, 0x0

    aget-object v5, v19, v17

    invoke-direct {v0, v14, v4, v5}, Lcom/d0j/engine/D0JGameHud;->tabButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v4

    .line 340
    .local v4, "button":Landroid/widget/Button;
    const/16 v5, 0x2e

    invoke-direct {v0, v5}, Lcom/d0j/engine/D0JGameHud;->squareParams(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    .line 341
    .local v5, "lp":Landroid/widget/LinearLayout$LayoutParams;
    move-object/from16 v16, v6

    const/4 v14, 0x5

    .end local v6    # "main":Landroid/widget/LinearLayout;
    .local v16, "main":Landroid/widget/LinearLayout;
    invoke-direct {v0, v14}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 342
    invoke-virtual {v8, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 338
    .end local v4    # "button":Landroid/widget/Button;
    .end local v5    # "lp":Landroid/widget/LinearLayout$LayoutParams;
    .end local v19    # "tab":[Ljava/lang/String;
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v6, v16

    move-object/from16 v4, v22

    move/from16 v5, v24

    goto :goto_0

    .line 344
    .end local v16    # "main":Landroid/widget/LinearLayout;
    .end local v22    # "tabs":[[Ljava/lang/String;
    .local v4, "tabs":[[Ljava/lang/String;
    .restart local v6    # "main":Landroid/widget/LinearLayout;
    :cond_1
    move-object/from16 v22, v4

    move-object/from16 v16, v6

    .end local v4    # "tabs":[[Ljava/lang/String;
    .end local v6    # "main":Landroid/widget/LinearLayout;
    .restart local v16    # "main":Landroid/widget/LinearLayout;
    .restart local v22    # "tabs":[[Ljava/lang/String;
    const-string v4, "Close menu"

    const/4 v5, 0x0

    const-string v6, "X"

    invoke-direct {v0, v6, v4, v5}, Lcom/d0j/engine/D0JGameHud;->tabButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v4

    .line 345
    .local v4, "close":Landroid/widget/Button;
    new-instance v5, Lcom/d0j/engine/D0JGameHud$$ExternalSyntheticLambda2;

    invoke-direct {v5, v0}, Lcom/d0j/engine/D0JGameHud$$ExternalSyntheticLambda2;-><init>(Lcom/d0j/engine/D0JGameHud;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 346
    const/16 v5, 0x2e

    invoke-direct {v0, v5}, Lcom/d0j/engine/D0JGameHud;->squareParams(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v8, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 347
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 349
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 350
    .local v5, "lp":Landroid/widget/FrameLayout$LayoutParams;
    const v6, 0x800033

    iput v6, v5, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 351
    iget-object v6, v0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    const-string v14, "float_x"

    const/16 v15, 0x8

    invoke-direct {v0, v15}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v15

    invoke-static {v6, v14, v15}, Lcom/d0j/engine/D0JPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v6

    iput v6, v5, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 352
    const/16 v6, 0x28

    invoke-direct {v0, v6}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v6

    iget-object v14, v0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    const/16 v15, 0x46

    invoke-direct {v0, v15}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v15

    move/from16 v17, v1

    .end local v1    # "width":I
    .local v17, "width":I
    const-string v1, "float_y"

    invoke-static {v14, v1, v15}, Lcom/d0j/engine/D0JPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    invoke-static {v6, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v5, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 353
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 354
    new-instance v1, Lcom/d0j/engine/D0JGameHud$RailTouch;

    invoke-direct {v1, v0, v3, v5}, Lcom/d0j/engine/D0JGameHud$RailTouch;-><init>(Lcom/d0j/engine/D0JGameHud;Landroid/view/View;Landroid/widget/FrameLayout$LayoutParams;)V

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 355
    iget-object v1, v0, Lcom/d0j/engine/D0JGameHud;->container:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 356
    iput-object v3, v0, Lcom/d0j/engine/D0JGameHud;->menu:Landroid/view/View;

    .line 357
    iget-object v1, v0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    const-string v6, "menu_tab"

    invoke-static {v1, v6, v11}, Lcom/d0j/engine/D0JPrefs;->getString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/d0j/engine/D0JGameHud;->renderMenuTab(Ljava/lang/String;)V

    .line 358
    return-void
.end method

.method private squareParams(I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3
    .param p1, "size"    # I

    .line 361
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, p1}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v1

    invoke-direct {p0, p1}, Lcom/d0j/engine/D0JGameHud;->dp(I)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private styleQuickButton(Landroid/widget/Button;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p1, "button"    # Landroid/widget/Button;
    .param p2, "label"    # Ljava/lang/String;
    .param p3, "key"    # Ljava/lang/String;

    .line 228
    if-nez p1, :cond_0

    return-void

    .line 229
    :cond_0
    const/4 v0, 0x0

    if-eqz p3, :cond_1

    iget-object v1, p0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-static {v1, p3, v0}, Lcom/d0j/engine/D0JPrefs;->getConfigBoolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v0, 0x1

    .line 230
    .local v0, "on":Z
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-nez p3, :cond_2

    const-string v2, "OPEN"

    goto :goto_0

    :cond_2
    if-eqz v0, :cond_3

    const-string v2, "ON"

    goto :goto_0

    :cond_3
    const-string v2, "OFF"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 231
    if-eqz v0, :cond_4

    const-string v1, "#173A12"

    goto :goto_1

    :cond_4
    const-string v1, "#1A1A1E"

    :goto_1
    if-eqz v0, :cond_5

    const-string v2, "#3BD62B"

    goto :goto_2

    :cond_5
    const-string v2, "#33333A"

    :goto_2
    const/16 v3, 0xc

    invoke-direct {p0, v1, v2, v3}, Lcom/d0j/engine/D0JGameHud;->box(Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 232
    if-eqz v0, :cond_6

    const-string v1, "#7CFC3A"

    goto :goto_3

    :cond_6
    const-string v1, "#B0B0B8"

    :goto_3
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 233
    return-void
.end method

.method private styleQuickButtons()V
    .locals 3

    .line 223
    iget-object v0, p0, Lcom/d0j/engine/D0JGameHud;->playButton:Landroid/widget/Button;

    const-string v1, "PLAY"

    const-string v2, "autoPlay"

    invoke-direct {p0, v0, v1, v2}, Lcom/d0j/engine/D0JGameHud;->styleQuickButton(Landroid/widget/Button;Ljava/lang/String;Ljava/lang/String;)V

    .line 224
    iget-object v0, p0, Lcom/d0j/engine/D0JGameHud;->queueButton:Landroid/widget/Button;

    const-string v1, "QUEUE"

    const-string v2, "autoQueue"

    invoke-direct {p0, v0, v1, v2}, Lcom/d0j/engine/D0JGameHud;->styleQuickButton(Landroid/widget/Button;Ljava/lang/String;Ljava/lang/String;)V

    .line 225
    return-void
.end method

.method private styleTabs()V
    .locals 11

    .line 387
    iget-object v0, p0, Lcom/d0j/engine/D0JGameHud;->menu:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 388
    :cond_0
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/d0j/engine/D0JGameHud;->menu:Landroid/view/View;

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_8

    .line 389
    iget-object v1, p0, Lcom/d0j/engine/D0JGameHud;->menu:Landroid/view/View;

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 390
    .local v1, "child":Landroid/view/View;
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-nez v2, :cond_1

    goto :goto_7

    .line 391
    :cond_1
    move-object v2, v1

    check-cast v2, Landroid/view/ViewGroup;

    .line 392
    .local v2, "group":Landroid/view/ViewGroup;
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_1
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-ge v3, v4, :cond_7

    .line 393
    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 394
    .local v4, "view":Landroid/view/View;
    instance-of v5, v4, Landroid/widget/Button;

    if-nez v5, :cond_2

    goto :goto_6

    .line 395
    :cond_2
    invoke-virtual {v4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v5

    .line 396
    .local v5, "tag":Ljava/lang/Object;
    if-eqz v5, :cond_3

    iget-object v6, p0, Lcom/d0j/engine/D0JGameHud;->menuTab:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    const/4 v6, 0x1

    goto :goto_2

    :cond_3
    const/4 v6, 0x0

    .line 397
    .local v6, "active":Z
    :goto_2
    move-object v7, v4

    check-cast v7, Landroid/widget/Button;

    .line 398
    .local v7, "button":Landroid/widget/Button;
    if-eqz v6, :cond_4

    const-string v8, "#232326"

    goto :goto_3

    :cond_4
    const-string v8, "#1B1B1F"

    .line 399
    :goto_3
    if-eqz v6, :cond_5

    const-string v9, "#3BD62B"

    goto :goto_4

    :cond_5
    const-string v9, "#303036"

    .line 398
    :goto_4
    const/16 v10, 0xc

    invoke-direct {p0, v8, v9, v10}, Lcom/d0j/engine/D0JGameHud;->box(Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 400
    if-eqz v6, :cond_6

    const-string v8, "#7CFC3A"

    goto :goto_5

    :cond_6
    const-string v8, "#D8D8DE"

    :goto_5
    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setTextColor(I)V

    .line 392
    .end local v4    # "view":Landroid/view/View;
    .end local v5    # "tag":Ljava/lang/Object;
    .end local v6    # "active":Z
    .end local v7    # "button":Landroid/widget/Button;
    :goto_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 388
    .end local v1    # "child":Landroid/view/View;
    .end local v2    # "group":Landroid/view/ViewGroup;
    .end local v3    # "j":I
    :cond_7
    :goto_7
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 403
    .end local v0    # "i":I
    :cond_8
    return-void
.end method

.method private tabButton(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/Button;
    .locals 4
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "description"    # Ljava/lang/String;
    .param p3, "tab"    # Ljava/lang/String;

    .line 365
    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 366
    .local v0, "button":Landroid/widget/Button;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 367
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 368
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setMinHeight(I)V

    .line 369
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/Button;->setPadding(IIII)V

    .line 370
    const/4 v1, 0x2

    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/Button;->setTextSize(IF)V

    .line 371
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 372
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 373
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 374
    if-nez p3, :cond_0

    const-string v1, "close"

    goto :goto_0

    :cond_0
    move-object v1, p3

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 375
    const-string v1, "#303036"

    const/16 v2, 0xc

    const-string v3, "#1B1B1F"

    invoke-direct {p0, v3, v1, v2}, Lcom/d0j/engine/D0JGameHud;->box(Ljava/lang/String;Ljava/lang/String;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 376
    const-string v1, "#D8D8DE"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 377
    if-eqz p3, :cond_1

    new-instance v1, Lcom/d0j/engine/D0JGameHud$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p3}, Lcom/d0j/engine/D0JGameHud$$ExternalSyntheticLambda5;-><init>(Lcom/d0j/engine/D0JGameHud;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 383
    :cond_1
    return-object v0
.end method

.method private toggleMenu()V
    .locals 1

    .line 250
    iget-object v0, p0, Lcom/d0j/engine/D0JGameHud;->menu:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/d0j/engine/D0JGameHud;->removeMenu()V

    goto :goto_0

    .line 251
    :cond_0
    invoke-direct {p0}, Lcom/d0j/engine/D0JGameHud;->showMenu()V

    .line 252
    :goto_0
    return-void
.end method

.method private toggleQuick(Ljava/lang/String;)V
    .locals 8
    .param p1, "key"    # Ljava/lang/String;

    .line 236
    iget-object v0, p0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lcom/d0j/engine/D0JPrefs;->getConfigBoolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 237
    .local v0, "next":Z
    iget-object v2, p0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "config_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/d0j/engine/D0JPrefs;->setString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 238
    invoke-direct {p0}, Lcom/d0j/engine/D0JGameHud;->styleQuickButtons()V

    .line 239
    new-instance v2, Lcom/getcapacitor/JSObject;

    invoke-direct {v2}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 241
    .local v2, "patch":Lcom/getcapacitor/JSObject;
    :try_start_0
    invoke-virtual {v2, p1, v0}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 242
    :goto_0
    goto :goto_1

    :catch_0
    move-exception v3

    goto :goto_0

    .line 243
    :goto_1
    invoke-static {v2}, Lcom/d0j/engine/D0JNativePlugin;->notifyConfigChanged(Lcom/getcapacitor/JSObject;)V

    .line 244
    const-string v3, "autoPlay"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "AUTO PLAY "

    goto :goto_2

    :cond_0
    const-string v3, "AUTO QUEUE "

    .line 245
    .local v3, "label":Ljava/lang/String;
    :goto_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "ON"

    const-string v6, "OFF"

    if-eqz v0, :cond_1

    move-object v7, v5

    goto :goto_3

    :cond_1
    move-object v7, v6

    :goto_3
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/d0j/engine/D0JNativePlugin;->notifyMenuCommand(Ljava/lang/String;)V

    .line 246
    iget-object v4, p0, Lcom/d0j/engine/D0JGameHud;->activity:Landroid/app/Activity;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    if-eqz v0, :cond_2

    goto :goto_4

    :cond_2
    move-object v5, v6

    :goto_4
    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 247
    return-void
.end method
