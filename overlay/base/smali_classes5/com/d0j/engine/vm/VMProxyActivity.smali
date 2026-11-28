.class public Lcom/d0j/engine/vm/VMProxyActivity;
.super Landroid/app/Activity;
.source "VMProxyActivity.java"


# static fields
.field private static final LIVE:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/ref/WeakReference<",
            "Lcom/d0j/engine/vm/VMProxyActivity;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 24
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lcom/d0j/engine/vm/VMProxyActivity;->LIVE:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method public static finishAll()V
    .locals 4

    .line 31
    sget-object v0, Lcom/d0j/engine/vm/VMProxyActivity;->LIVE:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    .line 32
    .local v1, "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Lcom/d0j/engine/vm/VMProxyActivity;>;"
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/d0j/engine/vm/VMProxyActivity;

    .line 33
    .local v2, "activity":Lcom/d0j/engine/vm/VMProxyActivity;
    if-eqz v2, :cond_0

    .line 34
    :try_start_0
    invoke-virtual {v2}, Lcom/d0j/engine/vm/VMProxyActivity;->finish()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v3

    .line 36
    .end local v1    # "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Lcom/d0j/engine/vm/VMProxyActivity;>;"
    .end local v2    # "activity":Lcom/d0j/engine/vm/VMProxyActivity;
    :cond_0
    :goto_1
    goto :goto_0

    .line 37
    :cond_1
    sget-object v0, Lcom/d0j/engine/vm/VMProxyActivity;->LIVE:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 38
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 17
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 47
    move-object/from16 v1, p0

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 48
    invoke-virtual/range {p0 .. p0}, Lcom/d0j/engine/vm/VMProxyActivity;->processIndex()I

    move-result v0

    invoke-static {v1, v0}, Lcom/d0j/engine/vm/VMLifecycleMonitor;->install(Landroid/content/Context;I)V

    .line 49
    invoke-static/range {p0 .. p0}, Lcom/d0j/engine/vm/VMHosting;->installCrashRecorder(Landroid/content/Context;)V

    .line 50
    invoke-static/range {p0 .. p0}, Lcom/d0j/engine/vm/VMHosting;->isDisabled(Landroid/content/Context;)Z

    move-result v0

    const/high16 v2, 0x41700000    # 15.0f

    const-string v3, "#0B0E0F"

    const-string v4, "#9A9AA2"

    const/16 v5, 0x30

    const/16 v6, 0x20

    if-eqz v0, :cond_0

    .line 51
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 52
    .local v0, "view":Landroid/widget/TextView;
    const-string v7, "In-window hosting unavailable\nOpening game externally"

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 53
    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 54
    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 55
    invoke-virtual {v0, v6, v5, v6, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 56
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 57
    invoke-virtual {v1, v0}, Lcom/d0j/engine/vm/VMProxyActivity;->setContentView(Landroid/view/View;)V

    .line 58
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v3, Lcom/d0j/engine/vm/VMProxyActivity$1;

    invoke-direct {v3, v1}, Lcom/d0j/engine/vm/VMProxyActivity$1;-><init>(Lcom/d0j/engine/vm/VMProxyActivity;)V

    const-wide/16 v4, 0x320

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 61
    return-void

    .line 63
    .end local v0    # "view":Landroid/widget/TextView;
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/d0j/engine/vm/VMProxyActivity;->getIntent()Landroid/content/Intent;

    move-result-object v7

    .line 64
    .local v7, "incoming":Landroid/content/Intent;
    const/4 v0, 0x0

    const-string v8, "vmPackage"

    if-nez v7, :cond_1

    move-object v9, v0

    goto :goto_0

    :cond_1
    invoke-virtual {v7, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 65
    .local v9, "pkg":Ljava/lang/String;
    :goto_0
    const-string v10, "vmActivity"

    if-nez v7, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v7, v10}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 66
    .local v0, "act":Ljava/lang/String;
    :goto_1
    if-nez v9, :cond_3

    const-string v9, ""

    .line 67
    :cond_3
    if-nez v0, :cond_4

    const-string v0, ""

    :cond_4
    move-object v11, v0

    .line 69
    .end local v0    # "act":Ljava/lang/String;
    .local v11, "act":Ljava/lang/String;
    const-string v12, "vmSubstitute"

    const/4 v13, 0x0

    if-eqz v7, :cond_5

    invoke-virtual {v7, v12, v13}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v14

    if-eqz v14, :cond_5

    const/4 v13, 0x1

    .line 70
    .local v13, "substitute":Z
    :cond_5
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "D0J VM host \u00b7 :p"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual/range {p0 .. p0}, Lcom/d0j/engine/vm/VMProxyActivity;->processIndex()I

    move-result v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, "\n"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 71
    .local v14, "detail":Ljava/lang/String;
    if-nez v13, :cond_7

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_7

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_7

    .line 75
    const-string v15, "PROXY_SUBSTITUTION_REQUESTED"

    invoke-static {v1, v15}, Lcom/d0j/engine/vm/VMHosting;->markStage(Landroid/content/Context;Ljava/lang/String;)V

    .line 79
    :try_start_0
    invoke-static/range {p0 .. p0}, Lcom/d0j/engine/vm/VMHookInstaller;->attach(Landroid/content/Context;)Lorg/json/JSONObject;

    .line 80
    invoke-static/range {p0 .. p0}, Lcom/d0j/engine/vm/VMCore;->get(Landroid/content/Context;)Lcom/d0j/engine/vm/VMCore;

    move-result-object v15

    invoke-virtual {v15, v9}, Lcom/d0j/engine/vm/VMCore;->prepare(Ljava/lang/String;)Z

    move-result v15

    .line 81
    .local v15, "prepared":Z
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    new-instance v5, Landroid/content/ComponentName;

    .line 82
    invoke-virtual/range {p0 .. p0}, Lcom/d0j/engine/vm/VMProxyActivity;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual/range {p0 .. p0}, Lcom/d0j/engine/vm/VMProxyActivity;->processIndex()I

    move-result v16

    invoke-static/range {v16 .. v16}, Lcom/d0j/engine/vm/VMHookInstaller;->proxyActivity(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v5, v6, v0}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v0

    .line 83
    invoke-virtual {v0, v8, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 84
    invoke-virtual {v0, v10, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v2, "processIndex"

    .line 85
    invoke-virtual/range {p0 .. p0}, Lcom/d0j/engine/vm/VMProxyActivity;->processIndex()I

    move-result v5

    invoke-virtual {v0, v2, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    .line 86
    const/4 v2, 0x1

    invoke-virtual {v0, v12, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    .line 87
    const/high16 v2, 0x10000000

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 88
    .local v0, "real":Landroid/content/Intent;
    invoke-virtual {v1, v0}, Lcom/d0j/engine/vm/VMProxyActivity;->startActivity(Landroid/content/Intent;)V

    .line 89
    const-string v2, "PROXY_SUBSTITUTION_STARTED"

    invoke-static {v1, v2}, Lcom/d0j/engine/vm/VMHosting;->markStage(Landroid/content/Context;Ljava/lang/String;)V

    .line 90
    if-eqz v15, :cond_6

    .line 91
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Hosting "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "\nAttempting real game Activity inside this window"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    .line 92
    :cond_6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Host registry unavailable for "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "\nNo game Activity was substituted"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_2
    move-object v14, v2

    .line 95
    .end local v0    # "real":Landroid/content/Intent;
    .end local v15    # "prepared":Z
    goto :goto_3

    .line 93
    :catchall_0
    move-exception v0

    .line 94
    .local v0, "e":Ljava/lang/Throwable;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Host substitution unavailable: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 98
    .end local v0    # "e":Ljava/lang/Throwable;
    :cond_7
    :goto_3
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 99
    .local v0, "view":Landroid/widget/TextView;
    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 100
    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 101
    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 102
    const/16 v2, 0x30

    const/16 v3, 0x20

    invoke-virtual {v0, v3, v2, v3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 103
    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 104
    invoke-virtual {v1, v0}, Lcom/d0j/engine/vm/VMProxyActivity;->setContentView(Landroid/view/View;)V

    .line 105
    return-void
.end method

.method protected onDestroy()V
    .locals 3

    .line 108
    sget-object v0, Lcom/d0j/engine/vm/VMProxyActivity;->LIVE:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    .line 109
    .local v1, "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Lcom/d0j/engine/vm/VMProxyActivity;>;"
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p0, :cond_0

    sget-object v0, Lcom/d0j/engine/vm/VMProxyActivity;->LIVE:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_1

    .line 110
    .end local v1    # "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Lcom/d0j/engine/vm/VMProxyActivity;>;"
    :cond_0
    goto :goto_0

    .line 111
    :cond_1
    :goto_1
    invoke-static {p0}, Lcom/d0j/engine/D0JGameHud;->detach(Landroid/app/Activity;)V

    .line 112
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 113
    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 41
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 42
    sget-object v0, Lcom/d0j/engine/vm/VMProxyActivity;->LIVE:Ljava/util/List;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 43
    invoke-static {p0}, Lcom/d0j/engine/vm/VMActivityInputInjector;->bind(Landroid/app/Activity;)V

    .line 44
    return-void
.end method

.method protected processIndex()I
    .locals 1

    .line 27
    const/4 v0, 0x0

    return v0
.end method
