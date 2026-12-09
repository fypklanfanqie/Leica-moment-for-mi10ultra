.class public final Lorg/haotian/palette/MotionPhoto;
.super Ljava/lang/Object;
.source "MotionPhoto.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/haotian/palette/MotionPhoto$Job;,
        Lorg/haotian/palette/MotionPhoto$Clip;,
        Lorg/haotian/palette/MotionPhoto$Callback;
    }
.end annotation


# static fields
.field static final AFTER_US:J = 0xf4240L

.field static final BEFORE_US:J = 0x16e360L

.field static final FILES:Ljava/util/concurrent/ExecutorService;

.field static final TAG:Ljava/lang/String; = "HaotianMotion"

.field static volatile app:Landroid/content/Context;

.field static volatile enabled:Z

.field private static volatile casLensHold:Z

.field private static volatile encoder:Lorg/haotian/palette/MotionEncoder;

.field private static final paired:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Lorg/haotian/palette/MotionPhoto$Job;",
            ">;"
        }
    .end annotation
.end field

.field private static recent:Lorg/haotian/palette/MotionPhoto$Job;

.field private static recentTime:J

.field static volatile resumed:Z

.field private static volatile retryAfter:J

.field private static final sensorRotations:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final shots:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CaptureRequest;",
            "Lorg/haotian/palette/MotionPhoto$Job;",
            ">;"
        }
    .end annotation
.end field

.field private static final timestamps:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Long;",
            "Lorg/haotian/palette/MotionPhoto$Job;",
            ">;"
        }
    .end annotation
.end field

.field private static final waitingForPreview:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/haotian/palette/MotionPhoto$Job;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 18
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lorg/haotian/palette/MotionPhoto;->shots:Ljava/util/Map;

    .line 19
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lorg/haotian/palette/MotionPhoto;->paired:Ljava/util/Map;

    .line 20
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lorg/haotian/palette/MotionPhoto;->timestamps:Ljava/util/LinkedHashMap;

    .line 21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lorg/haotian/palette/MotionPhoto;->waitingForPreview:Ljava/util/ArrayList;

    .line 22
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/haotian/palette/MotionPhoto;->sensorRotations:Ljava/util/Map;

    .line 23
    new-instance v0, Lorg/haotian/palette/MotionPhoto$7;

    invoke-direct {v0}, Lorg/haotian/palette/MotionPhoto$7;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lorg/haotian/palette/MotionPhoto;->FILES:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(JLorg/haotian/palette/MotionPhoto$Job;)V
    .registers 3

    .line 14
    invoke-static {p0, p1, p2}, Lorg/haotian/palette/MotionPhoto;->timestamp(JLorg/haotian/palette/MotionPhoto$Job;)V

    return-void
.end method

.method public static active()Z
    .registers 1

    sget-boolean v0, Lorg/haotian/palette/MotionPhoto;->casLensHold:Z

    if-nez v0, :cond_0

    .line 29
    sget-boolean v0, Lorg/haotian/palette/MotionPhoto;->enabled:Z

    if-eqz v0, :cond_0

    sget-boolean v0, Lorg/haotian/palette/MotionPhoto;->resumed:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lorg/haotian/palette/ProMode;->isActive()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static burstCallback(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;)Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;",
            "Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;",
            ")",
            "Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;"
        }
    .end annotation

    if-eqz p0, :cond_1

    .line 57
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lorg/haotian/palette/MotionPhoto;->shots:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/haotian/palette/MotionPhoto$Job;

    if-eqz v0, :cond_0

    new-instance p0, Lorg/haotian/palette/MotionPhoto$Callback;

    invoke-direct {p0, p1, v0}, Lorg/haotian/palette/MotionPhoto$Callback;-><init>(Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Lorg/haotian/palette/MotionPhoto$Job;)V

    return-object p0

    :cond_1
    return-object p1
.end method

.method public static callback(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;)Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;
    .registers 3

    .line 56
    sget-object v0, Lorg/haotian/palette/MotionPhoto;->shots:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/haotian/palette/MotionPhoto$Job;

    if-nez p0, :cond_0

    return-object p1

    :cond_0
    new-instance v0, Lorg/haotian/palette/MotionPhoto$Callback;

    invoke-direct {v0, p1, p0}, Lorg/haotian/palette/MotionPhoto$Callback;-><init>(Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Lorg/haotian/palette/MotionPhoto$Job;)V

    return-object v0
