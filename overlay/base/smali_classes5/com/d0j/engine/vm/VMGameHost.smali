.class public final Lcom/d0j/engine/vm/VMGameHost;
.super Ljava/lang/Object;
.source "VMGameHost.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d0j/engine/vm/VMGameHost$Prepared;,
        Lcom/d0j/engine/vm/VMGameHost$GameContext;
    }
.end annotation


# static fields
.field private static final PREPARED:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/d0j/engine/vm/VMGameHost$Prepared;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/d0j/engine/vm/VMGameHost;->PREPARED:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Landroid/app/Activity;Ljava/lang/String;)Z
    .locals 8
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "packageName"    # Ljava/lang/String;

    .line 119
    invoke-static {p1}, Lcom/d0j/engine/vm/VMGameHost;->get(Ljava/lang/String;)Lcom/d0j/engine/vm/VMGameHost$Prepared;

    move-result-object v0

    .line 120
    .local v0, "prepared":Lcom/d0j/engine/vm/VMGameHost$Prepared;
    invoke-static {p0}, Lcom/d0j/engine/vm/VMGameHost;->reportContext(Landroid/app/Activity;)Landroid/content/Context;

    move-result-object v1

    .line 121
    .local v1, "report":Landroid/content/Context;
    const/4 v2, 0x0

    if-eqz p0, :cond_3

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 126
    :cond_0
    :try_start_0
    const-string v3, "ACTIVITY_SWAP_START"

    invoke-static {v1, v3}, Lcom/d0j/engine/vm/VMHosting;->markStage(Landroid/content/Context;Ljava/lang/String;)V

    .line 132
    invoke-virtual {p0}, Landroid/app/Activity;->getBaseContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/d0j/engine/vm/VMGameHost;->wrap(Lcom/d0j/engine/vm/VMGameHost$Prepared;Landroid/content/Context;)Landroid/content/Context;

    move-result-object v3

    .line 133
    .local v3, "gameBase":Landroid/content/Context;
    const-string v4, "mBase"

    invoke-static {p0, v4, v3}, Lcom/d0j/engine/vm/VMGameHost;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 134
    const-string v4, "mResources"

    iget-object v5, v0, Lcom/d0j/engine/vm/VMGameHost$Prepared;->resources:Landroid/content/res/Resources;

    invoke-static {p0, v4, v5}, Lcom/d0j/engine/vm/VMGameHost;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 135
    const-string v4, "mApplication"

    iget-object v5, v0, Lcom/d0j/engine/vm/VMGameHost$Prepared;->application:Landroid/app/Application;

    invoke-static {p0, v4, v5}, Lcom/d0j/engine/vm/VMGameHost;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 136
    invoke-static {v0, p0}, Lcom/d0j/engine/vm/VMGameHost;->resolveThemeId(Lcom/d0j/engine/vm/VMGameHost$Prepared;Landroid/app/Activity;)I

    move-result v4

    .line 140
    .local v4, "themeId":I
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "THEME_ACTIVITY_KEPT_GAME_BUILT:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Lcom/d0j/engine/vm/VMHosting;->markStage(Landroid/content/Context;Ljava/lang/String;)V

    .line 144
    if-nez v4, :cond_1

    move-object v5, v3

    goto :goto_0

    .line 145
    :cond_1
    new-instance v5, Landroid/view/ContextThemeWrapper;

    invoke-direct {v5, v3, v4}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    :goto_0
    nop

    .line 150
    .local v5, "themedBase":Landroid/content/Context;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "THEME_GAMECONTEXT_BASE_KEPT:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Lcom/d0j/engine/vm/VMHosting;->markStage(Landroid/content/Context;Ljava/lang/String;)V

    .line 154
    instance-of v6, v3, Lcom/d0j/engine/vm/VMGameHost$GameContext;

    if-eqz v6, :cond_2

    .line 155
    move-object v6, v3

    check-cast v6, Lcom/d0j/engine/vm/VMGameHost$GameContext;

    invoke-virtual {v6, v5}, Lcom/d0j/engine/vm/VMGameHost$GameContext;->setThemedContext(Landroid/content/Context;)V

    .line 156
    const-string v6, "THEME_INFLATER_CONTEXT_BOUND"

    invoke-static {v1, v6}, Lcom/d0j/engine/vm/VMHosting;->markStage(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 158
    :cond_2
    :try_start_1
    invoke-static {p0, v5}, Lcom/d0j/engine/vm/VMGameHost;->installInflater(Landroid/app/Activity;Landroid/content/Context;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v6

    .line 159
    :goto_1
    :try_start_2
    invoke-static {p0, v0}, Lcom/d0j/engine/vm/VMGameHost;->installPackageInfo(Landroid/app/Activity;Lcom/d0j/engine/vm/VMGameHost$Prepared;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v6

    .line 160
    :goto_2
    :try_start_3
    invoke-static {p0, v0, v1}, Lcom/d0j/engine/vm/VMGameHost;->installTheme(Landroid/app/Activity;Lcom/d0j/engine/vm/VMGameHost$Prepared;Landroid/content/Context;)V

    .line 161
    const-string v6, "ACTIVITY_CONTEXT_SWAPPED"

    invoke-static {v1, v6}, Lcom/d0j/engine/vm/VMHosting;->markStage(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 162
    const/4 v2, 0x1

    return v2

    .line 163
    .end local v3    # "gameBase":Landroid/content/Context;
    .end local v4    # "themeId":I
    .end local v5    # "themedBase":Landroid/content/Context;
    :catchall_2
    move-exception v3

    .line 164
    .local v3, "e":Ljava/lang/Throwable;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ACTIVITY_SWAP_FAIL:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v3}, Lcom/d0j/engine/vm/VMGameHost;->describe(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/d0j/engine/vm/VMHosting;->markStage(Landroid/content/Context;Ljava/lang/String;)V

    .line 165
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ACTIVITY_SWAP_FAIL\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v3}, Lcom/d0j/engine/vm/VMGameHost;->stack(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/d0j/engine/vm/VMHosting;->markError(Landroid/content/Context;Ljava/lang/String;)V

    .line 166
    return v2

    .line 122
    .end local v3    # "e":Ljava/lang/Throwable;
    :cond_3
    :goto_3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ACTIVITY_SWAP_NO_PREPARED:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/d0j/engine/vm/VMHosting;->markStage(Landroid/content/Context;Ljava/lang/String;)V

    .line 123
    return v2
.end method

.method public static applyThemeBeforeAttach(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)V
    .locals 10
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "target"    # Ljava/lang/String;
    .param p3, "report"    # Landroid/content/Context;

    .line 196
    const-string v0, "THEME_PREATTACH_FAIL:"

    const-string v1, "mBase"

    const/4 v2, 0x0

    .line 198
    .local v2, "theme":I
    :try_start_0
    invoke-static {p1}, Lcom/d0j/engine/vm/VMGameHost;->get(Ljava/lang/String;)Lcom/d0j/engine/vm/VMGameHost$Prepared;

    move-result-object v3

    .line 199
    .local v3, "prepared":Lcom/d0j/engine/vm/VMGameHost$Prepared;
    if-eqz v3, :cond_0

    invoke-static {v3, p2}, Lcom/d0j/engine/vm/VMGameHost;->resolveThemeId(Lcom/d0j/engine/vm/VMGameHost$Prepared;Ljava/lang/String;)I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v2, v4

    .line 202
    .end local v3    # "prepared":Lcom/d0j/engine/vm/VMGameHost$Prepared;
    :cond_0
    goto :goto_0

    .line 200
    :catchall_0
    move-exception v3

    .line 201
    .local v3, "e":Ljava/lang/Throwable;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "THEME_LOOKUP_FAIL:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v3}, Lcom/d0j/engine/vm/VMGameHost;->describe(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p3, v4}, Lcom/d0j/engine/vm/VMHosting;->markStage(Landroid/content/Context;Ljava/lang/String;)V

    .line 203
    .end local v3    # "e":Ljava/lang/Throwable;
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "THEME_ID:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p3, v3}, Lcom/d0j/engine/vm/VMHosting;->markStage(Landroid/content/Context;Ljava/lang/String;)V

    .line 204
    if-eqz p0, :cond_5

    if-nez v2, :cond_1

    goto/16 :goto_5

    .line 208
    :cond_1
    const/4 v3, 0x0

    .line 210
    .local v3, "originalBase":Ljava/lang/Object;
    :try_start_1
    invoke-static {p0, v1}, Lcom/d0j/engine/vm/VMGameHost;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object v3, v4

    goto :goto_1

    .line 211
    :catchall_1
    move-exception v4

    :goto_1
    nop

    .line 212
    const/4 v4, 0x0

    .line 213
    .local v4, "baseSet":Z
    const/4 v5, 0x0

    .line 215
    .local v5, "built":Z
    :try_start_2
    invoke-static {p1}, Lcom/d0j/engine/vm/VMGameHost;->get(Ljava/lang/String;)Lcom/d0j/engine/vm/VMGameHost$Prepared;

    move-result-object v6

    .line 216
    .local v6, "prepared":Lcom/d0j/engine/vm/VMGameHost$Prepared;
    if-eqz v6, :cond_2

    .line 217
    invoke-static {v6, p3}, Lcom/d0j/engine/vm/VMGameHost;->wrap(Lcom/d0j/engine/vm/VMGameHost$Prepared;Landroid/content/Context;)Landroid/content/Context;

    move-result-object v7

    invoke-static {p0, v1, v7}, Lcom/d0j/engine/vm/VMGameHost;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 218
    const/4 v4, 0x1

    .line 219
    const-string v7, "THEME_TEMP_BASE_SET"

    invoke-static {p3, v7}, Lcom/d0j/engine/vm/VMHosting;->markStage(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    .line 222
    :cond_2
    :try_start_3
    invoke-virtual {p0, v2}, Landroid/app/Activity;->setTheme(I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 223
    const/4 v5, 0x1

    .line 234
    goto :goto_2

    .line 224
    :catchall_2
    move-exception v7

    .line 225
    .local v7, "e":Ljava/lang/Throwable;
    :try_start_4
    invoke-static {v7}, Lcom/d0j/engine/vm/VMGameHost;->describe(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v8

    .line 226
    .local v8, "detail":Ljava/lang/String;
    if-eqz v8, :cond_3

    const-string v9, "Window"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_3

    .line 229
    const/4 v5, 0x1

    .line 230
    const-string v9, "THEME_PREATTACH_WINDOW_NOTE"

    invoke-static {p3, v9}, Lcom/d0j/engine/vm/VMHosting;->markStage(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_2

    .line 232
    :cond_3
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {p3, v9}, Lcom/d0j/engine/vm/VMHosting;->markStage(Landroid/content/Context;Ljava/lang/String;)V

    .line 235
    .end local v7    # "e":Ljava/lang/Throwable;
    .end local v8    # "detail":Ljava/lang/String;
    :goto_2
    if-eqz v5, :cond_4

    if-eqz v4, :cond_4

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "THEME_PREATTACH_SET:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {p3, v7}, Lcom/d0j/engine/vm/VMHosting;->markStage(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 239
    .end local v6    # "prepared":Lcom/d0j/engine/vm/VMGameHost$Prepared;
    :cond_4
    :try_start_5
    invoke-static {p0, v1, v3}, Lcom/d0j/engine/vm/VMGameHost;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    .line 240
    goto :goto_3

    .line 236
    :catchall_4
    move-exception v6

    .line 237
    .local v6, "e":Ljava/lang/Throwable;
    :try_start_6
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v6}, Lcom/d0j/engine/vm/VMGameHost;->describe(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p3, v0}, Lcom/d0j/engine/vm/VMHosting;->markStage(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    .line 239
    .end local v6    # "e":Ljava/lang/Throwable;
    :try_start_7
    invoke-static {p0, v1, v3}, Lcom/d0j/engine/vm/VMGameHost;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 241
    :goto_3
    return-void

    .line 239
    :catchall_5
    move-exception v0

    :try_start_8
    invoke-static {p0, v1, v3}, Lcom/d0j/engine/vm/VMGameHost;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    goto :goto_4

    :catchall_6
    move-exception v1

    .line 240
    :goto_4
    throw v0

    .line 205
    .end local v3    # "originalBase":Ljava/lang/Object;
    .end local v4    # "baseSet":Z
    .end local v5    # "built":Z
    :cond_5
    :goto_5
    const-string v0, "THEME_MISSING"

    invoke-static {p3, v0}, Lcom/d0j/engine/vm/VMHosting;->markStage(Landroid/content/Context;Ljava/lang/String;)V

    .line 206
    return-void
.end method

.method private static buildApplication(Landroid/content/pm/ApplicationInfo;Ljava/lang/ClassLoader;Lcom/d0j/engine/vm/VMGameHost$GameContext;Ljava/lang/StringBuilder;)Landroid/app/Application;
    .locals 10
    .param p0, "info"    # Landroid/content/pm/ApplicationInfo;
    .param p1, "loader"    # Ljava/lang/ClassLoader;
    .param p2, "context"    # Lcom/d0j/engine/vm/VMGameHost$GameContext;
    .param p3, "stages"    # Ljava/lang/StringBuilder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 351
    iget-object v0, p0, Landroid/content/pm/ApplicationInfo;->className:Ljava/lang/String;

    .line 352
    .local v0, "className":Ljava/lang/String;
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 356
    :cond_0
    const/4 v1, 0x1

    invoke-static {v0, v1, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 357
    .local v2, "type":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    .line 358
    .local v4, "constructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    invoke-virtual {v4, v1}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 359
    new-array v5, v3, [Ljava/lang/Object;

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/Application;

    .line 361
    .local v5, "application":Landroid/app/Application;
    :try_start_0
    const-class v6, Landroid/app/Application;

    const-string v7, "attach"

    new-array v8, v1, [Ljava/lang/Class;

    const-class v9, Landroid/content/Context;

    aput-object v9, v8, v3

    invoke-virtual {v6, v7, v8}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    .line 362
    .local v6, "attach":Ljava/lang/reflect/Method;
    invoke-virtual {v6, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 363
    new-array v7, v1, [Ljava/lang/Object;

    aput-object p2, v7, v3

    invoke-virtual {v6, v5, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 364
    const-string v7, "|APPLICATION_ATTACHED"

    invoke-virtual {p3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 369
    nop

    .end local v6    # "attach":Ljava/lang/reflect/Method;
    goto :goto_0

    .line 365
    :catchall_0
    move-exception v6

    .line 368
    .local v6, "e":Ljava/lang/Throwable;
    const-string v7, "|APPLICATION_ATTACH_BLOCKED:"

    invoke-virtual {p3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-static {v6}, Lcom/d0j/engine/vm/VMGameHost;->describe(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 373
    .end local v6    # "e":Ljava/lang/Throwable;
    :goto_0
    :try_start_1
    const-class v6, Landroid/app/Application;

    const-string v7, "onCreate"

    new-array v8, v3, [Ljava/lang/Class;

    invoke-virtual {v6, v7, v8}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    .line 374
    .local v6, "onCreate":Ljava/lang/reflect/Method;
    invoke-virtual {v6, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 375
    new-array v1, v3, [Ljava/lang/Object;

    invoke-virtual {v6, v5, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 376
    const-string v1, "|APPLICATION_ONCREATE_OK"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 379
    nop

    .end local v6    # "onCreate":Ljava/lang/reflect/Method;
    goto :goto_1

    .line 377
    :catchall_1
    move-exception v1

    .line 378
    .local v1, "e":Ljava/lang/Throwable;
    const-string v3, "|APPLICATION_ONCREATE_FAIL:"

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v1}, Lcom/d0j/engine/vm/VMGameHost;->describe(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 380
    .end local v1    # "e":Ljava/lang/Throwable;
    :goto_1
    return-object v5

    .line 353
    .end local v2    # "type":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v4    # "constructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .end local v5    # "application":Landroid/app/Application;
    :cond_1
    :goto_2
    const-string v1, "|APPLICATION_DEFAULT"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 354
    new-instance v1, Landroid/app/Application;

    invoke-direct {v1}, Landroid/app/Application;-><init>()V

    return-object v1
.end method

.method private static buildResources(Landroid/content/Context;[Ljava/lang/String;Ljava/lang/StringBuilder;)Landroid/content/res/Resources;
    .locals 9
    .param p0, "host"    # Landroid/content/Context;
    .param p1, "apkPaths"    # [Ljava/lang/String;
    .param p2, "stages"    # Ljava/lang/StringBuilder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 332
    const-class v0, Landroid/content/res/AssetManager;

    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/res/AssetManager;

    .line 333
    .local v0, "assets":Landroid/content/res/AssetManager;
    const-class v1, Landroid/content/res/AssetManager;

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v4, "addAssetPath"

    invoke-virtual {v1, v4, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 334
    .local v1, "add":Ljava/lang/reflect/Method;
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 335
    const/4 v3, 0x0

    .line 336
    .local v3, "added":I
    if-eqz p1, :cond_2

    .line 337
    array-length v4, p1

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v4, :cond_2

    aget-object v7, p1, v6

    .line 338
    .local v7, "path":Ljava/lang/String;
    if-eqz v7, :cond_1

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_0

    goto :goto_1

    .line 339
    :cond_0
    new-array v8, v2, [Ljava/lang/Object;

    aput-object v7, v8, v5

    invoke-virtual {v1, v0, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 340
    add-int/lit8 v3, v3, 0x1

    .line 337
    .end local v7    # "path":Ljava/lang/String;
    :cond_1
    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 343
    :cond_2
    if-eqz v3, :cond_3

    .line 344
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 345
    .local v2, "base":Landroid/content/res/Resources;
    const-string v4, "|RESOURCES_OK:"

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 346
    new-instance v4, Landroid/content/res/Resources;

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v6

    invoke-direct {v4, v0, v5, v6}, Landroid/content/res/Resources;-><init>(Landroid/content/res/AssetManager;Landroid/util/DisplayMetrics;Landroid/content/res/Configuration;)V

    return-object v4

    .line 343
    .end local v2    # "base":Landroid/content/res/Resources;
    :cond_3
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v4, "NO_APK_ASSET_PATH"

    invoke-direct {v2, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private static describe(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 4
    .param p0, "e"    # Ljava/lang/Throwable;

    .line 384
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 385
    .local v0, "message":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, ""

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static get(Ljava/lang/String;)Lcom/d0j/engine/vm/VMGameHost$Prepared;
    .locals 1
    .param p0, "packageName"    # Ljava/lang/String;

    .line 60
    if-nez p0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/d0j/engine/vm/VMGameHost;->PREPARED:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/d0j/engine/vm/VMGameHost$Prepared;

    :goto_0
    return-object v0
.end method

.method private static getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .param p0, "target"    # Ljava/lang/Object;
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 295
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 296
    .local v0, "type":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :goto_0
    if-eqz v0, :cond_0

    .line 298
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 299
    .local v1, "field":Ljava/lang/reflect/Field;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 300
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    .line 301
    .end local v1    # "field":Ljava/lang/reflect/Field;
    :catch_0
    move-exception v1

    .line 302
    .local v1, "e":Ljava/lang/NoSuchFieldException;
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    .line 303
    .end local v1    # "e":Ljava/lang/NoSuchFieldException;
    goto :goto_0

    .line 305
    :cond_0
    new-instance v1, Ljava/lang/NoSuchFieldException;

    invoke-direct {v1, p1}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static installInflater(Landroid/app/Activity;Landroid/content/Context;)V
    .locals 3
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "gameBase"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 272
    const-string v0, "layout_inflater"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 273
    .local v0, "cached":Ljava/lang/Object;
    instance-of v1, v0, Landroid/view/LayoutInflater;

    if-eqz v1, :cond_0

    .line 274
    move-object v1, v0

    check-cast v1, Landroid/view/LayoutInflater;

    invoke-virtual {v1, p1}, Landroid/view/LayoutInflater;->cloneInContext(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    goto :goto_0

    .line 275
    :cond_0
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    :goto_0
    nop

    .line 276
    .local v1, "gameInflater":Landroid/view/LayoutInflater;
    const-string v2, "mInflater"

    invoke-static {p0, v2, v1}, Lcom/d0j/engine/vm/VMGameHost;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 277
    return-void
.end method

.method private static installPackageInfo(Landroid/app/Activity;Lcom/d0j/engine/vm/VMGameHost$Prepared;)V
    .locals 11
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "prepared"    # Lcom/d0j/engine/vm/VMGameHost$Prepared;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 280
    const-string v0, "android.app.ActivityThread"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 281
    .local v0, "threadClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "currentActivityThread"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 282
    .local v2, "current":Ljava/lang/reflect/Method;
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 283
    new-array v4, v1, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 284
    .local v4, "thread":Ljava/lang/Object;
    const-string v6, "android.content.res.CompatibilityInfo"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    .line 285
    .local v6, "compatClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v7, "DEFAULT_COMPATIBILITY_INFO"

    invoke-virtual {v6, v7}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    .line 286
    .local v7, "defaultCompat":Ljava/lang/reflect/Field;
    invoke-virtual {v7, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 287
    const/4 v8, 0x2

    new-array v9, v8, [Ljava/lang/Class;

    const-class v10, Landroid/content/pm/ApplicationInfo;

    aput-object v10, v9, v1

    aput-object v6, v9, v3

    const-string v10, "getPackageInfoNoCheck"

    invoke-virtual {v0, v10, v9}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    .line 289
    .local v9, "getInfo":Ljava/lang/reflect/Method;
    invoke-virtual {v9, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 290
    new-array v8, v8, [Ljava/lang/Object;

    iget-object v10, p1, Lcom/d0j/engine/vm/VMGameHost$Prepared;->context:Landroid/content/Context;

    invoke-virtual {v10}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v10

    aput-object v10, v8, v1

    invoke-virtual {v7, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    aput-object v1, v8, v3

    invoke-virtual {v9, v4, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 291
    .local v1, "loaded":Ljava/lang/Object;
    const-string v3, "mPackageInfo"

    invoke-static {p0, v3, v1}, Lcom/d0j/engine/vm/VMGameHost;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 292
    return-void
.end method

.method private static installTheme(Landroid/app/Activity;Lcom/d0j/engine/vm/VMGameHost$Prepared;Landroid/content/Context;)V
    .locals 1
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "prepared"    # Lcom/d0j/engine/vm/VMGameHost$Prepared;
    .param p2, "report"    # Landroid/content/Context;

    .line 268
    const-string v0, "THEME_PREATTACH_ONLY"

    invoke-static {p2, v0}, Lcom/d0j/engine/vm/VMHosting;->markStage(Landroid/content/Context;Ljava/lang/String;)V

    .line 269
    return-void
.end method

.method public static prepare(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/ClassLoader;)Lcom/d0j/engine/vm/VMGameHost$Prepared;
    .locals 21
    .param p0, "host"    # Landroid/content/Context;
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "apkPaths"    # [Ljava/lang/String;
    .param p3, "loader"    # Ljava/lang/ClassLoader;

    .line 64
    move-object/from16 v1, p0

    move-object/from16 v12, p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "HOST_PREPARE_START"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object v13, v0

    .line 66
    .local v13, "stages":Ljava/lang/StringBuilder;
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v12, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    move-object v14, v0

    .line 67
    .local v14, "info":Landroid/content/pm/ApplicationInfo;
    const-string v0, "|PACKAGE_INFO_OK"

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 73
    const/4 v2, 0x0

    .line 74
    .local v2, "resources":Landroid/content/res/Resources;
    const/4 v3, 0x0

    .line 76
    .local v3, "gameContext":Landroid/content/Context;
    const/4 v0, 0x2

    :try_start_1
    invoke-virtual {v1, v12, v0}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v0

    move-object v3, v0

    .line 77
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    move-object v2, v0

    .line 78
    const-string v0, "|RESOURCES_SOURCE:GAME_CONTEXT"

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 81
    move-object v15, v3

    goto :goto_0

    .line 79
    :catchall_0
    move-exception v0

    .line 80
    .local v0, "e":Ljava/lang/Throwable;
    :try_start_2
    const-string v4, "|GAME_CONTEXT_FAIL:"

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v0}, Lcom/d0j/engine/vm/VMGameHost;->describe(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object v15, v3

    .line 82
    .end local v0    # "e":Ljava/lang/Throwable;
    .end local v3    # "gameContext":Landroid/content/Context;
    .local v15, "gameContext":Landroid/content/Context;
    :goto_0
    if-nez v2, :cond_0

    .line 83
    move-object/from16 v11, p2

    invoke-static {v1, v11, v13}, Lcom/d0j/engine/vm/VMGameHost;->buildResources(Landroid/content/Context;[Ljava/lang/String;Ljava/lang/StringBuilder;)Landroid/content/res/Resources;

    move-result-object v0

    move-object v2, v0

    .line 84
    const-string v0, "|RESOURCES_SOURCE:ASSET_PATH"

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object v10, v2

    goto :goto_1

    .line 82
    :cond_0
    move-object/from16 v11, p2

    move-object v10, v2

    .line 89
    .end local v2    # "resources":Landroid/content/res/Resources;
    .local v10, "resources":Landroid/content/res/Resources;
    :goto_1
    :try_start_3
    const-string v0, "|ID_7F0B0015:"

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const v2, 0x7f0b0015

    invoke-virtual {v10, v2}, Landroid/content/res/Resources;->getResourceTypeName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 92
    goto :goto_2

    .line 90
    :catchall_1
    move-exception v0

    .line 91
    .restart local v0    # "e":Ljava/lang/Throwable;
    :try_start_4
    const-string v2, "|ID_7F0B0015:MISSING:"

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Lcom/d0j/engine/vm/VMGameHost;->describe(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_2
    new-instance v0, Lcom/d0j/engine/vm/VMGameHost$GameContext;

    .line 95
    if-nez v15, :cond_1

    move-object v3, v1

    goto :goto_3

    :cond_1
    move-object v3, v15

    .line 96
    :goto_3
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    move-object v2, v0

    move-object/from16 v5, p1

    move-object v6, v14

    move-object/from16 v7, p3

    move-object v8, v10

    invoke-direct/range {v2 .. v8}, Lcom/d0j/engine/vm/VMGameHost$GameContext;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/content/pm/ApplicationInfo;Ljava/lang/ClassLoader;Landroid/content/res/Resources;)V

    .line 97
    .local v0, "context":Lcom/d0j/engine/vm/VMGameHost$GameContext;
    move-object/from16 v9, p3

    invoke-static {v14, v9, v0, v13}, Lcom/d0j/engine/vm/VMGameHost;->buildApplication(Landroid/content/pm/ApplicationInfo;Ljava/lang/ClassLoader;Lcom/d0j/engine/vm/VMGameHost$GameContext;Ljava/lang/StringBuilder;)Landroid/app/Application;

    move-result-object v2

    move-object v8, v2

    .line 98
    .local v8, "application":Landroid/app/Application;
    invoke-static {v0, v8}, Lcom/d0j/engine/vm/VMGameHost$GameContext;->-$$Nest$fputapplication(Lcom/d0j/engine/vm/VMGameHost$GameContext;Landroid/app/Application;)V

    .line 99
    new-instance v16, Lcom/d0j/engine/vm/VMGameHost$Prepared;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "|HOST_PREPARE_OK"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v17

    const/16 v18, 0x0

    move-object/from16 v2, v16

    move-object/from16 v3, p1

    move-object v5, v10

    move-object v6, v8

    move-object v7, v0

    move-object/from16 v19, v8

    .end local v8    # "application":Landroid/app/Application;
    .local v19, "application":Landroid/app/Application;
    move-object v8, v14

    move-object/from16 v9, p3

    move-object/from16 v20, v10

    .end local v10    # "resources":Landroid/content/res/Resources;
    .local v20, "resources":Landroid/content/res/Resources;
    move-object/from16 v10, v17

    move-object/from16 v11, v18

    invoke-direct/range {v2 .. v11}, Lcom/d0j/engine/vm/VMGameHost$Prepared;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Landroid/app/Application;Landroid/content/Context;Landroid/content/pm/ApplicationInfo;Ljava/lang/ClassLoader;Ljava/lang/String;Lcom/d0j/engine/vm/VMGameHost$Prepared-IA;)V

    move-object/from16 v2, v16

    .line 101
    .local v2, "prepared":Lcom/d0j/engine/vm/VMGameHost$Prepared;
    sget-object v3, Lcom/d0j/engine/vm/VMGameHost;->PREPARED:Ljava/util/Map;

    invoke-interface {v3, v12, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    iget-object v3, v2, Lcom/d0j/engine/vm/VMGameHost$Prepared;->stages:Ljava/lang/String;

    invoke-static {v1, v3}, Lcom/d0j/engine/vm/VMHosting;->markStage(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 103
    return-object v2

    .line 104
    .end local v0    # "context":Lcom/d0j/engine/vm/VMGameHost$GameContext;
    .end local v2    # "prepared":Lcom/d0j/engine/vm/VMGameHost$Prepared;
    .end local v14    # "info":Landroid/content/pm/ApplicationInfo;
    .end local v15    # "gameContext":Landroid/content/Context;
    .end local v19    # "application":Landroid/app/Application;
    .end local v20    # "resources":Landroid/content/res/Resources;
    :catchall_2
    move-exception v0

    .line 105
    .local v0, "e":Ljava/lang/Throwable;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "|HOST_PREPARE_FAIL:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Lcom/d0j/engine/vm/VMGameHost;->describe(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 106
    .local v2, "stage":Ljava/lang/String;
    invoke-static {v1, v2}, Lcom/d0j/engine/vm/VMHosting;->markStage(Landroid/content/Context;Ljava/lang/String;)V

    .line 107
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "HOST_PREPARE_FAIL\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v0}, Lcom/d0j/engine/vm/VMGameHost;->stack(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/d0j/engine/vm/VMHosting;->markError(Landroid/content/Context;Ljava/lang/String;)V

    .line 108
    const/4 v3, 0x0

    return-object v3
.end method

.method private static reportContext(Landroid/app/Activity;)Landroid/content/Context;
    .locals 2
    .param p0, "activity"    # Landroid/app/Activity;

    .line 181
    invoke-static {}, Lcom/d0j/engine/vm/VMCore;->peek()Lcom/d0j/engine/vm/VMCore;

    move-result-object v0

    .line 182
    .local v0, "core":Lcom/d0j/engine/vm/VMCore;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/d0j/engine/vm/VMCore;->context()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/d0j/engine/vm/VMCore;->context()Landroid/content/Context;

    move-result-object v1

    return-object v1

    .line 183
    :cond_0
    if-nez p0, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    :goto_0
    return-object v1
.end method

.method private static resolveThemeId(Lcom/d0j/engine/vm/VMGameHost$Prepared;Landroid/app/Activity;)I
    .locals 3
    .param p0, "prepared"    # Lcom/d0j/engine/vm/VMGameHost$Prepared;
    .param p1, "activity"    # Landroid/app/Activity;

    .line 244
    const/4 v0, 0x0

    if-nez p1, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    .line 245
    .local v1, "intent":Landroid/content/Intent;
    :goto_0
    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    const-string v0, "vmActivity"

    invoke-virtual {v1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 246
    .local v0, "target":Ljava/lang/String;
    :goto_1
    invoke-static {p0, v0}, Lcom/d0j/engine/vm/VMGameHost;->resolveThemeId(Lcom/d0j/engine/vm/VMGameHost$Prepared;Ljava/lang/String;)I

    move-result v2

    return v2
.end method

.method private static resolveThemeId(Lcom/d0j/engine/vm/VMGameHost$Prepared;Ljava/lang/String;)I
    .locals 5
    .param p0, "prepared"    # Lcom/d0j/engine/vm/VMGameHost$Prepared;
    .param p1, "target"    # Ljava/lang/String;

    .line 250
    const/4 v0, 0x0

    .line 252
    .local v0, "theme":I
    const/4 v1, 0x0

    if-eqz p1, :cond_0

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 253
    iget-object v2, p0, Lcom/d0j/engine/vm/VMGameHost$Prepared;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    new-instance v3, Landroid/content/ComponentName;

    iget-object v4, p0, Lcom/d0j/engine/vm/VMGameHost$Prepared;->packageName:Ljava/lang/String;

    invoke-direct {v3, v4, p1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v3, v1}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v2

    .line 255
    .local v2, "info":Landroid/content/pm/ActivityInfo;
    if-eqz v2, :cond_0

    iget v3, v2, Landroid/content/pm/ActivityInfo;->theme:I

    move v0, v3

    goto :goto_0

    .line 262
    .end local v2    # "info":Landroid/content/pm/ActivityInfo;
    :catchall_0
    move-exception v1

    goto :goto_1

    .line 257
    :cond_0
    :goto_0
    if-nez v0, :cond_1

    .line 258
    iget-object v2, p0, Lcom/d0j/engine/vm/VMGameHost$Prepared;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    iget-object v3, p0, Lcom/d0j/engine/vm/VMGameHost$Prepared;->packageName:Ljava/lang/String;

    .line 259
    invoke-virtual {v2, v3, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    .line 260
    .local v1, "app":Landroid/content/pm/ApplicationInfo;
    if-eqz v1, :cond_1

    iget v2, v1, Landroid/content/pm/ApplicationInfo;->theme:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v0, v2

    .line 262
    .end local v1    # "app":Landroid/content/pm/ApplicationInfo;
    :cond_1
    :goto_1
    nop

    .line 263
    return v0
.end method

.method private static setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 3
    .param p0, "target"    # Ljava/lang/Object;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 309
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 310
    .local v0, "type":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :goto_0
    if-eqz v0, :cond_0

    .line 312
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 313
    .local v1, "field":Ljava/lang/reflect/Field;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 314
    invoke-virtual {v1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    .line 315
    return-void

    .line 316
    .end local v1    # "field":Ljava/lang/reflect/Field;
    :catch_0
    move-exception v1

    .line 317
    .local v1, "e":Ljava/lang/NoSuchFieldException;
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    .line 318
    .end local v1    # "e":Ljava/lang/NoSuchFieldException;
    goto :goto_0

    .line 320
    :cond_0
    new-instance v1, Ljava/lang/NoSuchFieldException;

    invoke-direct {v1, p1}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static stack(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 3
    .param p0, "error"    # Ljava/lang/Throwable;

    .line 324
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 325
    .local v0, "writer":Ljava/io/StringWriter;
    new-instance v1, Ljava/io/PrintWriter;

    invoke-direct {v1, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 326
    .local v1, "out":Ljava/io/PrintWriter;
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 327
    invoke-virtual {v1}, Ljava/io/PrintWriter;->flush()V

    .line 328
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private static wrap(Lcom/d0j/engine/vm/VMGameHost$Prepared;Landroid/content/Context;)Landroid/content/Context;
    .locals 8
    .param p0, "prepared"    # Lcom/d0j/engine/vm/VMGameHost$Prepared;
    .param p1, "base"    # Landroid/content/Context;

    .line 171
    new-instance v7, Lcom/d0j/engine/vm/VMGameHost$GameContext;

    .line 172
    if-nez p1, :cond_0

    iget-object v0, p0, Lcom/d0j/engine/vm/VMGameHost$Prepared;->context:Landroid/content/Context;

    move-object v1, v0

    goto :goto_0

    :cond_0
    move-object v1, p1

    :goto_0
    iget-object v2, p0, Lcom/d0j/engine/vm/VMGameHost$Prepared;->hostPackageName:Ljava/lang/String;

    iget-object v3, p0, Lcom/d0j/engine/vm/VMGameHost$Prepared;->packageName:Ljava/lang/String;

    iget-object v4, p0, Lcom/d0j/engine/vm/VMGameHost$Prepared;->info:Landroid/content/pm/ApplicationInfo;

    iget-object v5, p0, Lcom/d0j/engine/vm/VMGameHost$Prepared;->loader:Ljava/lang/ClassLoader;

    iget-object v6, p0, Lcom/d0j/engine/vm/VMGameHost$Prepared;->resources:Landroid/content/res/Resources;

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/d0j/engine/vm/VMGameHost$GameContext;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/content/pm/ApplicationInfo;Ljava/lang/ClassLoader;Landroid/content/res/Resources;)V

    .line 175
    .local v0, "context":Lcom/d0j/engine/vm/VMGameHost$GameContext;
    iget-object v1, p0, Lcom/d0j/engine/vm/VMGameHost$Prepared;->application:Landroid/app/Application;

    invoke-static {v0, v1}, Lcom/d0j/engine/vm/VMGameHost$GameContext;->-$$Nest$fputapplication(Lcom/d0j/engine/vm/VMGameHost$GameContext;Landroid/app/Application;)V

    .line 176
    return-object v0
.end method
