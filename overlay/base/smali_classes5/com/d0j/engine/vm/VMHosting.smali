.class public final Lcom/d0j/engine/vm/VMHosting;
.super Ljava/lang/Object;
.source "VMHosting.java"


# static fields
.field private static final DISABLED_FILE:Ljava/lang/String; = "vm_hosting_disabled.txt"

.field private static final ERROR_FILE:Ljava/lang/String; = "vm_hosting_error.txt"

.field private static final ERROR_MAX_BYTES:I = 0x6000

.field private static final MAX_BYTES:I = 0x2000

.field private static final STAGE_FILE:Ljava/lang/String; = "vm_hosting_stage.txt"

.field private static crashRecorderInstalled:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 22
    const/4 v0, 0x0

    sput-boolean v0, Lcom/d0j/engine/vm/VMHosting;->crashRecorderInstalled:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static error(Landroid/content/Context;)Ljava/lang/String;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    .line 91
    const-string v0, "vm_hosting_error.txt"

    const/16 v1, 0x6000

    invoke-static {p0, v0, v1}, Lcom/d0j/engine/vm/VMHosting;->read(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static file(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .locals 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "name"    # Ljava/lang/String;

    .line 129
    if-nez p0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 130
    .local v0, "app":Landroid/content/Context;
    :goto_0
    if-nez v0, :cond_1

    new-instance v1, Ljava/io/File;

    const-string v2, "/data/local/tmp"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    .line 131
    .local v1, "dir":Ljava/io/File;
    :goto_1
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v2
.end method

.method public static declared-synchronized installCrashRecorder(Landroid/content/Context;)V
    .locals 4
    .param p0, "context"    # Landroid/content/Context;

    const-class v0, Lcom/d0j/engine/vm/VMHosting;

    monitor-enter v0

    .line 32
    :try_start_0
    sget-boolean v1, Lcom/d0j/engine/vm/VMHosting;->crashRecorderInstalled:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 33
    :cond_0
    const/4 v1, 0x1

    :try_start_1
    sput-boolean v1, Lcom/d0j/engine/vm/VMHosting;->crashRecorderInstalled:Z

    .line 34
    if-nez p0, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 35
    .local v1, "app":Landroid/content/Context;
    :goto_0
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v2

    .line 36
    .local v2, "previous":Ljava/lang/Thread$UncaughtExceptionHandler;
    new-instance v3, Lcom/d0j/engine/vm/VMHosting$1;

    invoke-direct {v3, v1, v2}, Lcom/d0j/engine/vm/VMHosting$1;-><init>(Landroid/content/Context;Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v3}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 47
    monitor-exit v0

    return-void

    .line 31
    .end local v1    # "app":Landroid/content/Context;
    .end local v2    # "previous":Ljava/lang/Thread$UncaughtExceptionHandler;
    .end local p0    # "context":Landroid/content/Context;
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static isDisabled(Landroid/content/Context;)Z
    .locals 1
    .param p0, "context"    # Landroid/content/Context;

    .line 50
    const-string v0, "vm_hosting_disabled.txt"

    invoke-static {p0, v0}, Lcom/d0j/engine/vm/VMHosting;->file(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    return v0
.end method

.method public static markDisabled(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "reason"    # Ljava/lang/String;

    .line 54
    if-nez p1, :cond_0

    const-string v0, "UNKNOWN"

    goto :goto_0

    :cond_0
    move-object v0, p1

    :goto_0
    const/16 v1, 0x2000

    const-string v2, "vm_hosting_disabled.txt"

    invoke-static {p0, v2, v0, v1}, Lcom/d0j/engine/vm/VMHosting;->write(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    .line 55
    return-void
.end method

.method public static markError(Landroid/content/Context;Ljava/lang/String;)V
    .locals 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "error"    # Ljava/lang/String;

    .line 84
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "at="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez p1, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    move-object v1, p1

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 85
    .local v0, "entry":Ljava/lang/String;
    invoke-static {p0}, Lcom/d0j/engine/vm/VMHosting;->error(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 86
    .local v1, "previous":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    move-object v2, v0

    goto :goto_1

    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n----- NEXT FAILURE -----\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 87
    .local v2, "text":Ljava/lang/String;
    :goto_1
    const-string v3, "vm_hosting_error.txt"

    const/16 v4, 0x6000

    invoke-static {p0, v3, v2, v4}, Lcom/d0j/engine/vm/VMHosting;->write(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    .line 88
    return-void
.end method

.method public static markStage(Landroid/content/Context;Ljava/lang/String;)V
    .locals 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "stage"    # Ljava/lang/String;

    .line 69
    if-nez p1, :cond_0

    const-string v0, "UNKNOWN_STAGE"

    goto :goto_0

    :cond_0
    move-object v0, p1

    .line 70
    .local v0, "value":Ljava/lang/String;
    :goto_0
    invoke-static {p0}, Lcom/d0j/engine/vm/VMHosting;->stage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 71
    .local v1, "previous":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "HOSTING_RESET"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    .line 72
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "|"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_2
    :goto_1
    move-object v2, v0

    .line 74
    .local v2, "text":Ljava/lang/String;
    :goto_2
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x2000

    if-le v3, v4, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 75
    :cond_3
    const-string v3, "vm_hosting_stage.txt"

    invoke-static {p0, v3, v2, v4}, Lcom/d0j/engine/vm/VMHosting;->write(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    .line 76
    return-void
.end method

.method private static read(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;
    .locals 8
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "max"    # I

    .line 113
    const-string v0, ""

    :try_start_0
    invoke-static {p0, p1}, Lcom/d0j/engine/vm/VMHosting;->file(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 114
    .local v1, "target":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_0

    return-object v0

    .line 115
    :cond_0
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    int-to-long v4, p2

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v3, v2

    new-array v2, v3, [B

    .line 116
    .local v2, "bytes":[B
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 118
    .local v3, "in":Ljava/io/FileInputStream;
    :try_start_1
    invoke-virtual {v3, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v4

    .line 119
    .local v4, "count":I
    if-lez v4, :cond_1

    new-instance v5, Ljava/lang/String;

    const-string v6, "UTF-8"

    const/4 v7, 0x0

    invoke-direct {v5, v2, v7, v4, v6}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_1
    move-object v5, v0

    .line 121
    :goto_0
    :try_start_2
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    .line 119
    return-object v5

    .line 121
    .end local v4    # "count":I
    :catchall_0
    move-exception v4

    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    .line 122
    nop

    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "max":I
    throw v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 123
    .end local v1    # "target":Ljava/io/File;
    .end local v2    # "bytes":[B
    .end local v3    # "in":Ljava/io/FileInputStream;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "max":I
    :catchall_1
    move-exception v1

    .line 124
    .local v1, "ignored":Ljava/lang/Throwable;
    return-object v0
.end method

.method public static reason(Landroid/content/Context;)Ljava/lang/String;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    .line 58
    const-string v0, "vm_hosting_disabled.txt"

    const/16 v1, 0x2000

    invoke-static {p0, v0, v1}, Lcom/d0j/engine/vm/VMHosting;->read(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static reset(Landroid/content/Context;)V
    .locals 3
    .param p0, "context"    # Landroid/content/Context;

    .line 62
    :try_start_0
    const-string v0, "vm_hosting_disabled.txt"

    invoke-static {p0, v0}, Lcom/d0j/engine/vm/VMHosting;->file(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 63
    :goto_0
    const-string v0, "HOSTING_RESET"

    const/16 v1, 0x2000

    const-string v2, "vm_hosting_stage.txt"

    invoke-static {p0, v2, v0, v1}, Lcom/d0j/engine/vm/VMHosting;->write(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    .line 64
    const-string v0, ""

    const/16 v1, 0x6000

    const-string v2, "vm_hosting_error.txt"

    invoke-static {p0, v2, v0, v1}, Lcom/d0j/engine/vm/VMHosting;->write(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    .line 65
    return-void
.end method

.method public static stage(Landroid/content/Context;)Ljava/lang/String;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    .line 79
    const-string v0, "vm_hosting_stage.txt"

    const/16 v1, 0x2000

    invoke-static {p0, v0, v1}, Lcom/d0j/engine/vm/VMHosting;->read(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static write(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "text"    # Ljava/lang/String;
    .param p3, "max"    # I

    .line 95
    invoke-static {p0, p1}, Lcom/d0j/engine/vm/VMHosting;->file(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 97
    .local v0, "target":Ljava/io/File;
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 98
    .local v1, "parent":Ljava/io/File;
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 99
    :cond_0
    new-instance v2, Ljava/io/FileOutputStream;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 101
    .local v2, "out":Ljava/io/FileOutputStream;
    :try_start_1
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, p3, :cond_1

    invoke-virtual {p2, v3, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_1
    move-object v3, p2

    .line 102
    .local v3, "value":Ljava/lang/String;
    :goto_0
    const-string v4, "UTF-8"

    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/io/FileOutputStream;->write([B)V

    .line 103
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->flush()V

    .line 104
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/FileDescriptor;->sync()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 106
    .end local v3    # "value":Ljava/lang/String;
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 107
    goto :goto_1

    .line 106
    :catchall_0
    move-exception v3

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 107
    nop

    .end local v0    # "target":Ljava/io/File;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "text":Ljava/lang/String;
    .end local p3    # "max":I
    throw v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 108
    .end local v1    # "parent":Ljava/io/File;
    .end local v2    # "out":Ljava/io/FileOutputStream;
    .restart local v0    # "target":Ljava/io/File;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "text":Ljava/lang/String;
    .restart local p3    # "max":I
    :catchall_1
    move-exception v1

    :goto_1
    nop

    .line 109
    return-void
.end method