.end method

.method public static capture(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;)V
    .registers 10

    if-eqz p1, :cond_9

    .line 45
    invoke-static {}, Lorg/haotian/palette/MotionPhoto;->active()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_5

    :cond_0
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_CAPTURE_INTENT:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CaptureRequest;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_9

    .line 46
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x5

    if-eq v0, v1, :cond_1

    goto/16 :goto_5

    .line 48
    :cond_1
    sget-object v0, Lorg/haotian/palette/MotionPhoto;->shots:Ljava/util/Map;

    monitor-enter v0

    :try_start_0
    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    monitor-exit v0

    return-void

    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 50
    sget-object v3, Lorg/haotian/palette/MotionPhoto;->recent:Lorg/haotian/palette/MotionPhoto$Job;

    if-eqz v3, :cond_3

    sget-wide v4, Lorg/haotian/palette/MotionPhoto;->recentTime:J

    sub-long v4, v1, v4

    const-wide/16 v6, 0xb4

    cmp-long v4, v4, v6

    if-gez v4, :cond_3

    goto/16 :goto_4

    :cond_3
    sget-object v3, Landroid/hardware/camera2/CaptureRequest;->JPEG_ORIENTATION:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1, v3}, Landroid/hardware/camera2/CaptureRequest;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/16 v4, 0x5a

    :try_start_1
    invoke-virtual {p0}, Landroid/hardware/camera2/CameraCaptureSession;->getDevice()Landroid/hardware/camera2/CameraDevice;

    move-result-object p0

    invoke-virtual {p0}, Landroid/hardware/camera2/CameraDevice;->getId()Ljava/lang/String;

    move-result-object p0

    sget-object v5, Lorg/haotian/palette/MotionPhoto;->sensorRotations:Ljava/util/Map;

    invoke-interface {v5, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    if-nez v6, :cond_4

    sget-object v6, Lorg/haotian/palette/MotionPhoto;->app:Landroid/content/Context;

    const-string v7, "camera"

    invoke-virtual {v6, v7}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v6, p0}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v6

    sget-object v7, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_ORIENTATION:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v6, v7}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    if-eqz v6, :cond_4

    invoke-interface {v5, p0, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    if-eqz v6, :cond_5

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v4
    :try_end_1
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    goto :goto_0

    :catch_0
    move-exception p0

    :try_start_2
    const-string v5, "HaotianMotion"

    const-string v6, "Preview orientation metadata"

    invoke-static {v5, v6, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_5
    :goto_0
    new-instance p0, Lorg/haotian/palette/MotionPhoto$Job;

    if-nez v3, :cond_6

    const/4 v3, 0x0

    goto :goto_1

    :cond_6
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    sub-int/2addr v3, v4

    add-int/lit16 v3, v3, 0x168

    rem-int/lit16 v3, v3, 0x168

    :goto_1
    invoke-direct {p0, v3}, Lorg/haotian/palette/MotionPhoto$Job;-><init>(I)V

    const-class v3, Lorg/haotian/palette/MotionPhoto;

    monitor-enter v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    sget-object v4, Lorg/haotian/palette/MotionPhoto;->encoder:Lorg/haotian/palette/MotionEncoder;

    if-eqz v4, :cond_7

    invoke-virtual {v4, p0}, Lorg/haotian/palette/MotionEncoder;->capture(Lorg/haotian/palette/MotionPhoto$Job;)V

    goto :goto_3

    :cond_7
    sget-object v4, Lorg/haotian/palette/MotionPhoto;->waitingForPreview:Ljava/util/ArrayList;

    monitor-enter v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x4

    if-lt v5, v6, :cond_8

    new-instance v5, Ljava/io/IOException;

    const-string v6, "Live queue full"

    invoke-direct {v5, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    const/4 v6, 0x0

    invoke-virtual {p0, v6, v5}, Lorg/haotian/palette/MotionPhoto$Job;->finish(Lorg/haotian/palette/MotionPhoto$Clip;Ljava/lang/Throwable;)V

    goto :goto_2

    :cond_8
    invoke-virtual {v4, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_2
    monitor-exit v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :goto_3
    :try_start_5
    monitor-exit v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    sput-object p0, Lorg/haotian/palette/MotionPhoto;->recent:Lorg/haotian/palette/MotionPhoto$Job;

    sput-wide v1, Lorg/haotian/palette/MotionPhoto;->recentTime:J

    move-object v3, p0

    .line 51
    :goto_4
    sget-object p0, Lorg/haotian/palette/MotionPhoto;->shots:Ljava/util/Map;

    invoke-interface {p0, p1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_5

    :catchall_0
    move-exception p0

    .line 50
    :try_start_7
    monitor-exit v4
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    :try_start_8
    throw p0

    :catchall_1
    move-exception p0

    monitor-exit v3
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    :try_start_9
    throw p0

    :catchall_2
    move-exception p0

    .line 52
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    throw p0

    :cond_9
    :goto_5
    return-void
.end method

.method public static captureBurst(Landroid/hardware/camera2/CameraCaptureSession;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/camera2/CameraCaptureSession;",
            "Ljava/util/List<",
            "*>;)V"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 54
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Landroid/hardware/camera2/CaptureRequest;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/hardware/camera2/CaptureRequest;

    invoke-static {p0, v0}, Lorg/haotian/palette/MotionPhoto;->capture(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static draw(III)V
    .registers 8

    .line 37
    invoke-static {}, Lorg/haotian/palette/Startup;->preview()V

    .line 38
    invoke-static {}, Lorg/haotian/palette/MotionPhoto;->active()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object p0, Lorg/haotian/palette/MotionPhoto;->encoder:Lorg/haotian/palette/MotionEncoder;

    if-eqz p0, :cond_1

    invoke-static {}, Lorg/haotian/palette/MotionPhoto;->stop()V

    return-void

    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, Lorg/haotian/palette/MotionPhoto;->retryAfter:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_2

    :cond_1
    return-void

    .line 39
    :cond_2
    :try_start_0
    sget-object v0, Lorg/haotian/palette/MotionPhoto;->encoder:Lorg/haotian/palette/MotionEncoder;

    if-eqz v0, :cond_3

    invoke-virtual {v0, p1, p2}, Lorg/haotian/palette/MotionEncoder;->matches(II)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-static {}, Lorg/haotian/palette/MotionPhoto;->stop()V

    const/4 v0, 0x0

    :cond_3
    if-nez v0, :cond_7

    .line 40
    const-class v0, Lorg/haotian/palette/MotionPhoto;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    sget-object v1, Lorg/haotian/palette/MotionPhoto;->encoder:Lorg/haotian/palette/MotionEncoder;

    if-nez v1, :cond_6

    invoke-static {}, Lorg/haotian/palette/MotionPhoto;->active()Z

    move-result v1

    if-nez v1, :cond_4

    monitor-exit v0

    return-void

    :cond_4
    new-instance v1, Lorg/haotian/palette/MotionEncoder;

    sget-object v2, Lorg/haotian/palette/MotionPhoto;->app:Landroid/content/Context;

    invoke-direct {v1, v2, p1, p2}, Lorg/haotian/palette/MotionEncoder;-><init>(Landroid/content/Context;II)V

    sput-object v1, Lorg/haotian/palette/MotionPhoto;->encoder:Lorg/haotian/palette/MotionEncoder;

    sget-object v2, Lorg/haotian/palette/MotionPhoto;->waitingForPreview:Ljava/util/ArrayList;

    monitor-enter v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/haotian/palette/MotionPhoto$Job;

    invoke-virtual {v1, v4}, Lorg/haotian/palette/MotionEncoder;->capture(Lorg/haotian/palette/MotionPhoto$Job;)V

    goto :goto_0

    :cond_5
    sget-object v3, Lorg/haotian/palette/MotionPhoto;->waitingForPreview:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    monitor-exit v2

    goto :goto_1

    :catchall_0
    move-exception p0

    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw p0

    :cond_6
    :goto_1
    monitor-exit v0

    move-object v0, v1

    goto :goto_2

    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    throw p0

    .line 41
    :cond_7
    :goto_2
    invoke-virtual {v0, p0, p1, p2}, Lorg/haotian/palette/MotionEncoder;->frame(III)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_4 .. :try_end_4} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 42
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    const-wide/16 v0, 0x2710

    add-long/2addr p1, v0

    sput-wide p1, Lorg/haotian/palette/MotionPhoto;->retryAfter:J

    invoke-static {}, Lorg/haotian/palette/MotionPhoto;->stop()V

    const-string p1, "HaotianMotion"

    const-string p2, "Live preview encoder"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string p0, "\u5b9e\u51b5\u7167\u7247\u7f16\u7801\u5931\u8d25\uff0c\u8bf7\u91cd\u65b0\u6253\u5f00\u5b9e\u51b5\u5f00\u5173"

    invoke-static {p0}, Lorg/haotian/palette/PaletteEngine;->notice(Ljava/lang/String;)V

    return-void
.end method

.method private static finish([BLorg/haotian/palette/MotionPhoto$Job;)[B
    .registers 8

    .line 88
    const-string v0, "HaotianMotion"

    .line 0
    const-string v1, "SAVED still="

    .line 88
    :try_start_0
    iget-object v2, p1, Lorg/haotian/palette/MotionPhoto$Job;->ready:Ljava/util/concurrent/CountDownLatch;

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0xdac

    invoke-virtual {v2, v4, v5, v3}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p1, Lorg/haotian/palette/MotionPhoto$Job;->error:Ljava/lang/Throwable;

    if-nez v2, :cond_1

    iget-object v2, p1, Lorg/haotian/palette/MotionPhoto$Job;->clip:Lorg/haotian/palette/MotionPhoto$Clip;

    if-eqz v2, :cond_0

    invoke-static {p0}, Lorg/haotian/palette/MotionExif;->mark([B)[B

    move-result-object v2

    iget-object v3, p1, Lorg/haotian/palette/MotionPhoto$Job;->clip:Lorg/haotian/palette/MotionPhoto$Clip;

    iget-object v3, v3, Lorg/haotian/palette/MotionPhoto$Clip;->data:[B

    iget-object v4, p1, Lorg/haotian/palette/MotionPhoto$Job;->clip:Lorg/haotian/palette/MotionPhoto$Clip;

    iget-wide v4, v4, Lorg/haotian/palette/MotionPhoto$Clip;->timestamp:J

    invoke-static {v2, v3, v4, v5}, Lorg/haotian/palette/MotionJpeg;->pack([B[BJ)[B

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v1, p0

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " video="

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lorg/haotian/palette/MotionPhoto$Job;->clip:Lorg/haotian/palette/MotionPhoto$Clip;

    iget-object v1, v1, Lorg/haotian/palette/MotionPhoto$Clip;->data:[B

    array-length v1, v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " coverUs="

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Lorg/haotian/palette/MotionPhoto$Job;->clip:Lorg/haotian/palette/MotionPhoto$Clip;

    iget-wide v4, p1, Lorg/haotian/palette/MotionPhoto$Clip;->timestamp:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v1, "Missing live clip"

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Live-photo clip failed"

    iget-object p1, p1, Lorg/haotian/palette/MotionPhoto$Job;->error:Ljava/lang/Throwable;

    invoke-direct {v1, v2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string v1, "Live-photo tail timed out"

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    .line 89
    instance-of v1, p1, Ljava/lang/InterruptedException;

    if-eqz v1, :cond_3

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    :cond_3
    const-string v1, "Saving still after live-photo failure"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string p1, "\u52a8\u6001\u7247\u6bb5\u672a\u80fd\u4fdd\u5b58\uff0c\u5df2\u4fdd\u7559\u5b8c\u6574\u7167\u7247"

    invoke-static {p1}, Lorg/haotian/palette/PaletteEngine;->notice(Ljava/lang/String;)V

    return-object p0
.end method

.method public static galleryPath(Ljava/lang/String;)V
    .registers 4

    .line 94
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v1, "^\\.pending-[0-9]+-"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-direct {v1, v0, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 p0, 0x0

    invoke-static {v1, p0}, Lorg/haotian/palette/MotionPhoto;->publishFinal(Ljava/io/File;I)V

    return-void
.end method

.method public static init(Landroid/content/Context;)V
    .registers 3

    .line 28
    sget-object v0, Lorg/haotian/palette/MotionPhoto;->app:Landroid/content/Context;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lorg/haotian/palette/MotionPhoto;->app:Landroid/content/Context;

    sget-object p0, Lorg/haotian/palette/MotionPhoto;->app:Landroid/content/Context;

    const-string v0, "haotian_motion_v1"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "enabled"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lorg/haotian/palette/MotionPhoto;->enabled:Z

    return-void
.end method

.method static synthetic lambda$publishFinal$0(Ljava/io/File;I)V
    .registers 11

    .line 98
    const-string v1, "HaotianMotion"

    const/4 v2, 0x0

    :try_start_0
    sget-object v0, Lorg/haotian/palette/MotionPhoto;->app:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    sget-object v4, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const-string v0, "_data"

    const-string v5, "is_pending"

    filled-new-array {v0, v5}, [Ljava/lang/String;

    move-result-object v5

    const-string v6, "_display_name=? AND owner_package_name=?"

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    sget-object v7, Lorg/haotian/palette/MotionPhoto;->app:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v7

    filled-new-array {v0, v7}, [Ljava/lang/String;

    move-result-object v7

    const-string v8, "_id DESC"

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v3, :cond_1

    :try_start_1
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v4, v0

    if-eqz v3, :cond_0

    :try_start_2
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_3
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    throw v4

    :cond_1
    :goto_1
    if-eqz v3, :cond_2

    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    const-string v3, "Final live media lookup"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2
    :goto_2
    if-nez v2, :cond_4

    const/16 v0, 0xc

    if-ge p1, v0, :cond_3

    .line 99
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lorg/haotian/palette/MotionPhoto$1;

    invoke-direct {v1, p0, p1}, Lorg/haotian/palette/MotionPhoto$1;-><init>(Ljava/io/File;I)V

    const-wide/16 p0, 0x1f4

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_3

    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Final live image was not published: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_3
    return-void

    .line 100
    :cond_4
    sget-object p1, Lorg/haotian/palette/MotionPhoto;->app:Landroid/content/Context;

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "image/jpeg"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lorg/haotian/palette/MotionPhoto$2;

    invoke-direct {v2, p0}, Lorg/haotian/palette/MotionPhoto$2;-><init>(Ljava/io/File;)V

    invoke-static {p1, v0, v1, v2}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V

    return-void
.end method

.method static synthetic lambda$publishFinal$1(Ljava/io/File;I)V
    .registers 2

    add-int/lit8 p1, p1, 0x1

    .line 99
    invoke-static {p0, p1}, Lorg/haotian/palette/MotionPhoto;->publishFinal(Ljava/io/File;I)V

    return-void
.end method

.method static synthetic lambda$publishFinal$2(Ljava/io/File;Ljava/lang/String;Landroid/net/Uri;)V
    .registers 4

    .line 100
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "INDEXED "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " uri="

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "HaotianMotion"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static synthetic lambda$static$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3

    .line 23
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "MotionPhotoSave"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    return-object v0
.end method

.method static synthetic lambda$take$0(Lorg/haotian/palette/MotionPhoto$Job;Lorg/haotian/palette/MotionPhoto$Job;)Z
    .registers 2

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$take$1(Lorg/haotian/palette/MotionPhoto$Job;Lorg/haotian/palette/MotionPhoto$Job;)Z
    .registers 2

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$take$2(Lorg/haotian/palette/MotionPhoto$Job;Lorg/haotian/palette/MotionPhoto$Job;)Z
    .registers 2

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$write$0(Ljava/lang/String;)V
    .registers 1

    .line 84
    invoke-static {p0}, Lorg/haotian/palette/MotionPhoto;->galleryPath(Ljava/lang/String;)V

    return-void
.end method

.method public static pair(Ljava/lang/Object;Landroid/hardware/camera2/CaptureResult;)V
    .registers 4

    if-eqz p0, :cond_1

    .line 68
    instance-of v0, p1, Landroid/hardware/camera2/TotalCaptureResult;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/haotian/palette/MotionPhoto;->shots:Ljava/util/Map;

    move-object v1, p1

    check-cast v1, Landroid/hardware/camera2/TotalCaptureResult;

    invoke-virtual {v1}, Landroid/hardware/camera2/TotalCaptureResult;->getRequest()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/haotian/palette/MotionPhoto$Job;

    if-eqz v0, :cond_1

    sget-object v1, Lorg/haotian/palette/MotionPhoto;->paired:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "PAIRED timestamp="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Landroid/hardware/camera2/CaptureResult;->SENSOR_TIMESTAMP:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "HaotianMotion"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method

.method static pause()V
    .registers 1

    const/4 v0, 0x0

    .line 33
    sput-boolean v0, Lorg/haotian/palette/MotionPhoto;->resumed:Z

    invoke-static {}, Lorg/haotian/palette/MotionPhoto;->stop()V

    return-void
.end method

.method private static publishFinal(Ljava/io/File;I)V
    .registers 4

    .line 95
    sget-object v0, Lorg/haotian/palette/MotionPhoto;->FILES:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lorg/haotian/palette/MotionPhoto$3;

    invoke-direct {v1, p0, p1}, Lorg/haotian/palette/MotionPhoto$3;-><init>(Ljava/io/File;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method static resume(Landroid/app/Activity;)V
    .registers 2

    .line 32
    invoke-static {p0}, Lorg/haotian/palette/MotionPhoto;->init(Landroid/content/Context;)V

    const/4 v0, 0x0

    sput-boolean v0, Lorg/haotian/palette/MotionPhoto;->casLensHold:Z

    const/4 v0, 0x1

    sput-boolean v0, Lorg/haotian/palette/MotionPhoto;->resumed:Z

    invoke-static {p0}, Lorg/haotian/palette/MotionControls;->refresh(Landroid/app/Activity;)V

    return-void
.end method

.method static selected()Z
    .registers 1

    .line 30
    sget-boolean v0, Lorg/haotian/palette/MotionPhoto;->enabled:Z

    return v0
.end method

.method static declared-synchronized stop()V
    .registers 7

    const-class v0, Lorg/haotian/palette/MotionPhoto;

    monitor-enter v0

    .line 35
    :try_start_0
    sget-object v1, Lorg/haotian/palette/MotionPhoto;->encoder:Lorg/haotian/palette/MotionEncoder;

    const/4 v2, 0x0

    sput-object v2, Lorg/haotian/palette/MotionPhoto;->encoder:Lorg/haotian/palette/MotionEncoder;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lorg/haotian/palette/MotionEncoder;->close()V

    :cond_0
    sget-object v1, Lorg/haotian/palette/MotionPhoto;->waitingForPreview:Ljava/util/ArrayList;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/haotian/palette/MotionPhoto$Job;

    new-instance v5, Ljava/io/IOException;

    const-string v6, "Live preview stopped"

    invoke-direct {v5, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2, v5}, Lorg/haotian/palette/MotionPhoto$Job;->finish(Lorg/haotian/palette/MotionPhoto$Clip;Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_1
    sget-object v2, Lorg/haotian/palette/MotionPhoto;->waitingForPreview:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v2

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v2

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v1
.end method


.method public static casLensSwitch()V
    .registers 3
    const-class v0, Lorg/haotian/palette/MotionPhoto;
    monitor-enter v0
    :cas_hold_try
    const/4 v1, 0x1
    sput-boolean v1, Lorg/haotian/palette/MotionPhoto;->casLensHold:Z
    invoke-static {}, Lorg/haotian/palette/MotionPhoto;->stop()V
    const-string v1, "HaotianMotion"
    const-string v2, "CAS lens switch: live held until toggle or activity resume"
    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :cas_hold_try_end
    .catchall {:cas_hold_try .. :cas_hold_try_end} :cas_hold_catch
    monitor-exit v0
    return-void
    :cas_hold_catch
    move-exception v1
    monitor-exit v0
    throw v1
.end method

.method static suspendForMode()V
    .registers 1

    .line 34
    sget-object v0, Lorg/haotian/palette/MotionPhoto;->encoder:Lorg/haotian/palette/MotionEncoder;

    if-eqz v0, :cond_0

    invoke-static {}, Lorg/haotian/palette/MotionPhoto;->stop()V

    :cond_0
    return-void
.end method

.method private static take(Ljava/lang/Object;)Lorg/haotian/palette/MotionPhoto$Job;
    .registers 7

    const-string v0, "IMAGE timestamp="

    .line 70
    invoke-static {p0}, Lorg/haotian/palette/ProMode;->result(Ljava/lang/Object;)Landroid/hardware/camera2/CaptureResult;

    move-result-object v1

    sget-object v2, Lorg/haotian/palette/MotionPhoto;->paired:Ljava/util/Map;

    invoke-interface {v2, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/haotian/palette/MotionPhoto$Job;

    if-nez v2, :cond_0

    instance-of v3, v1, Landroid/hardware/camera2/TotalCaptureResult;

    if-eqz v3, :cond_0

    sget-object v2, Lorg/haotian/palette/MotionPhoto;->shots:Ljava/util/Map;

    check-cast v1, Landroid/hardware/camera2/TotalCaptureResult;

    invoke-virtual {v1}, Landroid/hardware/camera2/TotalCaptureResult;->getRequest()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lorg/haotian/palette/MotionPhoto$Job;

    :cond_0
    if-nez v2, :cond_2

    if-eqz p0, :cond_2

    .line 71
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "a"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "f"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v3

    sget-object v1, Lorg/haotian/palette/MotionPhoto;->timestamps:Ljava/util/LinkedHashMap;

    monitor-enter v1
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/haotian/palette/MotionPhoto$Job;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    const-string v1, "HaotianMotion"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " paired="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v5, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0

    move-object v2, v5

    goto :goto_3

    :catch_0
    move-exception v0

    move-object v2, v5

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object v2, v5

    goto :goto_1

    :catchall_1
    move-exception v0

    :goto_1
    :try_start_4
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    throw v0
    :try_end_5
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_1

    :catch_1
    move-exception v0

    :goto_2
    const-string v1, "HaotianMotion"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Image timestamp accessor saver="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2
    :goto_3
    if-eqz v2, :cond_3

    .line 72
    sget-object p0, Lorg/haotian/palette/MotionPhoto;->timestamps:Ljava/util/LinkedHashMap;

    monitor-enter p0

    :try_start_6
    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    new-instance v1, Lorg/haotian/palette/MotionPhoto$4;

    invoke-direct {v1, v2}, Lorg/haotian/palette/MotionPhoto$4;-><init>(Lorg/haotian/palette/MotionPhoto$Job;)V

    invoke-interface {v0, v1}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    sget-object v0, Lorg/haotian/palette/MotionPhoto;->shots:Ljava/util/Map;

    monitor-enter v0

    :try_start_7
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    new-instance v1, Lorg/haotian/palette/MotionPhoto$5;

    invoke-direct {v1, v2}, Lorg/haotian/palette/MotionPhoto$5;-><init>(Lorg/haotian/palette/MotionPhoto$Job;)V

    invoke-interface {p0, v1}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    monitor-exit v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    sget-object p0, Lorg/haotian/palette/MotionPhoto;->paired:Ljava/util/Map;

    monitor-enter p0

    :try_start_8
    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    new-instance v1, Lorg/haotian/palette/MotionPhoto$6;

    invoke-direct {v1, v2}, Lorg/haotian/palette/MotionPhoto$6;-><init>(Lorg/haotian/palette/MotionPhoto$Job;)V

    invoke-interface {v0, v1}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    monitor-exit p0

    goto :goto_4

    :catchall_2
    move-exception v0

    monitor-exit p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    throw v0

    :catchall_3
    move-exception p0

    :try_start_9
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    throw p0

    :catchall_4
    move-exception v0

    :try_start_a
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    throw v0

    :cond_3
    :goto_4
    return-object v2
.end method

.method private static timestamp(JLorg/haotian/palette/MotionPhoto$Job;)V
    .registers 8

    if-nez p2, :cond_0

    return-void

    .line 55
    :cond_0
    sget-object v0, Lorg/haotian/palette/MotionPhoto;->timestamps:Ljava/util/LinkedHashMap;

    monitor-enter v0

    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {v0, p0, p2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide p1

    const-wide/16 v1, 0x3e8

    div-long/2addr p1, v1

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/haotian/palette/MotionPhoto$Job;

    iget-wide v1, v1, Lorg/haotian/palette/MotionPhoto$Job;->at:J

    sub-long v1, p1, v1

    const-wide/32 v3, 0x3938700

    cmp-long v1, v1, v3

    if-gtz v1, :cond_2

    sget-object v1, Lorg/haotian/palette/MotionPhoto;->timestamps:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->size()I

    move-result v1

    const/16 v2, 0x40

    if-le v1, v2, :cond_1

    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_3
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method static toggle(Landroid/app/Activity;)V
    .registers 4

    .line 31
    invoke-static {p0}, Lorg/haotian/palette/MotionPhoto;->init(Landroid/content/Context;)V

    sget-boolean v0, Lorg/haotian/palette/MotionPhoto;->enabled:Z

    xor-int/lit8 v0, v0, 0x1

    sput-boolean v0, Lorg/haotian/palette/MotionPhoto;->enabled:Z

    const/4 v0, 0x0

    sput-boolean v0, Lorg/haotian/palette/MotionPhoto;->casLensHold:Z

    sget-object v0, Lorg/haotian/palette/MotionPhoto;->app:Landroid/content/Context;

    const-string v1, "haotian_motion_v1"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "enabled"

    sget-boolean v2, Lorg/haotian/palette/MotionPhoto;->enabled:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    sget-boolean v0, Lorg/haotian/palette/MotionPhoto;->enabled:Z

    if-nez v0, :cond_0

    invoke-static {}, Lorg/haotian/palette/MotionPhoto;->stop()V

    goto :goto_0

    :cond_0
    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_1

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x1bf9

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    :cond_1
    :goto_0
    const-wide/16 v0, 0x0

    sput-wide v0, Lorg/haotian/palette/MotionPhoto;->retryAfter:J

    invoke-static {p0}, Lorg/haotian/palette/MotionControls;->refresh(Landroid/app/Activity;)V

    return-void
.end method

.method public static write(Ljava/lang/Object;Ljava/lang/Object;Ljava/io/OutputStream;)Z
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    const-string v0, "Final OEM image writer"

    const-string v1, "HaotianMotion"

    .line 0
    const-string v2, "PUBLISH "

    const-string v3, "Save stream path: "

    .line 77
    invoke-static {p1}, Lorg/haotian/palette/MotionPhoto;->take(Ljava/lang/Object;)Lorg/haotian/palette/MotionPhoto$Job;

    move-result-object v4

    const/4 v5, 0x0

    if-nez v4, :cond_0

    return v5

    .line 78
    :cond_0
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    const/high16 v7, 0x400000

    invoke-direct {v6, v7}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 79
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    const-string v8, "bOrig"

    const/4 v9, 0x1

    new-array v10, v9, [Ljava/lang/Class;

    const-class v11, Ljava/io/OutputStream;

    aput-object v11, v10, v5

    invoke-virtual {v7, v8, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v5, p0, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_2

    .line 82
    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    invoke-static {p0, v4}, Lorg/haotian/palette/MotionPhoto;->finish([BLorg/haotian/palette/MotionPhoto$Job;)[B

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/OutputStream;->write([B)V

    .line 83
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v4, "a"

    invoke-virtual {v0, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "i"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, v0, p0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v4, "Final image length accessor"

    invoke-static {v1, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 84
    :goto_0
    array-length p0, p0

    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v0

    if-le p0, v0, :cond_3

    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string v0, "k"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v0, "g"

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-nez p0, :cond_1

    instance-of p1, p2, Ljava/io/FileOutputStream;

    if-eqz p1, :cond_1

    move-object p0, p2

    check-cast p0, Ljava/io/FileOutputStream;

    invoke-virtual {p0}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p0

    invoke-static {p0}, Lorg/haotian/palette/MotionNative;->path(Ljava/io/FileDescriptor;)Ljava/lang/String;

    move-result-object p0

    :cond_1
    if-eqz p0, :cond_2

    const-string p1, "/data/media/0/"

    const-string p2, "/storage/emulated/0/"

    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance p2, Lorg/haotian/palette/MotionPhoto$0;

    invoke-direct {p2, p0}, Lorg/haotian/palette/MotionPhoto$0;-><init>(Ljava/lang/String;)V

    const-wide/16 v2, 0x12c

    invoke-virtual {p1, p2, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    :cond_2
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    move-exception p0

    const-string p1, "Final image path accessor"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_3
    :goto_1
    return v9

    :catch_2
    move-exception p0

    .line 81
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :catch_3
    move-exception p0

    .line 80
    invoke-virtual {p0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    instance-of p1, p0, Ljava/io/IOException;

    if-nez p1, :cond_5

    instance-of p1, p0, Ljava/lang/RuntimeException;

    if-eqz p1, :cond_4

    check-cast p0, Ljava/lang/RuntimeException;

    throw p0

    :cond_4
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :cond_5
    check-cast p0, Ljava/io/IOException;

    throw p0
.end method
