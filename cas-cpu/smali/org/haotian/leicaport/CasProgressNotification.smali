.class public final Lorg/haotian/leicaport/CasProgressNotification;
.super Ljava/lang/Object;
.source "CasProgressNotification.java"


# static fields
.field private static final CHANNEL:Ljava/lang/String; = "leica_processing"

.field private static final ID:I = 0xca51

.field private static final TAG:Ljava/lang/String; = "CasProgress"

.field private static volatile active:Z = false

.field private static volatile context:Landroid/content/Context; = null

.field private static volatile lastPercent:I = -0x1

.field private static pending:I


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static canNotify(Landroid/content/Context;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 99
    :cond_0
    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_1

    const-string v1, "android.permission.POST_NOTIFICATIONS"

    .line 100
    invoke-virtual {p0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_1

    return v0

    .line 102
    :cond_1
    const-string v1, "notification"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_2

    const/4 v0, 0x1

    :catchall_0
    :cond_2
    return v0
.end method

.method public static declared-synchronized finish()V
    .registers 7

    const-class v0, Lorg/haotian/leicaport/CasProgressNotification;

    monitor-enter v0

    .line 74
    :try_start_0
    sget v1, Lorg/haotian/leicaport/CasProgressNotification;->pending:I

    if-lez v1, :cond_0

    add-int/lit8 v1, v1, -0x1

    sput v1, Lorg/haotian/leicaport/CasProgressNotification;->pending:I

    .line 75
    :cond_0
    sget v1, Lorg/haotian/leicaport/CasProgressNotification;->pending:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-lez v1, :cond_1

    monitor-exit v0

    return-void

    .line 76
    :cond_1
    :try_start_1
    sget-object v1, Lorg/haotian/leicaport/CasProgressNotification;->context:Landroid/content/Context;

    const/4 v2, -0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-nez v1, :cond_2

    .line 78
    sput-boolean v4, Lorg/haotian/leicaport/CasProgressNotification;->active:Z

    .line 79
    sput-object v3, Lorg/haotian/leicaport/CasProgressNotification;->context:Landroid/content/Context;

    .line 80
    sput v2, Lorg/haotian/leicaport/CasProgressNotification;->lastPercent:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 81
    monitor-exit v0

    return-void

    .line 84
    :cond_2
    :try_start_2
    const-string v5, "notification"

    .line 85
    invoke-virtual {v1, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    if-eqz v1, :cond_3

    const v5, 0xca51

    .line 86
    invoke-virtual {v1, v5}, Landroid/app/NotificationManager;->cancel(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 90
    :cond_3
    :try_start_3
    sput-boolean v4, Lorg/haotian/leicaport/CasProgressNotification;->active:Z

    .line 91
    sput-object v3, Lorg/haotian/leicaport/CasProgressNotification;->context:Landroid/content/Context;

    .line 92
    :goto_0
    sput v2, Lorg/haotian/leicaport/CasProgressNotification;->lastPercent:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception v1

    .line 88
    :try_start_4
    const-string v5, "CasProgress"

    const-string v6, "Notification cleanup failed"

    invoke-static {v5, v6, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 90
    :try_start_5
    sput-boolean v4, Lorg/haotian/leicaport/CasProgressNotification;->active:Z

    .line 91
    sput-object v3, Lorg/haotian/leicaport/CasProgressNotification;->context:Landroid/content/Context;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_0

    .line 94
    :goto_1
    monitor-exit v0

    return-void

    :catchall_1
    move-exception v1

    .line 90
    :try_start_6
    sput-boolean v4, Lorg/haotian/leicaport/CasProgressNotification;->active:Z

    .line 91
    sput-object v3, Lorg/haotian/leicaport/CasProgressNotification;->context:Landroid/content/Context;

    .line 92
    sput v2, Lorg/haotian/leicaport/CasProgressNotification;->lastPercent:I

    .line 93
    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized start(Landroid/content/Context;)V
    .registers 4

    const-class v0, Lorg/haotian/leicaport/CasProgressNotification;

    monitor-enter v0

    .line 24
    :try_start_0
    sget v1, Lorg/haotian/leicaport/CasProgressNotification;->pending:I

    if-lez v1, :cond_0

    add-int/lit8 v1, v1, 0x1

    .line 25
    sput v1, Lorg/haotian/leicaport/CasProgressNotification;->pending:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 26
    monitor-exit v0

    return-void

    :cond_0
    add-int/lit8 v1, v1, 0x1

    .line 28
    :try_start_1
    sput v1, Lorg/haotian/leicaport/CasProgressNotification;->pending:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-nez p0, :cond_1

    const/4 p0, 0x0

    goto :goto_0

    .line 30
    :cond_1
    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    :goto_0
    sput-object p0, Lorg/haotian/leicaport/CasProgressNotification;->context:Landroid/content/Context;

    .line 31
    sget-object p0, Lorg/haotian/leicaport/CasProgressNotification;->context:Landroid/content/Context;

    invoke-static {p0}, Lorg/haotian/leicaport/CasProgressNotification;->canNotify(Landroid/content/Context;)Z

    move-result p0

    sput-boolean p0, Lorg/haotian/leicaport/CasProgressNotification;->active:Z

    const/4 p0, -0x1

    .line 32
    sput p0, Lorg/haotian/leicaport/CasProgressNotification;->lastPercent:I

    .line 33
    sget-boolean p0, Lorg/haotian/leicaport/CasProgressNotification;->active:Z

    if-eqz p0, :cond_2

    const-string p0, "Preparing photo"

    const/4 v1, 0x2

    invoke-static {v1, p0}, Lorg/haotian/leicaport/CasProgressNotification;->update(ILjava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    const/4 v1, 0x0

    .line 35
    :try_start_3
    sput-boolean v1, Lorg/haotian/leicaport/CasProgressNotification;->active:Z

    .line 36
    const-string v1, "CasProgress"

    const-string v2, "Notification unavailable"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 38
    :cond_2
    :goto_1
    monitor-exit v0

    return-void

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized update(ILjava/lang/String;)V
    .registers 11

    const-class v0, Lorg/haotian/leicaport/CasProgressNotification;

    monitor-enter v0

    .line 41
    :try_start_0
    sget-object v1, Lorg/haotian/leicaport/CasProgressNotification;->context:Landroid/content/Context;

    .line 42
    sget-boolean v2, Lorg/haotian/leicaport/CasProgressNotification;->active:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v2, :cond_4

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    const/16 v2, 0x64

    const/4 v3, 0x0

    .line 44
    :try_start_1
    invoke-static {v2, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v3, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 45
    sget v4, Lorg/haotian/leicaport/CasProgressNotification;->lastPercent:I

    if-ge p0, v4, :cond_1

    sget p0, Lorg/haotian/leicaport/CasProgressNotification;->lastPercent:I

    .line 46
    :cond_1
    sput p0, Lorg/haotian/leicaport/CasProgressNotification;->lastPercent:I

    .line 47
    const-string v4, "notification"

    .line 48
    invoke-virtual {v1, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/NotificationManager;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v4, :cond_2

    .line 49
    monitor-exit v0

    return-void

    .line 51
    :cond_2
    :try_start_2
    new-instance v5, Landroid/app/NotificationChannel;

    const-string v6, "leica_processing"

    const-string v7, "Leica processing"

    const/4 v8, 0x2

    invoke-direct {v5, v6, v7, v8}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 53
    const-string v6, "Photo processing progress"

    invoke-virtual {v5, v6}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 54
    invoke-virtual {v4, v5}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 57
    new-instance v5, Landroid/app/Notification$Builder;

    const-string v6, "leica_processing"

    invoke-direct {v5, v1, v6}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v1, 0x1080037

    .line 59
    invoke-virtual {v5, v1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v1

    const-string v5, "Leica photo"

    .line 60
    invoke-virtual {v1, v5}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    if-nez p1, :cond_3

    .line 61
    const-string p1, "Processing"

    :cond_3
    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 62
    invoke-virtual {p1, v2, p0, v3}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    move-result-object p0

    const/4 p1, 0x1

    .line 63
    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 64
    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 65
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    const p1, 0xca51

    .line 66
    invoke-virtual {v4, p1, p0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 68
    :try_start_3
    sput-boolean v3, Lorg/haotian/leicaport/CasProgressNotification;->active:Z

    .line 69
    const-string p1, "CasProgress"

    const-string v1, "Notification unavailable"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 71
    :goto_0
    monitor-exit v0

    return-void

    .line 42
    :cond_4
    :goto_1
    monitor-exit v0

    return-void

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method
