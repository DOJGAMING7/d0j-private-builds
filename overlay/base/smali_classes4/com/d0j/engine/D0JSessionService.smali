.class public Lcom/d0j/engine/D0JSessionService;
.super Landroid/app/Service;
.source "D0JSessionService.java"


# static fields
.field public static final ACTION_CLEAR_LINES:Ljava/lang/String; = "com.d0j.engine.action.CLEAR_LINES"

.field public static final ACTION_HOSTING_FAILED:Ljava/lang/String; = "com.d0j.engine.action.HOSTING_FAILED"

.field public static final ACTION_OPEN_MENU:Ljava/lang/String; = "com.d0j.engine.action.OPEN_MENU"

.field public static final ACTION_SHOW_TOAST:Ljava/lang/String; = "com.d0j.engine.action.SHOW_TOAST"

.field public static final ACTION_START_SESSION:Ljava/lang/String; = "com.d0j.engine.action.START_SESSION"

.field public static final ACTION_STOP_SESSION:Ljava/lang/String; = "com.d0j.engine.action.STOP_SESSION"

.field public static final ACTION_UPDATE_LINES:Ljava/lang/String; = "com.d0j.engine.action.UPDATE_LINES"

.field public static final ACTION_UPDATE_STATUS:Ljava/lang/String; = "com.d0j.engine.action.UPDATE_STATUS"

.field private static final CHANNEL_ID:Ljava/lang/String; = "d0j_session"

.field private static final NOTIFICATION_ID:I = 0x1e15

.field private static volatile active:Z


# instance fields
.field private gameExitTicks:I

.field private final main:Landroid/os/Handler;

.field private sessionPackage:Ljava/lang/String;

.field private final sessionWatchdog:Ljava/lang/Runnable;

.field private statusState:Ljava/lang/String;

