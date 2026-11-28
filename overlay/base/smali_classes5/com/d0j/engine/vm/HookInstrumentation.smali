.class public final Lcom/d0j/engine/vm/HookInstrumentation;
.super Landroid/app/Instrumentation;
.source "HookInstrumentation.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "D0JVM"

.field private static volatile noticeSent:Z


# instance fields
.field private final base:Landroid/app/Instrumentation;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 27
    const/4 v0, 0x0

    sput-boolean v0, Lcom/d0j/engine/vm/HookInstrumentation;->noticeSent:Z

    return-void
.end method

.method public constructor <init>(Landroid/app/Instrumentation;)V
    .locals 0
    .param p1, "base"    # Landroid/app/Instrumentation;

    .line 30
    invoke-direct {p0}, Landroid/app/Instrumentation;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/d0j/engine/vm/HookInstrumentation;->base:Landroid/app/Instrumentation;

    .line 32
    return-void
.end method

.method private static hostedLifecycleFailed(Landroid/app/Activity;Ljava/lang/Throwable;Ljava/lang/String;)V
    .locals 6
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "e"    # Ljava/lang/Throwable;
    .param p2, "stage"    # Ljava/lang/String;

    .line 201
    const/4 v0, 0x0

    if-nez p0, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    .line 202
    .local v1, "intent":Landroid/content/Intent;
    :goto_0
    if-eqz v1, :cond_4

    const-string v2, "vmSubstitute"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_3

    .line 207
    :cond_1
    invoke-static {}, Lcom/d0j/engine/vm/VMCore;->peek()Lcom/d0j/engine/vm/VMCore;

    move-result-object v2

    .line 208
    .local v2, "core":Lcom/d0j/engine/vm/VMCore;
    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v2}, Lcom/d0j/engine/vm/VMCore;->context()Landroid/content/Context;

    move-result-object v0

    .line 209
    .local v0, "context":Landroid/content/Context;
    :goto_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "GAME_LIFECYCLE_FAIL:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/d0j/engine/vm/HookInstrumentation;->markGameStage(Landroid/app/Activity;Ljava/lang/String;)V

    .line 210
    invoke-static {v0, p2, p1}, Lcom/d0j/engine/vm/HookInstrumentation;->saveHostingError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 211
    invoke-static {p0}, Lcom/d0j/engine/vm/HookInstrumentation;->markCalled(Landroid/app/Activity;)V

    .line 213
    const-string v3, "onDestroy"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 214
    const-string v3, "vmPackage"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "lifecycle: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v3, v4}, Lcom/d0j/engine/vm/HookInstrumentation;->hostingFailed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 216
    :cond_3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Hosted lifecycle failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "D0JVM"

    invoke-static {v4, v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 217
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v3

    .line 218
    :goto_2
    return-void

    .line 203
    .end local v0    # "context":Landroid/content/Context;
    .end local v2    # "core":Lcom/d0j/engine/vm/VMCore;
    :cond_4
    :goto_3
    instance-of v0, p1, Ljava/lang/RuntimeException;

    if-nez v0, :cond_6

    .line 204
    instance-of v0, p1, Ljava/lang/Error;

    if-eqz v0, :cond_5

    move-object v0, p1

    check-cast v0, Ljava/lang/Error;

    throw v0

    .line 205
    :cond_5
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 203
    :cond_6
    move-object v0, p1

    check-cast v0, Ljava/lang/RuntimeException;

    throw v0
.end method

.method private static hostingFailed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "detail"    # Ljava/lang/String;

    .line 258
    const-string v0, ""

    invoke-static {p0, p2}, Lcom/d0j/engine/vm/VMHosting;->markDisabled(Landroid/content/Context;Ljava/lang/String;)V

    .line 261
    :try_start_0
    invoke-static {}, Lcom/d0j/engine/vm/VMProxyActivity;->finishAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 262
    :goto_0
    sget-boolean v1, Lcom/d0j/engine/vm/HookInstrumentation;->noticeSent:Z

    if-eqz v1, :cond_0

    return-void

    .line 263
    :cond_0
    const/4 v1, 0x1

    sput-boolean v1, Lcom/d0j/engine/vm/HookInstrumentation;->noticeSent:Z

    .line 265
    if-nez p0, :cond_1

    return-void

    .line 266
    :cond_1
    :try_start_1
    const-string v1, "session_package"

    invoke-static {p0, v1, v0}, Lcom/d0j/engine/D0JPrefs;->getString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 267
    .local v1, "sessionPkg":Ljava/lang/String;
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    move-object v2, p1

    goto :goto_2

    :cond_3
    :goto_1
    move-object v2, v1

    .line 268
    .local v2, "selected":Ljava/lang/String;
    :goto_2
    new-instance v3, Landroid/content/Intent;

    const-class v4, Lcom/d0j/engine/D0JSessionService;

    invoke-direct {v3, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v4, "com.d0j.engine.action.HOSTING_FAILED"

    .line 269
    invoke-virtual {v3, v4}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    const-string v4, "reason"

    .line 270
    if-nez p2, :cond_4

    const-string v5, "UNKNOWN"

    goto :goto_3

    :cond_4
    move-object v5, p2

    :goto_3
    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    const-string v4, "packageName"

    .line 271
    if-nez v2, :cond_5

    goto :goto_4

    :cond_5
    move-object v0, v2

    :goto_4
    invoke-virtual {v3, v4, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 272
    .local v0, "intent":Landroid/content/Intent;
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 275
    nop

    .end local v0    # "intent":Landroid/content/Intent;
    .end local v1    # "sessionPkg":Ljava/lang/String;
    .end local v2    # "selected":Ljava/lang/String;
    goto :goto_5

    .line 273
    :catchall_1
    move-exception v0

    .line 274
    .local v0, "e":Ljava/lang/Throwable;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Could not report hosting failure: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "D0JVM"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_5
    return-void
.end method

.method private static isShortcutIdentityMismatch(Ljava/lang/Thread;Ljava/lang/Throwable;)Z
    .locals 4
    .param p0, "thread"    # Ljava/lang/Thread;
    .param p1, "error"    # Ljava/lang/Throwable;

    .line 228
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    const-string v1, "initialize-shortcuts"

    invoke-virtual {p0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 229
    :cond_0
    move-object v1, p1

    .line 230
    .local v1, "cursor":Ljava/lang/Throwable;
    :goto_0
    if-eqz v1, :cond_2

    .line 231
    instance-of v2, v1, Ljava/lang/SecurityException;

    if-eqz v2, :cond_1

    .line 232
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    .line 233
    .local v2, "message":Ljava/lang/String;
    if-eqz v2, :cond_1

    const-string v3, "Calling package name mismatch"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v0, 0x1

    return v0

    .line 235
    .end local v2    # "message":Ljava/lang/String;
    :cond_1
    invoke-virtual {v1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    goto :goto_0

    .line 237
    :cond_2
    return v0

    .line 228
    .end local v1    # "cursor":Ljava/lang/Throwable;
    :cond_3
    :goto_1
    return v0
.end method

.method private static markCalled(Landroid/app/Activity;)V
    .locals 3
    .param p0, "activity"    # Landroid/app/Activity;

    .line 280
    if-nez p0, :cond_0

    return-void

    .line 282
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 283
    .local v0, "type":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :goto_0
    if-eqz v0, :cond_1

    .line 285
    :try_start_1
    const-string v1, "mCalled"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 286
    .local v1, "field":Ljava/lang/reflect/Field;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 287
    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V
    :try_end_1
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 288
    return-void

    .line 289
    .end local v1    # "field":Ljava/lang/reflect/Field;
    :catch_0
    move-exception v1

    .line 290
    .local v1, "e":Ljava/lang/NoSuchFieldException;
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object v0, v2

    .line 291
    .end local v1    # "e":Ljava/lang/NoSuchFieldException;
    goto :goto_0

    .line 283
    .end local v0    # "type":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_1
    goto :goto_1

    .line 293
    :catchall_0
    move-exception v0

    :goto_1
    nop

    .line 294
    return-void
.end method

.method private static markGameStage(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 4
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "stage"    # Ljava/lang/String;

    .line 143
    const/4 v0, 0x0

    if-nez p0, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    .line 144
    .local v1, "intent":Landroid/content/Intent;
    :goto_0
    if-eqz v1, :cond_3

    const-string v2, "vmSubstitute"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_2

    .line 145
    :cond_1
    invoke-static {}, Lcom/d0j/engine/vm/VMCore;->peek()Lcom/d0j/engine/vm/VMCore;

    move-result-object v2

    .line 146
    .local v2, "core":Lcom/d0j/engine/vm/VMCore;
    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v2}, Lcom/d0j/engine/vm/VMCore;->context()Landroid/content/Context;

    move-result-object v0

    :goto_1
    invoke-static {v0, p1}, Lcom/d0j/engine/vm/VMHosting;->markStage(Landroid/content/Context;Ljava/lang/String;)V

    .line 147
    return-void

    .line 144
    .end local v2    # "core":Lcom/d0j/engine/vm/VMCore;
    :cond_3
    :goto_2
    return-void
.end method

.method private static proxyIndex(Ljava/lang/String;)I
    .locals 4
    .param p0, "className"    # Ljava/lang/String;

    .line 39
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 41
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 42
    .local v1, "tail":Ljava/lang/String;
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 43
    .local v2, "value":I
    if-ltz v2, :cond_1

    const/4 v3, 0x3

    if-gt v2, v3, :cond_1

    return v2

    .line 44
    .end local v1    # "tail":Ljava/lang/String;
    .end local v2    # "value":I
    :catch_0
    move-exception v1

    :cond_1
    nop

    .line 45
    return v0
.end method

.method public static recordUncaught(Landroid/content/Context;Ljava/lang/Thread;Ljava/lang/Throwable;)Z
    .locals 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "thread"    # Ljava/lang/Thread;
    .param p2, "error"    # Ljava/lang/Throwable;

    .line 242
    if-nez p1, :cond_0

    const-string v0, "unknown"

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v0

    .line 243
    .local v0, "name":Ljava/lang/String;
    :goto_0
    invoke-static {}, Lcom/d0j/engine/vm/VMCore;->peek()Lcom/d0j/engine/vm/VMCore;

    move-result-object v1

    .line 244
    .local v1, "core":Lcom/d0j/engine/vm/VMCore;
    const/4 v2, 0x0

    if-nez p0, :cond_2

    if-nez v1, :cond_1

    move-object v3, v2

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Lcom/d0j/engine/vm/VMCore;->context()Landroid/content/Context;

    move-result-object v3

    goto :goto_1

    :cond_2
    move-object v3, p0

    .line 245
    .local v3, "report":Landroid/content/Context;
    :goto_1
    invoke-static {p1, p2}, Lcom/d0j/engine/vm/HookInstrumentation;->isShortcutIdentityMismatch(Ljava/lang/Thread;Ljava/lang/Throwable;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 246
    const-string v2, "nonfatal:shortcut-identity"

    invoke-static {v3, v2, p2}, Lcom/d0j/engine/vm/HookInstrumentation;->saveHostingError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 247
    const-string v2, "NONFATAL_SHORTCUT_SKIPPED"

    invoke-static {v3, v2}, Lcom/d0j/engine/vm/VMHosting;->markStage(Landroid/content/Context;Ljava/lang/String;)V

    .line 248
    const/4 v2, 0x0

    return v2

    .line 250
    :cond_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "UNCAUGHT:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/d0j/engine/vm/VMHosting;->markStage(Landroid/content/Context;Ljava/lang/String;)V

    .line 251
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "uncaught:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, p2}, Lcom/d0j/engine/vm/HookInstrumentation;->saveHostingError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 252
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v2, v4}, Lcom/d0j/engine/vm/HookInstrumentation;->hostingFailed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    const/4 v2, 0x1

    return v2
.end method

.method private static saveHostingError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "stage"    # Ljava/lang/String;
    .param p2, "error"    # Ljava/lang/Throwable;

    .line 299
    :try_start_0
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 300
    .local v0, "writer":Ljava/io/StringWriter;
    new-instance v1, Ljava/io/PrintWriter;

    invoke-direct {v1, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 301
    .local v1, "out":Ljava/io/PrintWriter;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "stage="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 302
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1c

    if-lt v2, v3, :cond_0

    .line 303
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "process="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Landroid/app/Application;->getProcessName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 305
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "thread="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 306
    invoke-virtual {p2, v1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 307
    invoke-virtual {v1}, Ljava/io/PrintWriter;->flush()V

    .line 308
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/d0j/engine/vm/VMHosting;->markError(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v0    # "writer":Ljava/io/StringWriter;
    .end local v1    # "out":Ljava/io/PrintWriter;
    goto :goto_0

    .line 309
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 310
    return-void
.end method


# virtual methods
.method public base()Landroid/app/Instrumentation;
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/d0j/engine/vm/HookInstrumentation;->base:Landroid/app/Instrumentation;

    return-object v0
.end method

.method public callActivityOnCreate(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 13
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "icicle"    # Landroid/os/Bundle;

    .line 88
    const-string v0, "D0JVM"

    const/4 v1, 0x0

    if-nez p1, :cond_0

    move-object v2, v1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    .line 89
    .local v2, "intent":Landroid/content/Intent;
    :goto_0
    const/4 v3, 0x0

    if-eqz v2, :cond_1

    const-string v4, "vmSubstitute"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    .line 90
    .local v4, "gameHost":Z
    :goto_1
    invoke-static {}, Lcom/d0j/engine/vm/VMCore;->peek()Lcom/d0j/engine/vm/VMCore;

    move-result-object v5

    .line 91
    .local v5, "core":Lcom/d0j/engine/vm/VMCore;
    if-nez v5, :cond_2

    move-object v6, v1

    goto :goto_2

    :cond_2
    invoke-virtual {v5}, Lcom/d0j/engine/vm/VMCore;->context()Landroid/content/Context;

    move-result-object v6

    .line 94
    .local v6, "report":Landroid/content/Context;
    :goto_2
    const-string v7, "vmPackage"

    if-eqz v4, :cond_3

    if-eqz p1, :cond_3

    .line 95
    invoke-virtual {v2, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 96
    .local v8, "pkg":Ljava/lang/String;
    invoke-static {p1, v8}, Lcom/d0j/engine/vm/VMGameHost;->apply(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_3

    .line 97
    const-string v0, "ACTIVITY_SWAP_FAILED"

    invoke-static {v6, v8, v0}, Lcom/d0j/engine/vm/HookInstrumentation;->hostingFailed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    :try_start_0
    invoke-virtual {p1}, Landroid/app/Activity;->finish()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    .line 99
    :goto_3
    return-void

    .line 102
    .end local v8    # "pkg":Ljava/lang/String;
    :cond_3
    const/4 v8, 0x0

    .line 104
    .local v8, "created":Z
    :try_start_1
    invoke-super {p0, p1, p2}, Landroid/app/Instrumentation;->callActivityOnCreate(Landroid/app/Activity;Landroid/os/Bundle;)V

    .line 105
    const/4 v8, 0x1

    .line 106
    if-eqz v4, :cond_4

    const-string v9, "GAME_ONCREATE_OK"

    invoke-static {v6, v9}, Lcom/d0j/engine/vm/VMHosting;->markStage(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 120
    :cond_4
    goto :goto_6

    .line 107
    :catchall_1
    move-exception v9

    .line 108
    .local v9, "e":Ljava/lang/Throwable;
    if-nez v6, :cond_6

    .line 109
    if-nez p1, :cond_5

    move-object v10, v1

    goto :goto_4

    :cond_5
    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v10

    goto :goto_4

    :cond_6
    move-object v10, v6

    .line 110
    .local v10, "context":Landroid/content/Context;
    :goto_4
    if-nez v2, :cond_7

    goto :goto_5

    :cond_7
    invoke-virtual {v2, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 111
    .local v1, "pkg":Ljava/lang/String;
    :goto_5
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Hosted activity onCreate failed: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v0, v11, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 112
    const-string v11, "callActivityOnCreate"

    invoke-static {v10, v11, v9}, Lcom/d0j/engine/vm/HookInstrumentation;->saveHostingError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 115
    invoke-static {p1}, Lcom/d0j/engine/vm/HookInstrumentation;->markCalled(Landroid/app/Activity;)V

    .line 116
    if-eqz v4, :cond_8

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "callActivityOnCreate: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v1, v11}, Lcom/d0j/engine/vm/HookInstrumentation;->hostingFailed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    :cond_8
    if-eqz p1, :cond_9

    .line 118
    :try_start_2
    invoke-virtual {p1}, Landroid/app/Activity;->finish()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_6

    :catchall_2
    move-exception v11

    .line 121
    .end local v1    # "pkg":Ljava/lang/String;
    .end local v9    # "e":Ljava/lang/Throwable;
    .end local v10    # "context":Landroid/content/Context;
    :cond_9
    :goto_6
    if-eqz v8, :cond_d

    if-nez p1, :cond_a

    goto :goto_a

    .line 123
    :cond_a
    if-nez v2, :cond_b

    :goto_7
    goto :goto_8

    :cond_b
    :try_start_3
    const-string v1, "processIndex"

    invoke-virtual {v2, v1, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    goto :goto_7

    :goto_8
    move v1, v3

    .line 124
    .local v1, "process":I
    invoke-static {p1, v1}, Lcom/d0j/engine/vm/VMLifecycleMonitor;->install(Landroid/content/Context;I)V

    .line 125
    invoke-static {p1}, Lcom/d0j/engine/vm/VMActivityInputInjector;->bind(Landroid/app/Activity;)V

    .line 126
    if-eqz v4, :cond_c

    invoke-virtual {v2, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_c

    .line 127
    invoke-virtual {v2, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/d0j/engine/D0JGameHud;->attach(Landroid/app/Activity;Ljava/lang/String;)V

    .line 128
    const-string v3, "GAME_HUD_ATTACHED"

    invoke-static {v6, v3}, Lcom/d0j/engine/vm/VMHosting;->markStage(Landroid/content/Context;Ljava/lang/String;)V

    .line 130
    invoke-static {}, Lcom/d0j/engine/vm/VMProxyActivity;->finishAll()V

    .line 131
    const-string v3, "PROXY_PANEL_CLEARED"

    invoke-static {v6, v3}, Lcom/d0j/engine/vm/VMHosting;->markStage(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 136
    .end local v1    # "process":I
    :cond_c
    goto :goto_9

    .line 133
    :catchall_3
    move-exception v1

    .line 134
    .local v1, "e":Ljava/lang/Throwable;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Hosted HUD attach failed: "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 135
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "GAME_HUD_ATTACH_FAIL:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/d0j/engine/vm/VMHosting;->markStage(Landroid/content/Context;Ljava/lang/String;)V

    .line 137
    .end local v1    # "e":Ljava/lang/Throwable;
    :goto_9
    return-void

    .line 121
    :cond_d
    :goto_a
    return-void
.end method

.method public callActivityOnDestroy(Landroid/app/Activity;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;

    .line 192
    :try_start_0
    invoke-static {p1}, Lcom/d0j/engine/D0JGameHud;->detach(Landroid/app/Activity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 194
    :goto_0
    :try_start_1
    invoke-super {p0, p1}, Landroid/app/Instrumentation;->callActivityOnDestroy(Landroid/app/Activity;)V

    .line 195
    const-string v0, "GAME_LIFECYCLE_OK:onDestroy"

    invoke-static {p1, v0}, Lcom/d0j/engine/vm/HookInstrumentation;->markGameStage(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 196
    goto :goto_1

    :catchall_1
    move-exception v0

    .local v0, "e":Ljava/lang/Throwable;
    const-string v1, "onDestroy"

    invoke-static {p1, v0, v1}, Lcom/d0j/engine/vm/HookInstrumentation;->hostedLifecycleFailed(Landroid/app/Activity;Ljava/lang/Throwable;Ljava/lang/String;)V

    .line 197
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_1
    return-void
.end method

.method public callActivityOnPause(Landroid/app/Activity;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;

    .line 172
    :try_start_0
    invoke-super {p0, p1}, Landroid/app/Instrumentation;->callActivityOnPause(Landroid/app/Activity;)V

    .line 173
    const-string v0, "GAME_LIFECYCLE_OK:onPause"

    invoke-static {p1, v0}, Lcom/d0j/engine/vm/HookInstrumentation;->markGameStage(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 174
    goto :goto_0

    :catchall_0
    move-exception v0

    .local v0, "e":Ljava/lang/Throwable;
    const-string v1, "onPause"

    invoke-static {p1, v0, v1}, Lcom/d0j/engine/vm/HookInstrumentation;->hostedLifecycleFailed(Landroid/app/Activity;Ljava/lang/Throwable;Ljava/lang/String;)V

    .line 175
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_0
    return-void
.end method

.method public callActivityOnPostCreate(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "icicle"    # Landroid/os/Bundle;

    .line 151
    :try_start_0
    invoke-super {p0, p1, p2}, Landroid/app/Instrumentation;->callActivityOnPostCreate(Landroid/app/Activity;Landroid/os/Bundle;)V

    .line 152
    const-string v0, "GAME_LIFECYCLE_OK:onPostCreate"

    invoke-static {p1, v0}, Lcom/d0j/engine/vm/HookInstrumentation;->markGameStage(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 153
    goto :goto_0

    :catchall_0
    move-exception v0

    .local v0, "e":Ljava/lang/Throwable;
    const-string v1, "onPostCreate"

    invoke-static {p1, v0, v1}, Lcom/d0j/engine/vm/HookInstrumentation;->hostedLifecycleFailed(Landroid/app/Activity;Ljava/lang/Throwable;Ljava/lang/String;)V

    .line 154
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_0
    return-void
.end method

.method public callActivityOnRestart(Landroid/app/Activity;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;

    .line 186
    :try_start_0
    invoke-super {p0, p1}, Landroid/app/Instrumentation;->callActivityOnRestart(Landroid/app/Activity;)V

    .line 187
    const-string v0, "GAME_LIFECYCLE_OK:onRestart"

    invoke-static {p1, v0}, Lcom/d0j/engine/vm/HookInstrumentation;->markGameStage(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 188
    goto :goto_0

    :catchall_0
    move-exception v0

    .local v0, "e":Ljava/lang/Throwable;
    const-string v1, "onRestart"

    invoke-static {p1, v0, v1}, Lcom/d0j/engine/vm/HookInstrumentation;->hostedLifecycleFailed(Landroid/app/Activity;Ljava/lang/Throwable;Ljava/lang/String;)V

    .line 189
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_0
    return-void
.end method

.method public callActivityOnResume(Landroid/app/Activity;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;

    .line 165
    :try_start_0
    invoke-super {p0, p1}, Landroid/app/Instrumentation;->callActivityOnResume(Landroid/app/Activity;)V

    .line 166
    const-string v0, "GAME_LIFECYCLE_OK:onResume"

    invoke-static {p1, v0}, Lcom/d0j/engine/vm/HookInstrumentation;->markGameStage(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 167
    goto :goto_0

    :catchall_0
    move-exception v0

    .local v0, "e":Ljava/lang/Throwable;
    const-string v1, "onResume"

    invoke-static {p1, v0, v1}, Lcom/d0j/engine/vm/HookInstrumentation;->hostedLifecycleFailed(Landroid/app/Activity;Ljava/lang/Throwable;Ljava/lang/String;)V

    .line 168
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_0
    return-void
.end method

.method public callActivityOnStart(Landroid/app/Activity;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;

    .line 158
    :try_start_0
    invoke-super {p0, p1}, Landroid/app/Instrumentation;->callActivityOnStart(Landroid/app/Activity;)V

    .line 159
    const-string v0, "GAME_LIFECYCLE_OK:onStart"

    invoke-static {p1, v0}, Lcom/d0j/engine/vm/HookInstrumentation;->markGameStage(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 160
    goto :goto_0

    :catchall_0
    move-exception v0

    .local v0, "e":Ljava/lang/Throwable;
    const-string v1, "onStart"

    invoke-static {p1, v0, v1}, Lcom/d0j/engine/vm/HookInstrumentation;->hostedLifecycleFailed(Landroid/app/Activity;Ljava/lang/Throwable;Ljava/lang/String;)V

    .line 161
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_0
    return-void
.end method

.method public callActivityOnStop(Landroid/app/Activity;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;

    .line 179
    :try_start_0
    invoke-super {p0, p1}, Landroid/app/Instrumentation;->callActivityOnStop(Landroid/app/Activity;)V

    .line 180
    const-string v0, "GAME_LIFECYCLE_OK:onStop"

    invoke-static {p1, v0}, Lcom/d0j/engine/vm/HookInstrumentation;->markGameStage(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 181
    goto :goto_0

    :catchall_0
    move-exception v0

    .local v0, "e":Ljava/lang/Throwable;
    const-string v1, "onStop"

    invoke-static {p1, v0, v1}, Lcom/d0j/engine/vm/HookInstrumentation;->hostedLifecycleFailed(Landroid/app/Activity;Ljava/lang/Throwable;Ljava/lang/String;)V

    .line 182
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_0
    return-void
.end method

.method public newActivity(Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Intent;)Landroid/app/Activity;
    .locals 11
    .param p1, "cl"    # Ljava/lang/ClassLoader;
    .param p2, "className"    # Ljava/lang/String;
    .param p3, "intent"    # Landroid/content/Intent;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InstantiationException;,
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 50
    const-string v0, "newActivity"

    const/4 v1, 0x0

    if-nez p3, :cond_0

    move-object v2, v1

    goto :goto_0

    :cond_0
    const-string v2, "vmPackage"

    invoke-virtual {p3, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 51
    .local v2, "pkg":Ljava/lang/String;
    :goto_0
    if-nez p3, :cond_1

    goto :goto_1

    :cond_1
    const-string v1, "vmActivity"

    invoke-virtual {p3, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 52
    .local v1, "target":Ljava/lang/String;
    :goto_1
    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz p3, :cond_2

    const-string v5, "vmSubstitute"

    invoke-virtual {p3, v5, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_2

    const/4 v5, 0x1

    goto :goto_2

    :cond_2
    const/4 v5, 0x0

    .line 53
    .local v5, "substitute":Z
    :goto_2
    if-eqz v5, :cond_6

    if-eqz v2, :cond_6

    if-eqz v1, :cond_6

    if-eqz p2, :cond_6

    .line 54
    invoke-static {}, Lcom/d0j/engine/vm/VMCore;->peek()Lcom/d0j/engine/vm/VMCore;

    move-result-object v6

    .line 55
    .local v6, "core":Lcom/d0j/engine/vm/VMCore;
    if-eqz v6, :cond_6

    .line 56
    invoke-static {p2}, Lcom/d0j/engine/vm/HookInstrumentation;->proxyIndex(Ljava/lang/String;)I

    move-result v7

    invoke-static {v7}, Lcom/d0j/engine/vm/VMHookInstaller;->proxyActivity(I)Ljava/lang/String;

    move-result-object v7

    .line 57
    .local v7, "proxy":Ljava/lang/String;
    invoke-virtual {p2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    goto :goto_3

    :cond_3
    const/4 v3, 0x0

    .line 58
    .local v3, "redirected":Z
    :cond_4
    :goto_3
    if-eqz v3, :cond_6

    .line 59
    invoke-virtual {v6}, Lcom/d0j/engine/vm/VMCore;->context()Landroid/content/Context;

    move-result-object v4

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "SUBSTITUTE_ATTEMPT:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v8}, Lcom/d0j/engine/vm/VMHosting;->markStage(Landroid/content/Context;Ljava/lang/String;)V

    .line 60
    invoke-virtual {v6, v2}, Lcom/d0j/engine/vm/VMCore;->getLoader(Ljava/lang/String;)Ljava/lang/ClassLoader;

    move-result-object v4

    .line 61
    .local v4, "loader":Ljava/lang/ClassLoader;
    if-eqz v4, :cond_5

    .line 66
    :try_start_0
    invoke-super {p0, v4, v1, p3}, Landroid/app/Instrumentation;->newActivity(Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Intent;)Landroid/app/Activity;

    move-result-object v8

    .line 67
    .local v8, "created":Landroid/app/Activity;
    nop

    .line 68
    invoke-virtual {v6}, Lcom/d0j/engine/vm/VMCore;->context()Landroid/content/Context;

    move-result-object v9

    .line 67
    invoke-static {v8, v2, v1, v9}, Lcom/d0j/engine/vm/VMGameHost;->applyThemeBeforeAttach(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 69
    return-object v8

    .line 74
    .end local v8    # "created":Landroid/app/Activity;
    :catchall_0
    move-exception v8

    .line 75
    .local v8, "e":Ljava/lang/Throwable;
    invoke-virtual {v6}, Lcom/d0j/engine/vm/VMCore;->context()Landroid/content/Context;

    move-result-object v9

    invoke-static {v9, v0, v8}, Lcom/d0j/engine/vm/HookInstrumentation;->saveHostingError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 76
    invoke-virtual {v6}, Lcom/d0j/engine/vm/VMCore;->context()Landroid/content/Context;

    move-result-object v0

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "newActivity: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v2, v9}, Lcom/d0j/engine/vm/HookInstrumentation;->hostingFailed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .end local v8    # "e":Ljava/lang/Throwable;
    goto :goto_4

    .line 70
    :catch_0
    move-exception v8

    .line 71
    .local v8, "e":Ljava/lang/ClassNotFoundException;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Game activity class missing: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "D0JVM"

    invoke-static {v10, v9, v8}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 72
    invoke-virtual {v6}, Lcom/d0j/engine/vm/VMCore;->context()Landroid/content/Context;

    move-result-object v9

    invoke-static {v9, v0, v8}, Lcom/d0j/engine/vm/HookInstrumentation;->saveHostingError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 73
    invoke-virtual {v6}, Lcom/d0j/engine/vm/VMCore;->context()Landroid/content/Context;

    move-result-object v0

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "CLASS_MISSING: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v2, v9}, Lcom/d0j/engine/vm/HookInstrumentation;->hostingFailed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    .end local v8    # "e":Ljava/lang/ClassNotFoundException;
    :goto_4
    goto :goto_5

    .line 79
    :cond_5
    invoke-virtual {v6}, Lcom/d0j/engine/vm/VMCore;->context()Landroid/content/Context;

    move-result-object v0

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "NO_GAME_LOADER: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v2, v8}, Lcom/d0j/engine/vm/HookInstrumentation;->hostingFailed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    .end local v3    # "redirected":Z
    .end local v4    # "loader":Ljava/lang/ClassLoader;
    .end local v6    # "core":Lcom/d0j/engine/vm/VMCore;
    .end local v7    # "proxy":Ljava/lang/String;
    :cond_6
    :goto_5
    invoke-super {p0, p1, p2, p3}, Landroid/app/Instrumentation;->newActivity(Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Intent;)Landroid/app/Activity;

    move-result-object v0

    return-object v0
.end method
