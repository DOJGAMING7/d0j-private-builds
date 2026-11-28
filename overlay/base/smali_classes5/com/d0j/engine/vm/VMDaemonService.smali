.class public Lcom/d0j/engine/vm/VMDaemonService;
.super Landroid/app/Service;
.source "VMDaemonService.java"


# static fields
.field public static final ACTION_START:Ljava/lang/String; = "com.d0j.engine.vm.START_DAEMON"

.field public static final ACTION_STOP:Ljava/lang/String; = "com.d0j.engine.vm.STOP_DAEMON"

.field private static final CHANNEL_ID:Ljava/lang/String; = "d0j_vm"

.field private static final NOTIFICATION_ID:I = 0x1e16

.field private static final TAG:Ljava/lang/String; = "D0JVM"


# instance fields
.field private bound:Z

.field private final connections:[Landroid/content/ServiceConnection;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 20
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 27
    const/4 v0, 0x4

    new-array v0, v0, [Landroid/content/ServiceConnection;

    iput-object v0, p0, Lcom/d0j/engine/vm/VMDaemonService;->connections:[Landroid/content/ServiceConnection;

    return-void
.end method

.method private bindChildren()V
    .locals 7

    .line 57
    iget-boolean v0, p0, Lcom/d0j/engine/vm/VMDaemonService;->bound:Z

    if-eqz v0, :cond_0

    return-void

    .line 58
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/d0j/engine/vm/VMDaemonService;->bound:Z

    .line 59
    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/Class;

    const/4 v2, 0x0

    const-class v3, Lcom/d0j/engine/vm/VMProxyService0;

    aput-object v3, v1, v2

    const-class v2, Lcom/d0j/engine/vm/VMProxyService1;

    aput-object v2, v1, v0

    const/4 v2, 0x2

    const-class v3, Lcom/d0j/engine/vm/VMProxyService2;

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const-class v3, Lcom/d0j/engine/vm/VMProxyService3;

    aput-object v3, v1, v2

    .line 63
    .local v1, "types":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_1

    .line 64
    move v3, v2

    .line 65
    .local v3, "index":I
    iget-object v4, p0, Lcom/d0j/engine/vm/VMDaemonService;->connections:[Landroid/content/ServiceConnection;

    new-instance v5, Lcom/d0j/engine/vm/VMDaemonService$1;

    invoke-direct {v5, p0, v3}, Lcom/d0j/engine/vm/VMDaemonService$1;-><init>(Lcom/d0j/engine/vm/VMDaemonService;I)V

    aput-object v5, v4, v2

    .line 75
    :try_start_0
    new-instance v4, Landroid/content/Intent;

    aget-object v5, v1, v2

    invoke-direct {v4, p0, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v5, p0, Lcom/d0j/engine/vm/VMDaemonService;->connections:[Landroid/content/ServiceConnection;

    aget-object v5, v5, v2

    invoke-virtual {p0, v4, v5, v0}, Lcom/d0j/engine/vm/VMDaemonService;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 79
    goto :goto_1

    .line 76
    :catch_0
    move-exception v4

    .line 77
    .local v4, "e":Ljava/lang/Exception;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Cannot bind VM process :p"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "D0JVM"

    invoke-static {v6, v5, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 78
    invoke-static {p0}, Lcom/d0j/engine/vm/VMCore;->get(Landroid/content/Context;)Lcom/d0j/engine/vm/VMCore;

    move-result-object v5

    invoke-virtual {v5, v3}, Lcom/d0j/engine/vm/VMCore;->onChildProcessLost(I)V

    .line 63
    .end local v3    # "index":I
    .end local v4    # "e":Ljava/lang/Exception;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 81
    .end local v2    # "i":I
    :cond_1
    return-void
.end method

.method private createChannel()V
    .locals 5

    .line 98
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_0

    return-void

    .line 99
    :cond_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/d0j/engine/vm/VMDaemonService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 100
    .local v0, "manager":Landroid/app/NotificationManager;
    if-nez v0, :cond_1

    return-void

    .line 101
    :cond_1
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "D0J VM host"

    const/4 v3, 0x2

    const-string v4, "d0j_vm"

    invoke-direct {v1, v4, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 103
    .local v1, "channel":Landroid/app/NotificationChannel;
    const-string v2, "Personal rootless game-host substrate"

    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 104
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 105
    return-void
.end method

.method private startForegroundCompat()V
    .locals 8

    .line 108
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/d0j/engine/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 109
    .local v0, "open":Landroid/content/Intent;
    const/high16 v1, 0x8000000

    .line 110
    .local v1, "flags":I
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x17

    if-lt v2, v3, :cond_0

    const/high16 v2, 0x4000000

    or-int/2addr v1, v2

    .line 111
    :cond_0
    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    .line 113
    .local v2, "pending":Landroid/app/PendingIntent;
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1a

    if-lt v3, v4, :cond_1

    .line 114
    new-instance v3, Landroid/app/Notification$Builder;

    const-string v4, "d0j_vm"

    invoke-direct {v3, p0, v4}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 115
    :cond_1
    new-instance v3, Landroid/app/Notification$Builder;

    invoke-direct {v3, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    :goto_0
    nop

    .line 116
    .local v3, "builder":Landroid/app/Notification$Builder;
    nop

    .line 117
    const-string v4, "D0J VM host"

    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Rootless substrate \u00b7 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 118
    invoke-static {}, Lcom/d0j/engine/vm/VMRuntime;->get()Lcom/d0j/engine/vm/VMInstrumentation;

    move-result-object v6

    invoke-interface {v6}, Lcom/d0j/engine/vm/VMInstrumentation;->missingReason()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v4

    .line 119
    const v5, 0x108009b

    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v4

    .line 120
    invoke-virtual {v4, v2}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v4

    .line 121
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v4

    .line 122
    invoke-virtual {v4}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v4

    .line 124
    .local v4, "notification":Landroid/app/Notification;
    :try_start_0
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x22

    const/16 v7, 0x1e16

    if-lt v5, v6, :cond_2

    .line 125
    const/high16 v5, 0x40000000    # 2.0f

    invoke-virtual {p0, v7, v4, v5}, Lcom/d0j/engine/vm/VMDaemonService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_1

    .line 128
    :cond_2
    invoke-virtual {p0, v7, v4}, Lcom/d0j/engine/vm/VMDaemonService;->startForeground(ILandroid/app/Notification;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 132
    :goto_1
    goto :goto_2

    .line 130
    :catch_0
    move-exception v5

    .line 131
    .local v5, "e":Ljava/lang/Exception;
    const-string v6, "D0JVM"

    const-string v7, "Foreground start failed"

    invoke-static {v6, v7, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 133
    .end local v5    # "e":Ljava/lang/Exception;
    :goto_2
    return-void
.end method

.method private unbindChildren()V
    .locals 3

    .line 84
    iget-boolean v0, p0, Lcom/d0j/engine/vm/VMDaemonService;->bound:Z

    if-nez v0, :cond_0

    return-void

    .line 85
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/d0j/engine/vm/VMDaemonService;->bound:Z

    .line 86
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/d0j/engine/vm/VMDaemonService;->connections:[Landroid/content/ServiceConnection;

    array-length v2, v1

    if-ge v0, v2, :cond_2

    .line 87
    aget-object v1, v1, v0

    if-nez v1, :cond_1

    goto :goto_2

    .line 89
    :cond_1
    :try_start_0
    invoke-virtual {p0, v1}, Lcom/d0j/engine/vm/VMDaemonService;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 90
    :catch_0
    move-exception v1

    :goto_1
    nop

    .line 91
    iget-object v1, p0, Lcom/d0j/engine/vm/VMDaemonService;->connections:[Landroid/content/ServiceConnection;

    const/4 v2, 0x0

    aput-object v2, v1, v0

    .line 86
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 93
    .end local v0    # "i":I
    :cond_2
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_3
    iget-object v1, p0, Lcom/d0j/engine/vm/VMDaemonService;->connections:[Landroid/content/ServiceConnection;

    array-length v1, v1

    if-ge v0, v1, :cond_3

    invoke-static {p0}, Lcom/d0j/engine/vm/VMCore;->get(Landroid/content/Context;)Lcom/d0j/engine/vm/VMCore;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/d0j/engine/vm/VMCore;->onChildProcessLost(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 94
    .end local v0    # "i":I
    :cond_3
    invoke-static {p0}, Lcom/d0j/engine/vm/VMCore;->get(Landroid/content/Context;)Lcom/d0j/engine/vm/VMCore;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/d0j/engine/vm/VMCore;->onChildProcessLost(I)V

    .line 95
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1
    .param p1, "intent"    # Landroid/content/Intent;

    .line 30
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .locals 0

    .line 33
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 34
    invoke-direct {p0}, Lcom/d0j/engine/vm/VMDaemonService;->createChannel()V

    .line 35
    return-void
.end method

.method public onDestroy()V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/d0j/engine/vm/VMDaemonService;->unbindChildren()V

    .line 53
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 54
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 3
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "flags"    # I
    .param p3, "startId"    # I

    .line 38
    if-nez p1, :cond_0

    const-string v0, "com.d0j.engine.vm.START_DAEMON"

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 39
    .local v0, "action":Ljava/lang/String;
    :goto_0
    const-string v1, "com.d0j.engine.vm.STOP_DAEMON"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 40
    invoke-direct {p0}, Lcom/d0j/engine/vm/VMDaemonService;->unbindChildren()V

    .line 41
    invoke-virtual {p0}, Lcom/d0j/engine/vm/VMDaemonService;->stopSelf()V

    .line 42
    const/4 v1, 0x2

    return v1

    .line 45
    :cond_1
    invoke-direct {p0}, Lcom/d0j/engine/vm/VMDaemonService;->startForegroundCompat()V

    .line 46
    invoke-direct {p0}, Lcom/d0j/engine/vm/VMDaemonService;->bindChildren()V

    .line 47
    invoke-static {p0}, Lcom/d0j/engine/vm/VMCore;->get(Landroid/content/Context;)Lcom/d0j/engine/vm/VMCore;

    move-result-object v1

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Lcom/d0j/engine/vm/VMCore;->onChildProcessReady(I)V

    .line 48
    const/4 v1, 0x1

    return v1
.end method
