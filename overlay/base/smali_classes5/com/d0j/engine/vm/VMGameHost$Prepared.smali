.class public final Lcom/d0j/engine/vm/VMGameHost$Prepared;
.super Ljava/lang/Object;
.source "VMGameHost.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d0j/engine/vm/VMGameHost;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Prepared"
.end annotation


# instance fields
.field public final application:Landroid/app/Application;

.field public final context:Landroid/content/Context;

.field public final hostPackageName:Ljava/lang/String;

.field public final info:Landroid/content/pm/ApplicationInfo;

.field public final loader:Ljava/lang/ClassLoader;

.field public final packageName:Ljava/lang/String;

.field public final resources:Landroid/content/res/Resources;

.field public final stages:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Landroid/app/Application;Landroid/content/Context;Landroid/content/pm/ApplicationInfo;Ljava/lang/ClassLoader;Ljava/lang/String;)V
    .locals 0
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "hostPackageName"    # Ljava/lang/String;
    .param p3, "resources"    # Landroid/content/res/Resources;
    .param p4, "application"    # Landroid/app/Application;
    .param p5, "context"    # Landroid/content/Context;
    .param p6, "info"    # Landroid/content/pm/ApplicationInfo;
    .param p7, "loader"    # Ljava/lang/ClassLoader;
    .param p8, "stages"    # Ljava/lang/String;

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Lcom/d0j/engine/vm/VMGameHost$Prepared;->packageName:Ljava/lang/String;

    .line 48
    iput-object p2, p0, Lcom/d0j/engine/vm/VMGameHost$Prepared;->hostPackageName:Ljava/lang/String;

    .line 49
    iput-object p3, p0, Lcom/d0j/engine/vm/VMGameHost$Prepared;->resources:Landroid/content/res/Resources;

    .line 50
    iput-object p4, p0, Lcom/d0j/engine/vm/VMGameHost$Prepared;->application:Landroid/app/Application;

    .line 51
    iput-object p5, p0, Lcom/d0j/engine/vm/VMGameHost$Prepared;->context:Landroid/content/Context;

    .line 52
    iput-object p6, p0, Lcom/d0j/engine/vm/VMGameHost$Prepared;->info:Landroid/content/pm/ApplicationInfo;

    .line 53
    iput-object p7, p0, Lcom/d0j/engine/vm/VMGameHost$Prepared;->loader:Ljava/lang/ClassLoader;

    .line 54
    iput-object p8, p0, Lcom/d0j/engine/vm/VMGameHost$Prepared;->stages:Ljava/lang/String;

    .line 55
    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Landroid/app/Application;Landroid/content/Context;Landroid/content/pm/ApplicationInfo;Ljava/lang/ClassLoader;Ljava/lang/String;Lcom/d0j/engine/vm/VMGameHost$Prepared-IA;)V
    .locals 0

    invoke-direct/range {p0 .. p8}, Lcom/d0j/engine/vm/VMGameHost$Prepared;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Landroid/app/Application;Landroid/content/Context;Landroid/content/pm/ApplicationInfo;Ljava/lang/ClassLoader;Ljava/lang/String;)V

    return-void
.end method