.field private statusText:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetgameExitTicks(Lcom/d0j/engine/D0JSessionService;)I
    .locals 0

    iget p0, p0, Lcom/d0j/engine/D0JSessionService;->gameExitTicks:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmain(Lcom/d0j/engine/D0JSessionService;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/d0j/engine/D0JSessionService;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputgameExitTicks(Lcom/d0j/engine/D0JSessionService;I)V
    .locals 0

    iput p1, p0, Lcom/d0j/engine/D0JSessionService;->gameExitTicks:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mgameExited(Lcom/d0j/engine/D0JSessionService;)Z
    .locals 0

    invoke-direct {p0}, Lcom/d0j/engine/D0JSessionService;->gameExited()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mstopSessionInternal(Lcom/d0j/engine/D0JSessionService;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/d0j/engine/D0JSessionService;->stopSessionInternal(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetactive()Z
    .locals 1

    sget-boolean v0, Lcom/d0j/engine/D0JSessionService;->active:Z

    return v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 38
    const/4 v0, 0x0

    sput-boolean v0, Lcom/d0j/engine/D0JSessionService;->active:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 26
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 40
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/d0j/engine/D0JSessionService;->main:Landroid/os/Handler;

    .line 41
    const-string v0, "com.miniclip.eightballpool"

    iput-object v0, p0, Lcom/d0j/engine/D0JSessionService;->sessionPackage:Ljava/lang/String;

    .line 42
    const-string v0, "Session active"

    iput-object v0, p0, Lcom/d0j/engine/D0JSessionService;->statusText:Ljava/lang/String;

    .line 43
    const-string v0, "running"

    iput-object v0, p0, Lcom/d0j/engine/D0JSessionService;->statusState:Ljava/lang/String;

    .line 44
    const/4 v0, 0x0

    iput v0, p0, Lcom/d0j/engine/D0JSessionService;->gameExitTicks:I

    .line 46
    new-instance v0, Lcom/d0j/engine/D0JSessionService$1;

    invoke-direct {v0, p0}, Lcom/d0j/engine/D0JSessionService$1;-><init>(Lcom/d0j/engine/D0JSessionService;)V

    iput-object v0, p0, Lcom/d0j/engine/D0JSessionService;->sessionWatchdog:Ljava/lang/Runnable;

    return-void
.end method

.method private appPi()Landroid/app/PendingIntent;
    .locals 3

    .line 181
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/d0j/engine/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 182
    const/high16 v1, 0x30000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 183
    const-string v1, "openMenu"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    .line 184
    .local v0, "i":Landroid/content/Intent;
    nop

    .line 185
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v1, v2, :cond_0

    const/high16 v1, 0x4000000

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const/high16 v2, 0x8000000

    or-int/2addr v1, v2

    .line 186
    .local v1, "flags":I
    const/16 v2, 0x63

    invoke-static {p0, v2, v0, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    return-object v2
.end method

.method private createChannel()V
    .locals 5

    .line 164
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_0

    return-void

    .line 165
    :cond_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/d0j/engine/D0JSessionService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 166
    .local v0, "manager":Landroid/app/NotificationManager;
    if-eqz v0, :cond_2

    const-string v1, "d0j_session"

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 167
    :cond_1
    new-instance v2, Landroid/app/NotificationChannel;

    const-string v3, "SNAKE ENGINE Session"

    const/4 v4, 0x2

    invoke-direct {v2, v1, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    move-object v1, v2

    .line 168
    .local v1, "channel":Landroid/app/NotificationChannel;
    const-string v2, "SNAKE ENGINE session status and actions"

    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 169
    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setLightColor(I)V

    .line 170
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 171
    return-void

    .line 166
    .end local v1    # "channel":Landroid/app/NotificationChannel;
    :cond_2
    :goto_0
    return-void
.end method

.method private gameExited()Z
    .locals 7

    .line 230
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 231
    .local v1, "args":Landroid/os/Bundle;
    const-string v2, "op"

    const-string v3, "sessionWatch"

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 232
    invoke-virtual {p0}, Lcom/d0j/engine/D0JSessionService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 233
    invoke-static {p0}, Lcom/d0j/engine/vm/SystemCallProvider;->uri(Landroid/content/Context;)Landroid/net/Uri;

    move-result-object v3

    const-string v4, "VM"

    .line 232
    const/4 v5, 0x0

    invoke-virtual {v2, v3, v4, v5, v1}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v2

    .line 235
    .local v2, "response":Landroid/os/Bundle;
    if-nez v2, :cond_0

    return v0

    .line 236
    :cond_0
    const-string v3, "json"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 237
    .local v3, "json":Ljava/lang/String;
    if-eqz v3, :cond_2

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    .line 238
    :cond_1
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 239
    .local v4, "value":Lorg/json/JSONObject;
    const-string v5, "verdict"

    const-string v6, "UNKNOWN"

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 240
    .local v5, "verdict":Ljava/lang/String;
    const-string v6, "GAME_EXITED"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 237
    .end local v4    # "value":Lorg/json/JSONObject;
    .end local v5    # "verdict":Ljava/lang/String;
    :cond_2
    :goto_0
    return v0

    .line 241
    .end local v1    # "args":Landroid/os/Bundle;
    .end local v2    # "response":Landroid/os/Bundle;
    .end local v3    # "json":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 242
    .local v1, "ignored":Ljava/lang/Exception;
    return v0
.end method

.method private handleStatusUpdate(Landroid/content/Intent;)V
    .locals 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 132
    if-nez p1, :cond_0

    return-void

    .line 133
    :cond_0
    const-string v0, "text"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 134
    .local v0, "text":Ljava/lang/String;
    const-string v1, "status"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 135
    .local v1, "state":Ljava/lang/String;
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/d0j/engine/D0JSessionService;->statusText:Ljava/lang/String;

    .line 136
    :cond_1
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/d0j/engine/D0JSessionService;->statusState:Ljava/lang/String;

    .line 137
    :cond_2
    const-string v2, "session_status"

    iget-object v3, p0, Lcom/d0j/engine/D0JSessionService;->statusState:Ljava/lang/String;

    invoke-static {p0, v2, v3}, Lcom/d0j/engine/D0JPrefs;->setString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 138
    const-string v2, "session_status_text"

    iget-object v3, p0, Lcom/d0j/engine/D0JSessionService;->statusText:Ljava/lang/String;

    invoke-static {p0, v2, v3}, Lcom/d0j/engine/D0JPrefs;->setString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 139
    sget-boolean v2, Lcom/d0j/engine/D0JSessionService;->active:Z

    if-eqz v2, :cond_3

    invoke-direct {p0}, Lcom/d0j/engine/D0JSessionService;->startForegroundCompat()V

    .line 140
    :cond_3
    return-void
.end method

.method public static isActive()Z
    .locals 1

    .line 66
    sget-boolean v0, Lcom/d0j/engine/D0JSessionService;->active:Z

    return v0
.end method

.method private openApp()V
    .locals 3

    .line 221
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/d0j/engine/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 222
    .local v0, "i":Landroid/content/Intent;
    const/high16 v1, 0x34000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 223
    const-string v1, "openMenu"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 224
    invoke-virtual {p0, v0}, Lcom/d0j/engine/D0JSessionService;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .end local v0    # "i":Landroid/content/Intent;
    goto :goto_0

    .line 225
    :catch_0
    move-exception v0

    :goto_0
    nop

    .line 226
    return-void
.end method

.method private servicePi(Ljava/lang/String;I)Landroid/app/PendingIntent;
    .locals 3
    .param p1, "action"    # Ljava/lang/String;
    .param p2, "req"    # I

    .line 174
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/d0j/engine/D0JSessionService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 175
    .local v0, "i":Landroid/content/Intent;
    nop

    .line 176
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v1, v2, :cond_0

    const/high16 v1, 0x4000000

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const/high16 v2, 0x8000000

    or-int/2addr v1, v2

    .line 177
    .local v1, "flags":I
    invoke-static {p0, p2, v0, v1}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    return-object v2
.end method

.method private showToast(Ljava/lang/String;)V
    .locals 1
    .param p1, "text"    # Ljava/lang/String;

    .line 213
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 215
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 216
    :catch_0
    move-exception v0

    :goto_0
    nop

    .line 217
    return-void

    .line 213
    :cond_1
    :goto_1
    return-void
.end method

.method private startForegroundCompat()V
    .locals 6

    .line 190
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 191
    new-instance v0, Landroid/app/Notification$Builder;

    const-string v1, "d0j_session"

    invoke-direct {v0, p0, v1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 192
    :cond_0
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-direct {v0, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    :goto_0
    nop

    .line 193
    .local v0, "b":Landroid/app/Notification$Builder;
    const-string v1, "SNAKE ENGINE active"

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 194
    const-string v2, "SNAKE ENGINE is running in background"

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/d0j/engine/D0JSessionService;->statusText:Ljava/lang/String;

    .line 195
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setSubText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    sget v2, Lcom/d0j/engine/R$drawable;->ic_snake_badge:I

    .line 196
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 197
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 198
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 199
    invoke-direct {p0}, Lcom/d0j/engine/D0JSessionService;->appPi()Landroid/app/PendingIntent;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v1

    new-instance v3, Landroid/app/Notification$Action$Builder;

    sget v4, Lcom/d0j/engine/R$drawable;->ic_snake_badge:I

    .line 201
    const-string v5, "com.d0j.engine.action.OPEN_MENU"

    invoke-direct {p0, v5, v2}, Lcom/d0j/engine/D0JSessionService;->servicePi(Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object v2

    const-string v5, "Open Menu"

    invoke-direct {v3, v4, v5, v2}, Landroid/app/Notification$Action$Builder;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v3}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v2

    .line 200
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object v1

    new-instance v2, Landroid/app/Notification$Action$Builder;

    sget v3, Lcom/d0j/engine/R$drawable;->ic_snake_badge:I

    .line 203
    const-string v4, "com.d0j.engine.action.STOP_SESSION"

    const/4 v5, 0x2

    invoke-direct {p0, v4, v5}, Lcom/d0j/engine/D0JSessionService;->servicePi(Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object v4

    const-string v5, "Stop"

    invoke-direct {v2, v3, v5, v4}, Landroid/app/Notification$Action$Builder;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v2}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v2

    .line 202
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 204
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v1

    .line 205
    .local v1, "n":Landroid/app/Notification;
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x22

    const/16 v4, 0x1e15

    if-lt v2, v3, :cond_1

    .line 206
    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {p0, v4, v1, v2}, Lcom/d0j/engine/D0JSessionService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_1

    .line 208
    :cond_1
    invoke-virtual {p0, v4, v1}, Lcom/d0j/engine/D0JSessionService;->startForeground(ILandroid/app/Notification;)V

    .line 210
    :goto_1
    return-void
.end method

.method private startSessionInternal(Landroid/content/Intent;)V
    .locals 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 114
    if-eqz p1, :cond_2

    .line 115
    const-string v0, "packageName"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 116
    .local v0, "pkg":Ljava/lang/String;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/d0j/engine/D0JSessionService;->sessionPackage:Ljava/lang/String;

    .line 117
    :cond_0
    const-string v1, "text"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 118
    .local v1, "text":Ljava/lang/String;
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/d0j/engine/D0JSessionService;->statusText:Ljava/lang/String;

    .line 119
    :cond_1
    const-string v2, "status"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 120
    .local v2, "state":Ljava/lang/String;
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/d0j/engine/D0JSessionService;->statusState:Ljava/lang/String;

    .line 122
    .end local v0    # "pkg":Ljava/lang/String;
    .end local v1    # "text":Ljava/lang/String;
    .end local v2    # "state":Ljava/lang/String;
    :cond_2
    const/4 v0, 0x1

    sput-boolean v0, Lcom/d0j/engine/D0JSessionService;->active:Z

    .line 123
    const/4 v1, 0x0

    iput v1, p0, Lcom/d0j/engine/D0JSessionService;->gameExitTicks:I

    .line 124
    const-string v1, "session_active"

    invoke-static {p0, v1, v0}, Lcom/d0j/engine/D0JPrefs;->setBoolean(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 125
    const-string v0, "session_package"

    iget-object v1, p0, Lcom/d0j/engine/D0JSessionService;->sessionPackage:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lcom/d0j/engine/D0JPrefs;->setString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    invoke-direct {p0}, Lcom/d0j/engine/D0JSessionService;->startForegroundCompat()V

    .line 127
    iget-object v0, p0, Lcom/d0j/engine/D0JSessionService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/d0j/engine/D0JSessionService;->sessionWatchdog:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 128
    iget-object v0, p0, Lcom/d0j/engine/D0JSessionService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/d0j/engine/D0JSessionService;->sessionWatchdog:Ljava/lang/Runnable;

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 129
    return-void
.end method

.method private stopSessionInternal()V
    .locals 1

    .line 143
    const-string v0, "manual"

    invoke-direct {p0, v0}, Lcom/d0j/engine/D0JSessionService;->stopSessionInternal(Ljava/lang/String;)V

    .line 144
    return-void
.end method

.method private stopSessionInternal(Ljava/lang/String;)V
    .locals 3
    .param p1, "reason"    # Ljava/lang/String;

    .line 147
    const/4 v0, 0x0

    sput-boolean v0, Lcom/d0j/engine/D0JSessionService;->active:Z

    .line 148
    iput v0, p0, Lcom/d0j/engine/D0JSessionService;->gameExitTicks:I

    .line 149
    const-string v1, "session_active"

    invoke-static {p0, v1, v0}, Lcom/d0j/engine/D0JPrefs;->setBoolean(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 150
    const-string v0, "session_status"

    const-string v1, "stopped"

    invoke-static {p0, v0, v1}, Lcom/d0j/engine/D0JPrefs;->setString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 151
    const-string v0, "session_status_text"

    const-string v1, "Session stopped"

    invoke-static {p0, v0, v1}, Lcom/d0j/engine/D0JPrefs;->setString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 152
    const-string v0, "{}"

    invoke-static {p0, v0}, Lcom/d0j/engine/D0JGameHud;->pushLines(Landroid/content/Context;Ljava/lang/String;)V

    .line 153
    invoke-static {}, Lcom/d0j/engine/D0JGameHud;->clearLines()V

    .line 154
    if-nez p1, :cond_0

    const-string v0, "manual"

    goto :goto_0

    :cond_0
    move-object v0, p1

    :goto_0
    invoke-static {v0}, Lcom/d0j/engine/D0JNativePlugin;->notifySessionEnded(Ljava/lang/String;)V

    .line 155
    iget-object v0, p0, Lcom/d0j/engine/D0JSessionService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/d0j/engine/D0JSessionService;->sessionWatchdog:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 157
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    const/4 v2, 0x1

    if-lt v0, v1, :cond_1

    invoke-virtual {p0, v2}, Lcom/d0j/engine/D0JSessionService;->stopForeground(I)V

    goto :goto_1

    .line 158
    :cond_1
    invoke-virtual {p0, v2}, Lcom/d0j/engine/D0JSessionService;->stopForeground(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 159
    :catch_0
    move-exception v0

    :goto_1
    nop

    .line 160
    invoke-virtual {p0}, Lcom/d0j/engine/D0JSessionService;->stopSelf()V

    .line 161
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1
    .param p1, "intent"    # Landroid/content/Intent;

    .line 68
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .locals 0

    .line 71
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 72
    invoke-direct {p0}, Lcom/d0j/engine/D0JSessionService;->createChannel()V

    .line 73
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 6
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "flags"    # I
    .param p3, "startId"    # I

    .line 76
    const-string v0, "com.d0j.engine.action.START_SESSION"

    if-nez p1, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    .line 77
    .local v1, "action":Ljava/lang/String;
    :goto_0
    if-nez v1, :cond_1

    const-string v1, "com.d0j.engine.action.START_SESSION"

    .line 79
    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x1

    sparse-switch v2, :sswitch_data_0

    :cond_2
    goto :goto_1

    :sswitch_0
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x7

    goto :goto_2

    :sswitch_1
    const-string v0, "com.d0j.engine.action.CLEAR_LINES"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x4

    goto :goto_2

    :sswitch_2
    const-string v0, "com.d0j.engine.action.UPDATE_LINES"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x3

    goto :goto_2

    :sswitch_3
    const-string v0, "com.d0j.engine.action.OPEN_MENU"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x5

    goto :goto_2

    :sswitch_4
    const-string v0, "com.d0j.engine.action.STOP_SESSION"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    goto :goto_2

    :sswitch_5
    const-string v0, "com.d0j.engine.action.HOSTING_FAILED"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x6

    goto :goto_2

    :sswitch_6
    const-string v0, "com.d0j.engine.action.UPDATE_STATUS"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    goto :goto_2

    :sswitch_7
    const-string v0, "com.d0j.engine.action.SHOW_TOAST"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x2

    goto :goto_2

    :goto_1
    const/4 v0, -0x1

    :goto_2
    const-string v2, ""

    const-string v5, "{}"

    packed-switch v0, :pswitch_data_0

    .line 108
    invoke-direct {p0, p1}, Lcom/d0j/engine/D0JSessionService;->startSessionInternal(Landroid/content/Intent;)V

    .line 109
    return v4

    .line 101
    :pswitch_0
    invoke-static {p0, v5}, Lcom/d0j/engine/D0JGameHud;->pushLines(Landroid/content/Context;Ljava/lang/String;)V

    .line 103
    if-nez p1, :cond_3

    goto :goto_3

    :cond_3
    const-string v0, "reason"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 102
    :goto_3
    invoke-static {v2}, Lcom/d0j/engine/D0JNativePlugin;->notifyHostingFailed(Ljava/lang/String;)V

    .line 104
    invoke-virtual {p0}, Lcom/d0j/engine/D0JSessionService;->stopSelf()V

    .line 105
    return v3

    .line 98
    :pswitch_1
    invoke-direct {p0}, Lcom/d0j/engine/D0JSessionService;->openApp()V

    .line 99
    return v4

    .line 95
    :pswitch_2
    invoke-static {p0, v5}, Lcom/d0j/engine/D0JGameHud;->pushLines(Landroid/content/Context;Ljava/lang/String;)V

    .line 96
    return v4

    .line 92
    :pswitch_3
    if-nez p1, :cond_4

    goto :goto_4

    :cond_4
    const-string v0, "json"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_4
    invoke-static {p0, v5}, Lcom/d0j/engine/D0JGameHud;->pushLines(Landroid/content/Context;Ljava/lang/String;)V

    .line 93
    return v4

    .line 88
    :pswitch_4
    sget-boolean v0, Lcom/d0j/engine/D0JSessionService;->active:Z

    if-nez v0, :cond_5

    invoke-direct {p0, p1}, Lcom/d0j/engine/D0JSessionService;->startSessionInternal(Landroid/content/Intent;)V

    .line 89
    :cond_5
    if-nez p1, :cond_6

    goto :goto_5

    :cond_6
    const-string v0, "text"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_5
    invoke-direct {p0, v2}, Lcom/d0j/engine/D0JSessionService;->showToast(Ljava/lang/String;)V

    .line 90
    return v4

    .line 84
    :pswitch_5
    invoke-direct {p0, p1}, Lcom/d0j/engine/D0JSessionService;->handleStatusUpdate(Landroid/content/Intent;)V

    .line 85
    sget-boolean v0, Lcom/d0j/engine/D0JSessionService;->active:Z

    if-nez v0, :cond_7

    invoke-direct {p0, p1}, Lcom/d0j/engine/D0JSessionService;->startSessionInternal(Landroid/content/Intent;)V

    .line 86
    :cond_7
    return v4

    .line 81
    :pswitch_6
    invoke-direct {p0}, Lcom/d0j/engine/D0JSessionService;->stopSessionInternal()V

    .line 82
    return v3

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6a811c12 -> :sswitch_7
        -0x58327e21 -> :sswitch_6
        -0x377bf3d5 -> :sswitch_5
        -0x26ca315e -> :sswitch_4
        0x2d43ab6b -> :sswitch_3
        0x368ea752 -> :sswitch_2
        0x481f95c4 -> :sswitch_1
        0x5dea5130 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onTaskRemoved(Landroid/content/Intent;)V
    .locals 1
    .param p1, "rootIntent"    # Landroid/content/Intent;

    .line 247
    sget-boolean v0, Lcom/d0j/engine/D0JSessionService;->active:Z

    if-eqz v0, :cond_0

    const-string v0, "TASK_REMOVED"

    invoke-direct {p0, v0}, Lcom/d0j/engine/D0JSessionService;->stopSessionInternal(Ljava/lang/String;)V

    .line 248
    :cond_0
    invoke-super {p0, p1}, Landroid/app/Service;->onTaskRemoved(Landroid/content/Intent;)V

    .line 249
    return-void
.end method
