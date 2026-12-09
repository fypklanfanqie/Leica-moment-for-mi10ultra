.class public final Lcom/codex/leicaapp/SoftwareRaw;
.super Ljava/lang/Object;
.source "SoftwareRaw.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/codex/leicaapp/SoftwareRaw$State;,
        Lcom/codex/leicaapp/SoftwareRaw$Burst;,
        Lcom/codex/leicaapp/SoftwareRaw$Frame;
    }
.end annotation


# static fields
.field private static final LOCK:Ljava/lang/Object;

.field private static final TAG:Ljava/lang/String; = "LeicaRaw"

.field private static final automaticExtensions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final builders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CaptureRequest$Builder;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final bursts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/codex/leicaapp/SoftwareRaw$Burst;",
            ">;"
        }
    .end annotation
.end field

.field private static final filmExposure:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CaptureRequest$Builder;",
            "[I>;"
        }
    .end annotation
.end field

.field private static final forcedSensors:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final frames:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Long;",
            "Lcom/codex/leicaapp/SoftwareRaw$Frame;",
            ">;"
        }
    .end annotation
.end field

.field private static final handler:Landroid/os/Handler;

.field private static final requestZooms:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CaptureRequest;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private static final results:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Long;",
            "Landroid/hardware/camera2/TotalCaptureResult;",
            ">;"
        }
    .end annotation
.end field

.field private static final states:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/codex/leicaapp/SoftwareRaw$State;",
            ">;"
        }
    .end annotation
.end field

.field private static final targets:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CaptureRequest$Builder;",
            "Landroid/view/Surface;",
            ">;"
        }
    .end annotation
.end field

.field private static final teleSensors:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final thread:Landroid/os/HandlerThread;

.field private static final uiZooms:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/codex/leicaapp/SoftwareRaw;->LOCK:Ljava/lang/Object;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/codex/leicaapp/SoftwareRaw;->states:Ljava/util/Map;

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/codex/leicaapp/SoftwareRaw;->builders:Ljava/util/Map;

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/codex/leicaapp/SoftwareRaw;->targets:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/codex/leicaapp/SoftwareRaw;->forcedSensors:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/codex/leicaapp/SoftwareRaw;->teleSensors:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/codex/leicaapp/SoftwareRaw;->uiZooms:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/codex/leicaapp/SoftwareRaw;->automaticExtensions:Ljava/util/Map;

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/codex/leicaapp/SoftwareRaw;->requestZooms:Ljava/util/Map;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/codex/leicaapp/SoftwareRaw;->frames:Ljava/util/LinkedHashMap;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/codex/leicaapp/SoftwareRaw;->results:Ljava/util/LinkedHashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/codex/leicaapp/SoftwareRaw;->bursts:Ljava/util/Map;

    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "LeicaRawReceive"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/codex/leicaapp/SoftwareRaw;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lcom/codex/leicaapp/SoftwareRaw;->handler:Landroid/os/Handler;

    const-string v0, "leicamodelembed"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/codex/leicaapp/SoftwareRaw;->filmExposure:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100()Ljava/lang/Object;
    .registers 1

    sget-object v0, Lcom/codex/leicaapp/SoftwareRaw;->LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$200()Ljava/util/Map;
    .registers 1

    sget-object v0, Lcom/codex/leicaapp/SoftwareRaw;->states:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$300(Lcom/codex/leicaapp/SoftwareRaw$State;)V
    .registers 1

    invoke-static {p0}, Lcom/codex/leicaapp/SoftwareRaw;->release(Lcom/codex/leicaapp/SoftwareRaw$State;)V

    return-void
.end method

.method public static capture(Ljava/lang/Object;Landroid/hardware/camera2/CaptureResult;)Landroid/hardware/camera2/CaptureResult;
    .registers 11

    invoke-static {}, Lorg/haotian/palette/ProMode;->renderingProfessional()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p1

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "a"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "f"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v0

    if-eqz p1, :cond_1

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    sget-object v2, Landroid/hardware/camera2/CaptureResult;->SENSOR_TIMESTAMP:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, v2}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/Long;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return-object p1

    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    const-wide/16 v4, 0x5dc

    add-long/2addr v2, v4

    sget-object p0, Lcom/codex/leicaapp/SoftwareRaw;->LOCK:Ljava/lang/Object;

    monitor-enter p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    :try_start_1
    sget-object v4, Lcom/codex/leicaapp/SoftwareRaw;->results:Ljava/util/LinkedHashMap;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    cmp-long v5, v5, v2

    if-gez v5, :cond_2

    sget-object v4, Lcom/codex/leicaapp/SoftwareRaw;->LOCK:Ljava/lang/Object;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    sub-long v5, v2, v5

    const-wide/16 v7, 0x1

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/Object;->wait(J)V

    goto :goto_0

    :cond_2
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CaptureResult;

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception p0

    const-string v0, "LeicaRaw"

    const-string v1, "Still metadata pairing failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object p1
.end method

.method public static createPhotoReader(IIII)Landroid/media/ImageReader;
    .registers 5

    # CAS: independent public Camera2/JPEG experiment; preserve other devices.
    invoke-static {}, Lorg/haotian/leicaport/CasCompat;->isCas()Z
    move-result v0
    if-eqz v0, :cas_reader_original

    const/16 v0, 0x1005
    if-ne p2, v0, :cas_reader_format_ready
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    add-int/lit8 v0, v0, -0x22
    if-gez v0, :cas_reader_format_ready
    const/16 p2, 0x100
    :cas_reader_format_ready
    invoke-static {p0, p1, p2, p3}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;
    move-result-object v0
    return-object v0

    :cas_reader_original


    invoke-static {}, Lorg/haotian/palette/ProMode;->isActive()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0, p1, p2, p3}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object v0

    return-object v0

    :cond_0
    invoke-static {p0, p1, p2, p3}, Lorg/haotian/leicaport/OemPhotoPolicy;->reader(IIII)Landroid/media/ImageReader;

    move-result-object v0

    return-object v0
.end method

.method public static createRequest(Landroid/hardware/camera2/CameraDevice;I)Landroid/hardware/camera2/CaptureRequest$Builder;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/hardware/camera2/CameraAccessException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraDevice;->createCaptureRequest(I)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object p1

    sget-object v0, Lcom/codex/leicaapp/SoftwareRaw;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/codex/leicaapp/SoftwareRaw;->builders:Ljava/util/Map;

    invoke-virtual {p0}, Landroid/hardware/camera2/CameraDevice;->getId()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0

    return-object p1

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static createSession(Landroid/hardware/camera2/CameraDevice;Landroid/hardware/camera2/params/SessionConfiguration;)V
    .registers 3

    # CAS: independent public Camera2/JPEG experiment; preserve other devices.
    invoke-static {}, Lorg/haotian/leicaport/CasCompat;->isCas()Z
    move-result v0
    if-eqz v0, :cas_session_original

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraDevice;->createCaptureSession(Landroid/hardware/camera2/params/SessionConfiguration;)V
    return-void

    :cas_session_original

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/hardware/camera2/CameraAccessException;
        }
    .end annotation

    invoke-static {}, Lorg/haotian/palette/ProMode;->isActive()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraDevice;->createCaptureSession(Landroid/hardware/camera2/params/SessionConfiguration;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/codex/leicaapp/SoftwareRaw;->createSession(Landroid/hardware/camera2/CameraDevice;Landroid/hardware/camera2/params/SessionConfiguration;Ljava/lang/String;)V

    return-void
.end method

.method private static createSession(Landroid/hardware/camera2/CameraDevice;Landroid/hardware/camera2/params/SessionConfiguration;Ljava/lang/String;)V
    .registers 19

    # CAS: independent public Camera2/JPEG experiment; preserve other devices.
    invoke-static {}, Lorg/haotian/leicaport/CasCompat;->isCas()Z
    move-result v0
    if-eqz v0, :cas_private_session_original

    invoke-virtual/range {p0 .. p1}, Landroid/hardware/camera2/CameraDevice;->createCaptureSession(Landroid/hardware/camera2/params/SessionConfiguration;)V
    return-void

    :cas_private_session_original

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/hardware/camera2/CameraAccessException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-virtual/range {p1 .. p1}, Landroid/hardware/camera2/params/SessionConfiguration;->getInputConfiguration()Landroid/hardware/camera2/params/InputConfiguration;

    move-result-object v0

    if-nez v0, :cond_11

    invoke-virtual/range {p1 .. p1}, Landroid/hardware/camera2/params/SessionConfiguration;->getSessionType()I

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_8

    :cond_0
    new-instance v3, Lcom/codex/leicaapp/SoftwareRaw$State;

    const/4 v0, 0x0

    invoke-direct {v3, v0}, Lcom/codex/leicaapp/SoftwareRaw$State;-><init>(Lcom/codex/leicaapp/SoftwareRaw$1;)V

    invoke-virtual/range {p0 .. p0}, Landroid/hardware/camera2/CameraDevice;->getId()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->id:Ljava/lang/String;

    iput-object v1, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->camera:Landroid/hardware/camera2/CameraDevice;

    iput-object v2, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->original:Landroid/hardware/camera2/params/SessionConfiguration;

    move-object/from16 v4, p2

    iput-object v4, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->sensor:Ljava/lang/String;

    sget-object v4, Lcom/codex/leicaapp/SoftwareRaw;->LOCK:Ljava/lang/Object;

    monitor-enter v4

    :try_start_0
    sget-object v5, Lcom/codex/leicaapp/SoftwareRaw;->forcedSensors:Ljava/util/Map;

    iget-object v6, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->id:Ljava/lang/String;

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_1

    const/4 v8, 0x1

    goto :goto_0

    :cond_1
    const/4 v8, 0x0

    :goto_0
    iput-boolean v8, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->forced:Z

    iget-boolean v8, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->forced:Z

    if-eqz v8, :cond_2

    iput-object v5, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->sensor:Ljava/lang/String;

    :cond_2
    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    iget-object v4, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->sensor:Ljava/lang/String;

    const-string v5, "LeicaRaw"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "opening session camera="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->id:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " type="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual/range {p1 .. p1}, Landroid/hardware/camera2/params/SessionConfiguration;->getSessionType()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_1
    invoke-static {}, Lcom/codex/leicaapp/SoftwareRaw;->manager()Landroid/hardware/camera2/CameraManager;

    move-result-object v5

    if-nez v4, :cond_3

    iget-object v8, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->id:Ljava/lang/String;

    goto :goto_1

    :cond_3
    move-object v8, v4

    :goto_1
    invoke-virtual {v5, v8}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v5

    iput-object v5, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->caps:Landroid/hardware/camera2/CameraCharacteristics;

    nop

    invoke-static {}, Lcom/codex/leicaapp/RawBurstPolicy;->useIspInput()Z

    move-result v5

    if-nez v5, :cond_9

    iget-object v5, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->caps:Landroid/hardware/camera2/CameraCharacteristics;

    sget-object v9, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v5, v9}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/hardware/camera2/params/StreamConfigurationMap;

    const/16 v9, 0x20

    if-nez v5, :cond_4

    move-object v5, v0

    goto :goto_2

    :cond_4
    invoke-virtual {v5, v9}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(I)[Landroid/util/Size;

    move-result-object v5

    :goto_2
    if-eqz v5, :cond_7

    array-length v10, v5

    const/4 v11, 0x0

    :goto_3
    if-ge v11, v10, :cond_7

    aget-object v12, v5, v11

    invoke-virtual {v12}, Landroid/util/Size;->getWidth()I

    move-result v13

    int-to-long v13, v13

    invoke-virtual {v12}, Landroid/util/Size;->getHeight()I

    move-result v15

    int-to-long v6, v15

    mul-long/2addr v13, v6

    const-wide/32 v6, 0xf42400

    cmp-long v6, v13, v6

    if-gtz v6, :cond_6

    if-eqz v0, :cond_5

    invoke-virtual {v12}, Landroid/util/Size;->getWidth()I

    move-result v6

    int-to-long v6, v6

    invoke-virtual {v12}, Landroid/util/Size;->getHeight()I

    move-result v13

    int-to-long v13, v13

    mul-long/2addr v6, v13

    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v13

    int-to-long v13, v13

    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    move-result v15

    int-to-long v8, v15

    mul-long/2addr v13, v8

    cmp-long v6, v6, v13

    if-lez v6, :cond_6

    :cond_5
    move-object v0, v12

    :cond_6
    add-int/lit8 v11, v11, 0x1

    const/16 v9, 0x20

    goto :goto_3

    :cond_7
    if-eqz v0, :cond_8

    invoke-virtual/range {p1 .. p1}, Landroid/hardware/camera2/params/SessionConfiguration;->getInputConfiguration()Landroid/hardware/camera2/params/InputConfiguration;

    move-result-object v5

    if-nez v5, :cond_8

    invoke-virtual/range {p1 .. p1}, Landroid/hardware/camera2/params/SessionConfiguration;->getSessionType()I

    move-result v5

    if-nez v5, :cond_8

    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v5

    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    move-result v6

    const/4 v7, 0x2

    const/16 v8, 0x20

    invoke-static {v5, v6, v8, v7}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object v5

    iput-object v5, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->reader:Landroid/media/ImageReader;

    iget-object v5, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->reader:Landroid/media/ImageReader;

    new-instance v6, Lcom/codex/leicaapp/SoftwareRaw$$ExternalSyntheticLambda5;

    invoke-direct {v6, v3}, Lcom/codex/leicaapp/SoftwareRaw$$ExternalSyntheticLambda5;-><init>(Lcom/codex/leicaapp/SoftwareRaw$State;)V

    sget-object v7, Lcom/codex/leicaapp/SoftwareRaw;->handler:Landroid/os/Handler;

    invoke-virtual {v5, v6, v7}, Landroid/media/ImageReader;->setOnImageAvailableListener(Landroid/media/ImageReader$OnImageAvailableListener;Landroid/os/Handler;)V

    goto :goto_4

    :cond_8
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v4, "No compatible public RAW session"

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_9
    :goto_4
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual/range {p1 .. p1}, Landroid/hardware/camera2/params/SessionConfiguration;->getOutputConfigurations()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_5
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_b

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/hardware/camera2/params/OutputConfiguration;

    iget-boolean v8, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->forced:Z

    if-eqz v8, :cond_a

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v8
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const/4 v9, 0x0

    :try_start_2
    invoke-virtual {v7, v8, v9}, Landroid/hardware/camera2/params/OutputConfiguration;->writeToParcel(Landroid/os/Parcel;I)V

    invoke-virtual {v8, v9}, Landroid/os/Parcel;->setDataPosition(I)V

    sget-object v7, Landroid/hardware/camera2/params/OutputConfiguration;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v7, v8}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/hardware/camera2/params/OutputConfiguration;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-virtual {v8}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v7, v4}, Landroid/hardware/camera2/params/OutputConfiguration;->setPhysicalCameraId(Ljava/lang/String;)V

    goto :goto_6

    :catchall_0
    move-exception v0

    invoke-virtual {v8}, Landroid/os/Parcel;->recycle()V

    throw v0

    :cond_a
    :goto_6
    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_b
    iget-object v6, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->reader:Landroid/media/ImageReader;

    if-eqz v6, :cond_d

    new-instance v6, Landroid/hardware/camera2/params/OutputConfiguration;

    iget-object v7, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->reader:Landroid/media/ImageReader;

    invoke-virtual {v7}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v7

    invoke-direct {v6, v7}, Landroid/hardware/camera2/params/OutputConfiguration;-><init>(Landroid/view/Surface;)V

    if-eqz v4, :cond_c

    invoke-virtual {v6, v4}, Landroid/hardware/camera2/params/OutputConfiguration;->setPhysicalCameraId(Ljava/lang/String;)V

    :cond_c
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_d
    invoke-virtual/range {p1 .. p1}, Landroid/hardware/camera2/params/SessionConfiguration;->getStateCallback()Landroid/hardware/camera2/CameraCaptureSession$StateCallback;

    move-result-object v4

    new-instance v6, Landroid/hardware/camera2/params/SessionConfiguration;

    invoke-virtual/range {p1 .. p1}, Landroid/hardware/camera2/params/SessionConfiguration;->getSessionType()I

    move-result v7

    invoke-virtual/range {p1 .. p1}, Landroid/hardware/camera2/params/SessionConfiguration;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object v8

    new-instance v9, Lcom/codex/leicaapp/SoftwareRaw$1;

    invoke-direct {v9, v3, v4, v1, v2}, Lcom/codex/leicaapp/SoftwareRaw$1;-><init>(Lcom/codex/leicaapp/SoftwareRaw$State;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/hardware/camera2/CameraDevice;Landroid/hardware/camera2/params/SessionConfiguration;)V

    invoke-direct {v6, v7, v5, v8, v9}, Landroid/hardware/camera2/params/SessionConfiguration;-><init>(ILjava/util/List;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;)V

    invoke-static {}, Lcom/codex/leicaapp/SoftwareRaw;->manager()Landroid/hardware/camera2/CameraManager;

    move-result-object v4

    iget-object v7, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->id:Ljava/lang/String;

    invoke-virtual {v4, v7}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v4

    invoke-static {v4}, Lcom/codex/leicaapp/LowLightCapture;->supportsMfnr(Landroid/hardware/camera2/CameraCharacteristics;)Z

    move-result v7

    iput-boolean v7, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->mfnr:Z

    invoke-virtual/range {p1 .. p1}, Landroid/hardware/camera2/params/SessionConfiguration;->getSessionParameters()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v7

    invoke-static {v1, v7, v4}, Lcom/codex/leicaapp/LowLightCapture;->session(Landroid/hardware/camera2/CameraDevice;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCharacteristics;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object v7

    if-eqz v7, :cond_e

    invoke-virtual {v6, v7}, Landroid/hardware/camera2/params/SessionConfiguration;->setSessionParameters(Landroid/hardware/camera2/CaptureRequest;)V

    :cond_e
    invoke-static {}, Lcom/codex/leicaapp/LegendaryPostProcessor;->resetPreviewMetadata()V

    invoke-static {}, Lcom/codex/leicaapp/SoftwareRaw;->manager()Landroid/hardware/camera2/CameraManager;

    move-result-object v7

    iget-object v8, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->id:Ljava/lang/String;

    invoke-virtual {v7, v8}, Landroid/hardware/camera2/CameraManager;->getCameraExtensionCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraExtensionCharacteristics;

    move-result-object v7

    iget-boolean v8, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->forced:Z

    if-nez v8, :cond_f

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v9, 0x2

    if-ne v8, v9, :cond_f

    invoke-virtual {v7}, Landroid/hardware/camera2/CameraExtensionCharacteristics;->getSupportedExtensions()Ljava/util/List;

    move-result-object v8

    const/4 v9, 0x0

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_f

    new-instance v8, Lcom/codex/leicaapp/SoftwareRaw$$ExternalSyntheticLambda6;

    invoke-direct {v8, v1, v6}, Lcom/codex/leicaapp/SoftwareRaw$$ExternalSyntheticLambda6;-><init>(Landroid/hardware/camera2/CameraDevice;Landroid/hardware/camera2/params/SessionConfiguration;)V

    invoke-static {v1, v6, v7, v4, v8}, Lcom/codex/leicaapp/OemExtensionSession;->open(Landroid/hardware/camera2/CameraDevice;Landroid/hardware/camera2/params/SessionConfiguration;Landroid/hardware/camera2/CameraExtensionCharacteristics;Landroid/hardware/camera2/CameraCharacteristics;Ljava/lang/Runnable;)V

    const-string v9, "EXTENSION"

    invoke-static {v9}, Lcom/codex/leicaapp/LeicaProbe;->sessType(Ljava/lang/String;)V

    goto :goto_7

    :cond_f
    invoke-virtual {v1, v6}, Landroid/hardware/camera2/CameraDevice;->createCaptureSession(Landroid/hardware/camera2/params/SessionConfiguration;)V

    const-string v9, "NORMAL"

    invoke-static {v9}, Lcom/codex/leicaapp/LeicaProbe;->sessType(Ljava/lang/String;)V

    :goto_7
    const-string v4, "LeicaRaw"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "session requested camera="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->id:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " raw="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " outputs="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    return-void

    :catch_0
    move-exception v0

    const/4 v4, 0x1

    iput-boolean v4, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->replacing:Z

    invoke-static {v3}, Lcom/codex/leicaapp/SoftwareRaw;->release(Lcom/codex/leicaapp/SoftwareRaw$State;)V

    iget-boolean v3, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->forced:Z

    if-nez v3, :cond_10

    const-string v3, "LeicaRaw"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "RAW unavailable: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual/range {p0 .. p1}, Landroid/hardware/camera2/CameraDevice;->createCaptureSession(Landroid/hardware/camera2/params/SessionConfiguration;)V

    return-void

    :cond_10
    new-instance v1, Landroid/hardware/camera2/CameraAccessException;

    const/4 v2, 0x3

    const-string v3, "Forced tele session unavailable"

    invoke-direct {v1, v2, v3, v0}, Landroid/hardware/camera2/CameraAccessException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catchall_1
    move-exception v0

    :try_start_4
    monitor-exit v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v0

    :cond_11
    :goto_8
    invoke-virtual/range {p0 .. p1}, Landroid/hardware/camera2/CameraDevice;->createCaptureSession(Landroid/hardware/camera2/params/SessionConfiguration;)V

    return-void
.end method

.method public static develop(Landroid/hardware/camera2/CaptureResult;Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;
    .registers 47
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-static {}, Lorg/haotian/palette/ProMode;->renderingProfessional()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p1

    :cond_0
    move-object/from16 v1, p0

    move-object/from16 v12, p1

    invoke-static {}, Lcom/codex/leicaapp/RawBurstPolicy;->useIspInput()Z

    move-result v0

    const/4 v14, 0x1

    if-eqz v0, :cond_3

    sget-object v3, Lcom/codex/leicaapp/SoftwareRaw;->LOCK:Ljava/lang/Object;

    monitor-enter v3

    if-eqz v1, :cond_1

    :try_start_0
    sget-object v0, Lcom/codex/leicaapp/SoftwareRaw;->frames:Ljava/util/LinkedHashMap;

    sget-object v4, Landroid/hardware/camera2/CaptureResult;->SENSOR_TIMESTAMP:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v1, v4}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v0, "LeicaRaw"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "developed input=physical-ISP-JPEG all-gain timestamp="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-nez v1, :cond_2

    const/4 v2, 0x0

    goto :goto_0

    :cond_2
    sget-object v2, Landroid/hardware/camera2/CaptureResult;->SENSOR_TIMESTAMP:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v1, v2}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/Long;

    :goto_0
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-object v0, v12

    nop

    nop

    nop

    nop

    nop

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_3
    invoke-static {}, Lcom/codex/leicaapp/SoftwareRaw;->diagnosticDirectory()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_4

    :try_start_2
    new-instance v3, Ljava/io/FileOutputStream;

    new-instance v4, Ljava/io/File;

    const-string v5, "burst-reference.jpg"

    invoke-direct {v4, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v3, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    :try_start_3
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v4, 0x5f

    invoke-virtual {v12, v0, v4, v3}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object v4, v0

    :try_start_5
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v0

    move-object v3, v0

    :try_start_6
    invoke-virtual {v4, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v4
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0

    :catch_0
    move-exception v0

    const-string v3, "LeicaRaw"

    const-string v4, "JPEG diagnostic write failed"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_4
    :goto_2
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v15

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v16

    if-nez v1, :cond_5

    const/4 v13, 0x0

    goto :goto_3

    :cond_5
    sget-object v3, Landroid/hardware/camera2/CaptureResult;->SENSOR_TIMESTAMP:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v1, v3}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    move-object v13, v3

    :goto_3
    if-eqz v13, :cond_2b

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    const-wide/16 v5, 0x7d0

    add-long/2addr v3, v5

    sget-object v5, Lcom/codex/leicaapp/SoftwareRaw;->LOCK:Ljava/lang/Object;

    monitor-enter v5

    :goto_4
    :try_start_7
    sget-object v6, Lcom/codex/leicaapp/SoftwareRaw;->frames:Ljava/util/LinkedHashMap;

    invoke-virtual {v6, v13}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    move-object v11, v6

    check-cast v11, Lcom/codex/leicaapp/SoftwareRaw$Frame;

    if-nez v11, :cond_6

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    cmp-long v6, v6, v3

    if-gez v6, :cond_6

    sget-object v6, Lcom/codex/leicaapp/SoftwareRaw;->LOCK:Ljava/lang/Object;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    sub-long v7, v3, v7

    const-wide/16 v9, 0x1

    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/Object;->wait(J)V

    goto :goto_4

    :cond_6
    monitor-exit v5
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    if-eqz v11, :cond_2a

    nop

    iget-object v3, v11, Lcom/codex/leicaapp/SoftwareRaw$Frame;->state:Lcom/codex/leicaapp/SoftwareRaw$State;

    iget-object v3, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->caps:Landroid/hardware/camera2/CameraCharacteristics;

    iget-object v4, v11, Lcom/codex/leicaapp/SoftwareRaw$Frame;->state:Lcom/codex/leicaapp/SoftwareRaw$State;

    iget-boolean v4, v4, Lcom/codex/leicaapp/SoftwareRaw$State;->forced:Z

    if-eqz v4, :cond_7

    iget-object v4, v11, Lcom/codex/leicaapp/SoftwareRaw$Frame;->state:Lcom/codex/leicaapp/SoftwareRaw$State;

    iget-object v4, v4, Lcom/codex/leicaapp/SoftwareRaw$State;->sensor:Ljava/lang/String;

    goto :goto_5

    :cond_7
    sget-object v4, Landroid/hardware/camera2/CaptureResult;->LOGICAL_MULTI_CAMERA_ACTIVE_PHYSICAL_ID:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v1, v4}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    :goto_5
    iget-object v5, v11, Lcom/codex/leicaapp/SoftwareRaw$Frame;->state:Lcom/codex/leicaapp/SoftwareRaw$State;

    iget-object v5, v5, Lcom/codex/leicaapp/SoftwareRaw$State;->sensor:Ljava/lang/String;

    if-eqz v5, :cond_9

    iget-object v5, v11, Lcom/codex/leicaapp/SoftwareRaw$Frame;->state:Lcom/codex/leicaapp/SoftwareRaw$State;

    iget-object v5, v5, Lcom/codex/leicaapp/SoftwareRaw$State;->sensor:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8

    goto :goto_6

    :cond_8
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RAW sensor does not match JPEG: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v11, Lcom/codex/leicaapp/SoftwareRaw$Frame;->state:Lcom/codex/leicaapp/SoftwareRaw$State;

    iget-object v2, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->sensor:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_9
    :goto_6
    if-eqz v4, :cond_b

    iget-object v5, v11, Lcom/codex/leicaapp/SoftwareRaw$Frame;->state:Lcom/codex/leicaapp/SoftwareRaw$State;

    iget-object v5, v5, Lcom/codex/leicaapp/SoftwareRaw$State;->id:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_b

    invoke-static {}, Lcom/codex/leicaapp/SoftwareRaw;->manager()Landroid/hardware/camera2/CameraManager;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v3

    sget-object v5, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_PIXEL_ARRAY_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v3, v5}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/util/Size;

    if-eqz v5, :cond_a

    invoke-virtual {v5}, Landroid/util/Size;->getWidth()I

    move-result v6

    iget v7, v11, Lcom/codex/leicaapp/SoftwareRaw$Frame;->width:I

    if-ne v6, v7, :cond_a

    invoke-virtual {v5}, Landroid/util/Size;->getHeight()I

    move-result v6

    iget v7, v11, Lcom/codex/leicaapp/SoftwareRaw$Frame;->height:I

    if-ne v6, v7, :cond_a

    nop

    instance-of v5, v1, Landroid/hardware/camera2/TotalCaptureResult;

    if-eqz v5, :cond_b

    move-object v5, v1

    check-cast v5, Landroid/hardware/camera2/TotalCaptureResult;

    invoke-virtual {v5}, Landroid/hardware/camera2/TotalCaptureResult;->getPhysicalCameraTotalResults()Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/hardware/camera2/TotalCaptureResult;

    if-eqz v5, :cond_b

    goto :goto_7

    :cond_a
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RAW/physical sensor geometry mismatch: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_b
    move-object v5, v1

    :goto_7
    invoke-static {v11, v5, v3, v4}, Lcom/codex/leicaapp/SoftwareRaw;->merge(Lcom/codex/leicaapp/SoftwareRaw$Frame;Landroid/hardware/camera2/CaptureResult;Landroid/hardware/camera2/CameraCharacteristics;Ljava/lang/String;)[B

    move-result-object v6

    iput-object v6, v11, Lcom/codex/leicaapp/SoftwareRaw$Frame;->raw:[B

    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_COLOR_FILTER_ARRANGEMENT:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v3, v6}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v6

    move-object/from16 v18, v6

    check-cast v18, Ljava/lang/Integer;

    if-eqz v18, :cond_29

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-ltz v6, :cond_29

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Integer;->intValue()I

    move-result v6

    const/4 v10, 0x3

    if-gt v6, v10, :cond_29

    sget-object v6, Landroid/hardware/camera2/CaptureResult;->SENSOR_DYNAMIC_BLACK_LEVEL:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v5, v6}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [F

    const/4 v9, 0x4

    const/4 v8, 0x2

    if-nez v6, :cond_e

    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_BLACK_LEVEL_PATTERN:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v3, v6}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/hardware/camera2/params/BlackLevelPattern;

    if-eqz v6, :cond_d

    new-array v2, v9, [F

    const/4 v10, 0x0

    :goto_8
    if-ge v10, v8, :cond_f

    const/4 v9, 0x0

    :goto_9
    if-ge v9, v8, :cond_c

    mul-int/lit8 v22, v10, 0x2

    add-int v22, v22, v9

    invoke-virtual {v6, v9, v10}, Landroid/hardware/camera2/params/BlackLevelPattern;->getOffsetForIndex(II)I

    move-result v8

    int-to-float v8, v8

    aput v8, v2, v22

    add-int/lit8 v9, v9, 0x1

    const/4 v8, 0x2

    goto :goto_9

    :cond_c
    add-int/lit8 v10, v10, 0x1

    const/4 v8, 0x2

    const/4 v9, 0x4

    goto :goto_8

    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Missing black level"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e
    move-object v2, v6

    :cond_f
    sget-object v6, Landroid/hardware/camera2/CaptureResult;->SENSOR_DYNAMIC_WHITE_LEVEL:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v5, v6}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    if-nez v6, :cond_10

    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_WHITE_LEVEL:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v3, v6}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    :cond_10
    sget-object v8, Landroid/hardware/camera2/CaptureResult;->COLOR_CORRECTION_GAINS:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v5, v8}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v8

    move-object v10, v8

    check-cast v10, Landroid/hardware/camera2/params/RggbChannelVector;

    sget-object v8, Landroid/hardware/camera2/CaptureResult;->COLOR_CORRECTION_TRANSFORM:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v5, v8}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/hardware/camera2/params/ColorSpaceTransform;

    sget-object v9, Landroid/hardware/camera2/CaptureResult;->STATISTICS_LENS_SHADING_CORRECTION_MAP:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v5, v9}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/hardware/camera2/params/LensShadingMap;

    if-eqz v6, :cond_28

    if-eqz v10, :cond_28

    if-eqz v8, :cond_28

    if-eqz v9, :cond_28

    const/16 v14, 0x1a

    new-array v7, v14, [F

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    int-to-float v6, v6

    const/4 v14, 0x0

    aput v6, v7, v14

    const/4 v6, 0x4

    const/4 v12, 0x1

    invoke-static {v2, v14, v7, v12, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v6, 0x5

    invoke-virtual {v10, v7, v6}, Landroid/hardware/camera2/params/RggbChannelVector;->copyTo([FI)V

    const/4 v6, 0x0

    :goto_a
    const/4 v12, 0x3

    if-ge v6, v12, :cond_12

    const/4 v14, 0x0

    :goto_b
    if-ge v14, v12, :cond_11

    mul-int/lit8 v12, v6, 0x3

    add-int/lit8 v12, v12, 0x9

    add-int/2addr v12, v14

    invoke-virtual {v8, v14, v6}, Landroid/hardware/camera2/params/ColorSpaceTransform;->getElement(II)Landroid/util/Rational;

    move-result-object v26

    invoke-virtual/range {v26 .. v26}, Landroid/util/Rational;->floatValue()F

    move-result v26

    aput v26, v7, v12

    add-int/lit8 v14, v14, 0x1

    const/4 v12, 0x3

    goto :goto_b

    :cond_11
    add-int/lit8 v6, v6, 0x1

    goto :goto_a

    :cond_12
    sget-object v6, Landroid/hardware/camera2/CaptureResult;->SENSOR_NOISE_PROFILE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v5, v6}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Landroid/util/Pair;

    if-eqz v6, :cond_27

    array-length v8, v6

    const/4 v12, 0x4

    if-lt v8, v12, :cond_27

    const/4 v8, 0x0

    :goto_c
    if-ge v8, v12, :cond_13

    mul-int/lit8 v12, v8, 0x2

    add-int/lit8 v14, v12, 0x12

    move-object/from16 v26, v2

    aget-object v2, v6, v8

    iget-object v2, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Double;->floatValue()F

    move-result v2

    aput v2, v7, v14

    add-int/lit8 v12, v12, 0x13

    aget-object v2, v6, v8

    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Double;->floatValue()F

    move-result v2

    aput v2, v7, v12

    add-int/lit8 v8, v8, 0x1

    move-object/from16 v2, v26

    const/4 v12, 0x4

    goto :goto_c

    :cond_13
    move-object/from16 v26, v2

    invoke-virtual {v9}, Landroid/hardware/camera2/params/LensShadingMap;->getGainFactorCount()I

    move-result v2

    new-array v12, v2, [F

    const/4 v6, 0x0

    invoke-virtual {v9, v12, v6}, Landroid/hardware/camera2/params/LensShadingMap;->copyGainFactors([FI)V

    sget-object v6, Landroid/hardware/camera2/CaptureResult;->TONEMAP_CURVE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v5, v6}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/hardware/camera2/params/TonemapCurve;

    if-eqz v6, :cond_26

    const/16 v8, 0xc00

    new-array v14, v8, [F

    sget-object v8, Landroid/hardware/camera2/CaptureResult;->CONTROL_POST_RAW_SENSITIVITY_BOOST:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v5, v8}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    move-object/from16 v27, v13

    if-nez v8, :cond_14

    const/high16 v8, 0x3f800000    # 1.0f

    goto :goto_d

    :cond_14
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    int-to-float v8, v8

    const/high16 v28, 0x42c80000    # 100.0f

    div-float v8, v8, v28

    :goto_d
    const/4 v13, 0x0

    :goto_e
    move-object/from16 v29, v4

    const/4 v4, 0x3

    if-ge v13, v4, :cond_17

    invoke-virtual {v6, v13}, Landroid/hardware/camera2/params/TonemapCurve;->getPointCount(I)I

    move-result v4

    move-object/from16 v30, v10

    mul-int/lit8 v10, v4, 0x2

    new-array v10, v10, [F

    move/from16 v31, v15

    const/4 v15, 0x0

    invoke-virtual {v6, v13, v10, v15}, Landroid/hardware/camera2/params/TonemapCurve;->copyColorCurve(I[FI)V

    const/4 v15, 0x0

    const/16 v32, 0x0

    :goto_f
    move-object/from16 v33, v6

    const/16 v6, 0x400

    if-ge v15, v6, :cond_16

    int-to-float v6, v15

    const v34, 0x447fc000    # 1023.0f

    div-float v6, v6, v34

    mul-float/2addr v6, v8

    move/from16 v34, v8

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v8, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    move/from16 v8, v32

    :goto_10
    move/from16 v32, v0

    add-int/lit8 v0, v4, -0x2

    if-ge v8, v0, :cond_15

    add-int/lit8 v0, v8, 0x1

    mul-int/lit8 v35, v0, 0x2

    aget v35, v10, v35

    cmpg-float v35, v35, v6

    if-gez v35, :cond_15

    move v8, v0

    move/from16 v0, v32

    goto :goto_10

    :cond_15
    mul-int/lit8 v0, v8, 0x2

    aget v35, v10, v0

    add-int/lit8 v36, v8, 0x1

    const/16 v23, 0x2

    mul-int/lit8 v36, v36, 0x2

    aget v37, v10, v36

    sub-float v6, v6, v35

    move/from16 v38, v4

    const v4, 0x322bcc77    # 1.0E-8f

    move/from16 v39, v8

    sub-float v8, v37, v35

    invoke-static {v4, v8}, Ljava/lang/Math;->max(FF)F

    move-result v4

    div-float/2addr v6, v4

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    const/4 v8, 0x0

    invoke-static {v8, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    mul-int/lit16 v8, v13, 0x400

    add-int/2addr v8, v15

    const/16 v22, 0x1

    add-int/lit8 v0, v0, 0x1

    aget v0, v10, v0

    sub-float v35, v4, v6

    mul-float v0, v0, v35

    add-int/lit8 v36, v36, 0x1

    aget v4, v10, v36

    mul-float/2addr v4, v6

    add-float/2addr v0, v4

    aput v0, v14, v8

    add-int/lit8 v15, v15, 0x1

    move/from16 v0, v32

    move-object/from16 v6, v33

    move/from16 v8, v34

    move/from16 v4, v38

    move/from16 v32, v39

    goto :goto_f

    :cond_16
    move/from16 v32, v0

    move/from16 v34, v8

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v4, v29

    move-object/from16 v10, v30

    move/from16 v15, v31

    move-object/from16 v6, v33

    goto/16 :goto_e

    :cond_17
    move/from16 v32, v0

    move-object/from16 v30, v10

    move/from16 v31, v15

    invoke-static {}, Lcom/codex/leicaapp/SoftwareRaw;->diagnosticDirectory()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1b

    mul-int/lit8 v0, v2, 0x4

    add-int/lit8 v0, v0, 0x7c

    add-int/lit16 v0, v0, 0x3000

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v4, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    iget v4, v11, Lcom/codex/leicaapp/SoftwareRaw$Frame;->width:I

    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    iget v6, v11, Lcom/codex/leicaapp/SoftwareRaw$Frame;->height:I

    invoke-virtual {v4, v6}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {v9}, Landroid/hardware/camera2/params/LensShadingMap;->getColumnCount()I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {v9}, Landroid/hardware/camera2/params/LensShadingMap;->getRowCount()I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/4 v4, 0x0

    :goto_11
    const/16 v6, 0x1a

    if-ge v4, v6, :cond_18

    aget v8, v7, v4

    invoke-virtual {v0, v8}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    add-int/lit8 v4, v4, 0x1

    goto :goto_11

    :cond_18
    const/4 v4, 0x0

    :goto_12
    if-ge v4, v2, :cond_19

    aget v6, v12, v4

    invoke-virtual {v0, v6}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    add-int/lit8 v4, v4, 0x1

    goto :goto_12

    :cond_19
    const/4 v2, 0x0

    :goto_13
    const/16 v4, 0xc00

    if-ge v2, v4, :cond_1a

    aget v6, v14, v2

    invoke-virtual {v0, v6}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    :cond_1a
    const-string v2, "burst-calibration.bin"

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-static {v2, v0}, Lcom/codex/leicaapp/SoftwareRaw;->diagnostic(Ljava/lang/String;[B)V

    :cond_1b
    iget v0, v11, Lcom/codex/leicaapp/SoftwareRaw$Frame;->width:I

    iget v2, v11, Lcom/codex/leicaapp/SoftwareRaw$Frame;->height:I

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    if-eqz p2, :cond_1c

    sget-object v6, Landroid/graphics/ColorSpace$Named;->DISPLAY_P3:Landroid/graphics/ColorSpace$Named;

    goto :goto_14

    :cond_1c
    sget-object v6, Landroid/graphics/ColorSpace$Named;->SRGB:Landroid/graphics/ColorSpace$Named;

    :goto_14
    invoke-static {v6}, Landroid/graphics/ColorSpace;->get(Landroid/graphics/ColorSpace$Named;)Landroid/graphics/ColorSpace;

    move-result-object v6

    const/4 v8, 0x1

    invoke-static {v0, v2, v4, v8, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;ZLandroid/graphics/ColorSpace;)Landroid/graphics/Bitmap;

    move-result-object v15

    :try_start_8
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_ACTIVE_ARRAY_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v3, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Rect;

    sget-object v2, Landroid/hardware/camera2/CaptureResult;->SCALER_CROP_REGION:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v5, v2}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Rect;

    if-eqz v0, :cond_25

    if-eqz v2, :cond_25

    sget-object v4, Landroid/hardware/camera2/CaptureResult;->CONTROL_ZOOM_RATIO:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v5, v4}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    if-eqz v4, :cond_1d

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    goto :goto_15

    :cond_1d
    const/high16 v4, 0x3f800000    # 1.0f

    :goto_15
    nop

    nop

    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x23

    if-lt v6, v8, :cond_1e

    iget-object v6, v11, Lcom/codex/leicaapp/SoftwareRaw$Frame;->state:Lcom/codex/leicaapp/SoftwareRaw$State;

    iget-boolean v6, v6, Lcom/codex/leicaapp/SoftwareRaw$State;->forced:Z

    if-nez v6, :cond_1e

    new-instance v6, Landroid/hardware/camera2/CaptureResult$Key;

    const-string v8, "android.logicalMultiCamera.activePhysicalSensorCropRegion"

    const-class v10, Landroid/graphics/Rect;

    invoke-direct {v6, v8, v10}, Landroid/hardware/camera2/CaptureResult$Key;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    invoke-virtual {v1, v6}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/Rect;

    move-object/from16 v19, v6

    goto :goto_16

    :cond_1e
    const/16 v19, 0x0

    :goto_16
    if-eqz v19, :cond_1f

    move-object/from16 v25, v7

    move-object/from16 v2, v19

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v19, 0x3f800000    # 1.0f

    goto/16 :goto_18

    :cond_1f
    if-eq v5, v1, :cond_21

    iget-object v5, v11, Lcom/codex/leicaapp/SoftwareRaw$Frame;->state:Lcom/codex/leicaapp/SoftwareRaw$State;

    iget-boolean v5, v5, Lcom/codex/leicaapp/SoftwareRaw$State;->forced:Z

    if-nez v5, :cond_21

    invoke-static {}, Lcom/codex/leicaapp/SoftwareRaw;->manager()Landroid/hardware/camera2/CameraManager;

    move-result-object v5

    iget-object v6, v11, Lcom/codex/leicaapp/SoftwareRaw$Frame;->state:Lcom/codex/leicaapp/SoftwareRaw$State;

    iget-object v6, v6, Lcom/codex/leicaapp/SoftwareRaw$State;->id:Ljava/lang/String;

    invoke-virtual {v5, v6}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v5

    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_ACTIVE_ARRAY_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v5, v6}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/Rect;

    sget-object v8, Landroid/hardware/camera2/CaptureResult;->SCALER_CROP_REGION:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v1, v8}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/graphics/Rect;

    sget-object v10, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_PHYSICAL_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v3, v10}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/util/SizeF;

    sget-object v13, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_PHYSICAL_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v5, v13}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/util/SizeF;

    move/from16 v19, v4

    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->LENS_INFO_AVAILABLE_FOCAL_LENGTHS:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v3, v4}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [F

    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->LENS_INFO_AVAILABLE_FOCAL_LENGTHS:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v5, v4}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [F

    sget-object v5, Landroid/hardware/camera2/CaptureResult;->CONTROL_ZOOM_RATIO:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v1, v5}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Float;

    if-eqz v6, :cond_20

    if-eqz v8, :cond_20

    if-eqz v10, :cond_20

    if-eqz v13, :cond_20

    if-eqz v3, :cond_20

    if-eqz v4, :cond_20

    move-object/from16 v25, v7

    array-length v7, v3

    if-lez v7, :cond_22

    array-length v7, v4

    if-lez v7, :cond_22

    if-eqz v5, :cond_22

    const/4 v7, 0x0

    aget v3, v3, v7

    invoke-virtual {v10}, Landroid/util/SizeF;->getWidth()F

    move-result v10

    div-float/2addr v3, v10

    aget v4, v4, v7

    invoke-virtual {v13}, Landroid/util/SizeF;->getWidth()F

    move-result v7

    div-float/2addr v4, v7

    div-float/2addr v3, v4

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v4, v7

    invoke-virtual {v8}, Landroid/graphics/Rect;->width()I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v7, v6

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    invoke-static {v4, v7, v5, v3}, Lcom/codex/leicaapp/RawCrop;->teleCorrection(FFFF)F

    move-result v3

    goto :goto_18

    :cond_20
    move-object/from16 v25, v7

    goto :goto_17

    :cond_21
    move/from16 v19, v4

    move-object/from16 v25, v7

    :cond_22
    :goto_17
    const/high16 v3, 0x3f800000    # 1.0f

    :goto_18
    const/4 v4, 0x4

    new-array v5, v4, [F

    iget v4, v0, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    const/4 v6, 0x0

    aput v4, v5, v6

    iget v4, v0, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    const/4 v6, 0x1

    aput v4, v5, v6

    iget v4, v0, Landroid/graphics/Rect;->right:I

    int-to-float v4, v4

    const/4 v6, 0x2

    aput v4, v5, v6

    iget v4, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v4, v4

    const/4 v6, 0x3

    aput v4, v5, v6

    const/4 v4, 0x4

    new-array v6, v4, [F

    iget v7, v2, Landroid/graphics/Rect;->left:I

    int-to-float v7, v7

    const/4 v8, 0x0

    aput v7, v6, v8

    iget v7, v2, Landroid/graphics/Rect;->top:I

    int-to-float v7, v7

    const/4 v10, 0x1

    aput v7, v6, v10

    iget v7, v2, Landroid/graphics/Rect;->right:I

    int-to-float v7, v7

    const/4 v10, 0x2

    aput v7, v6, v10

    iget v7, v2, Landroid/graphics/Rect;->bottom:I

    int-to-float v7, v7

    const/4 v13, 0x3

    aput v7, v6, v13

    div-float v7, v3, v19

    iget v4, v11, Lcom/codex/leicaapp/SoftwareRaw$Frame;->width:I

    iget v10, v11, Lcom/codex/leicaapp/SoftwareRaw$Frame;->height:I

    move/from16 v24, v8

    move-object/from16 v20, v25

    const/4 v13, 0x2

    const/16 v23, 0x0

    move v8, v4

    move-object v4, v9

    move v9, v10

    move-object/from16 v40, v30

    const/16 v21, 0x3

    move/from16 v10, v32

    move-object/from16 v41, v11

    move/from16 v11, v31

    invoke-static/range {v5 .. v11}, Lcom/codex/leicaapp/RawCrop;->map([F[FFIIII)[F

    move-result-object v5

    new-instance v11, Landroid/graphics/RectF;

    aget v6, v5, v24

    const/4 v7, 0x1

    aget v8, v5, v7

    aget v7, v5, v13

    aget v9, v5, v21

    invoke-direct {v11, v6, v8, v7, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    const-string v6, "LeicaRaw"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "RAW geometry sensor="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move-object/from16 v10, v29

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " logicalZoom="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sget-object v8, Landroid/hardware/camera2/CaptureResult;->CONTROL_ZOOM_RATIO:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v1, v8}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, " reported="

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, " opticalCorrection="

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, " mapped="

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v3, v3, v1

    if-nez v3, :cond_23

    move-object/from16 v21, v5

    move-object/from16 v19, v10

    move-object v3, v11

    move-object/from16 v0, v41

    goto :goto_19

    :cond_23
    const/4 v1, 0x4

    new-array v5, v1, [F

    iget v3, v0, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    aput v3, v5, v24

    iget v3, v0, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    const/4 v6, 0x1

    aput v3, v5, v6

    iget v3, v0, Landroid/graphics/Rect;->right:I

    int-to-float v3, v3

    aput v3, v5, v13

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    aput v0, v5, v21

    new-array v6, v1, [F

    iget v0, v2, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    aput v0, v6, v24

    iget v0, v2, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    const/4 v1, 0x1

    aput v0, v6, v1

    iget v0, v2, Landroid/graphics/Rect;->right:I

    int-to-float v0, v0

    aput v0, v6, v13

    iget v0, v2, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    aput v0, v6, v21

    const/high16 v0, 0x3f800000    # 1.0f

    div-float v7, v0, v19

    move-object/from16 v0, v41

    iget v8, v0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->width:I

    iget v9, v0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->height:I

    move-object/from16 v19, v10

    move/from16 v10, v32

    move-object v3, v11

    move/from16 v11, v31

    invoke-static/range {v5 .. v11}, Lcom/codex/leicaapp/RawCrop;->map([F[FFIIII)[F

    move-result-object v5

    move-object/from16 v21, v5

    :goto_19
    iget-object v2, v0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->raw:[B

    iget v5, v0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->width:I

    iget v0, v0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->height:I

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {v4}, Landroid/hardware/camera2/params/LensShadingMap;->getColumnCount()I

    move-result v8

    invoke-virtual {v4}, Landroid/hardware/camera2/params/LensShadingMap;->getRowCount()I

    move-result v9

    move-object v1, v15

    move-object/from16 v18, v26

    move-object v11, v3

    move v3, v5

    move-object/from16 v10, v19

    move/from16 v7, v23

    move v4, v0

    move v5, v6

    move-object/from16 v6, v20

    move v0, v7

    move-object v7, v12

    move-object v12, v10

    move-object v10, v14

    move-object v14, v11

    move/from16 v11, p2

    move-object/from16 v42, v12

    move-object/from16 v12, p1

    move-object/from16 v43, v27

    move-object/from16 v13, v21

    invoke-static/range {v1 .. v13}, Lcom/codex/leicaapp/SoftwareRaw;->render(Landroid/graphics/Bitmap;[BIII[F[FII[FZLandroid/graphics/Bitmap;[F)Z

    move-result v1

    if-eqz v1, :cond_24

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {v15}, Landroid/graphics/Bitmap;->getColorSpace()Landroid/graphics/ColorSpace;

    move-result-object v2

    move/from16 v4, v31

    move/from16 v3, v32

    const/4 v5, 0x1

    invoke-static {v3, v4, v1, v5, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;ZLandroid/graphics/ColorSpace;)Landroid/graphics/Bitmap;

    move-result-object v1

    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    new-instance v5, Landroid/graphics/RectF;

    int-to-float v6, v3

    int-to-float v7, v4

    invoke-direct {v5, v0, v0, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v0, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {v2, v14, v5, v0}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v5, Landroid/graphics/Paint;

    const/4 v6, 0x2

    invoke-direct {v5, v6}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v0, v15, v2, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    const-string v0, "LeicaRaw"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "developed timestamp="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v5, v43

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " sensor="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v5, v42

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " black="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static/range {v18 .. v18}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " gains="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v8, v40

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " crop="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " tone=same-frame+JPEG-overlap "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static/range {v21 .. v21}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " ms="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    sub-long v5, v5, v16

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " output="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    nop

    invoke-virtual {v15}, Landroid/graphics/Bitmap;->recycle()V

    return-object v1

    :cond_24
    :try_start_9
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Native RAW development failed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_25
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Missing RAW crop geometry"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    :catchall_3
    move-exception v0

    invoke-virtual {v15}, Landroid/graphics/Bitmap;->recycle()V

    throw v0

    :cond_26
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Missing same-frame tone curve"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_27
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Missing sensor noise profile"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_28
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Incomplete same-frame RAW calibration"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_29
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Unsupported Bayer layout"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2a
    move-object v5, v13

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "No RAW for timestamp="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_4
    move-exception v0

    :try_start_a
    monitor-exit v5
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    throw v0

    :cond_2b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Missing still timestamp"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static diagnostic(Ljava/lang/String;[B)V
    .registers 5

    invoke-static {}, Lcom/codex/leicaapp/SoftwareRaw;->diagnosticDirectory()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    new-instance v1, Ljava/io/FileOutputStream;

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {v1, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p0

    const-string p1, "LeicaRaw"

    const-string v0, "RAW diagnostic write failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1
    return-void
.end method

.method private static diagnosticDirectory()Ljava/io/File;
    .registers 5

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    const-string v3, "raw-check.enabled"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v2, :cond_0

    move-object v0, v1

    :cond_0
    return-object v0

    :catch_0
    move-exception v1

    return-object v0
.end method

.method public static displayZoom(Landroid/hardware/camera2/CaptureResult;F)F
    .registers 5

    invoke-static {}, Lorg/haotian/palette/ProMode;->isActive()Z

    move-result v0

    if-eqz v0, :cond_0

    return p1

    :cond_0
    sget-object v0, Lcom/codex/leicaapp/SoftwareRaw;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    instance-of v1, p0, Landroid/hardware/camera2/TotalCaptureResult;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/codex/leicaapp/SoftwareRaw;->requestZooms:Ljava/util/Map;

    move-object v2, p0

    check-cast v2, Landroid/hardware/camera2/TotalCaptureResult;

    invoke-virtual {v2}, Landroid/hardware/camera2/TotalCaptureResult;->getRequest()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result p0

    monitor-exit v0

    return p0

    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_2

    const/4 p0, 0x0

    goto :goto_0

    :cond_2
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->CONTROL_ZOOM_RATIO:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p0, v0}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    :goto_0
    if-nez p0, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p1

    :goto_1
    return p1

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static native fuse([[B[[FII)[B
.end method

.method public static imageMetadata(Landroid/hardware/camera2/CaptureResult;)Landroid/hardware/camera2/CaptureResult;
    .registers 6

    invoke-static {}, Lorg/haotian/palette/ProMode;->renderingProfessional()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    instance-of v0, p0, Landroid/hardware/camera2/TotalCaptureResult;

    if-eqz v0, :cond_5

    move-object v0, p0

    check-cast v0, Landroid/hardware/camera2/TotalCaptureResult;

    invoke-virtual {v0}, Landroid/hardware/camera2/TotalCaptureResult;->getPhysicalCameraTotalResults()Ljava/util/Map;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v1}, Lcom/codex/leicaapp/SoftwareRaw;->displayZoom(Landroid/hardware/camera2/CaptureResult;F)F

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_3

    sget-object v1, Lcom/codex/leicaapp/SoftwareRaw;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    sget-object v2, Lcom/codex/leicaapp/SoftwareRaw;->teleSensors:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_1

    invoke-interface {v0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CaptureResult;

    monitor-exit v1

    return-object p0

    :cond_2
    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_3
    :goto_0
    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_4

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CaptureResult;

    return-object p0

    :cond_4
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->LOGICAL_MULTI_CAMERA_ACTIVE_PHYSICAL_ID:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p0, v0}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/codex/leicaapp/SoftwareRaw;->physicalResult(Landroid/hardware/camera2/CaptureResult;Ljava/lang/String;)Landroid/hardware/camera2/CaptureResult;

    move-result-object p0

    return-object p0

    :cond_5
    return-object p0
.end method

.method static synthetic lambda$createSession$0(Lcom/codex/leicaapp/SoftwareRaw$State;Landroid/media/ImageReader;)V
    .registers 10

    :try_start_0
    invoke-virtual {p1}, Landroid/media/ImageReader;->acquireNextImage()Landroid/media/Image;

    move-result-object p1

    if-nez p1, :cond_1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/media/Image;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :cond_1
    :try_start_1
    new-instance v0, Lcom/codex/leicaapp/SoftwareRaw$Frame;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/codex/leicaapp/SoftwareRaw$Frame;-><init>(Lcom/codex/leicaapp/SoftwareRaw$1;)V

    iput-object p0, v0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->state:Lcom/codex/leicaapp/SoftwareRaw$State;

    invoke-virtual {p1}, Landroid/media/Image;->getTimestamp()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->timestamp:J

    invoke-virtual {p1}, Landroid/media/Image;->getWidth()I

    move-result v1

    iput v1, v0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->width:I

    invoke-virtual {p1}, Landroid/media/Image;->getHeight()I

    move-result v1

    iput v1, v0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->height:I

    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v4

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v1

    const/4 v5, 0x2

    if-ne v1, v5, :cond_4

    iget v1, v0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->width:I

    iget v6, v0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->height:I

    mul-int/2addr v1, v6

    mul-int/2addr v1, v5

    new-array v1, v1, [B

    iput-object v1, v0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->raw:[B

    :goto_0
    iget v1, v0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->height:I

    if-ge v2, v1, :cond_2

    mul-int v1, v2, v4

    invoke-virtual {v3, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v1, v0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->raw:[B

    iget v6, v0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->width:I

    mul-int/2addr v6, v2

    mul-int/2addr v6, v5

    iget v7, v0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->width:I

    mul-int/2addr v7, v5

    invoke-virtual {v3, v1, v6, v7}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    sget-object v1, Lcom/codex/leicaapp/SoftwareRaw;->LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    sget-object v2, Lcom/codex/leicaapp/SoftwareRaw;->frames:Ljava/util/LinkedHashMap;

    iget-wide v3, v0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->timestamp:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    sget-object v2, Lcom/codex/leicaapp/SoftwareRaw;->frames:Ljava/util/LinkedHashMap;

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->size()I

    move-result v3

    const/4 v4, 0x6

    if-le v3, v4, :cond_3

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_3
    sget-object v2, Lcom/codex/leicaapp/SoftwareRaw;->LOCK:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    const-string v1, "LeicaRaw"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "received timestamp="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, v0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->timestamp:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " camera="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object p0, p0, Lcom/codex/leicaapp/SoftwareRaw$State;->id:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v2, v0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->width:I

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "x"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v0, v0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->height:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz p1, :cond_6

    :try_start_4
    invoke-virtual {p1}, Landroid/media/Image;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_3

    :catchall_0
    move-exception p0

    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw p0

    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RAW16 pixel stride="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catchall_1
    move-exception p0

    if-eqz p1, :cond_5

    :try_start_7
    invoke-virtual {p1}, Landroid/media/Image;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception p1

    :try_start_8
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_2
    throw p0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    :catch_0
    move-exception p0

    const-string p1, "LeicaRaw"

    const-string v0, "RAW receive failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_6
    :goto_3
    return-void
.end method

.method static synthetic lambda$createSession$1(Landroid/hardware/camera2/CameraDevice;Landroid/hardware/camera2/params/SessionConfiguration;)V
    .registers 3

    :try_start_0
    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraDevice;->createCaptureSession(Landroid/hardware/camera2/params/SessionConfiguration;)V
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string p1, "LeicaRaw"

    const-string v0, "JPEG fallback failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method static synthetic lambda$observe$3(Ljava/lang/String;Lcom/codex/leicaapp/SoftwareRaw$State;)V
    .registers 5

    const-string v0, "LeicaRaw"

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "switch forced tele="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p1, Lcom/codex/leicaapp/SoftwareRaw$State;->camera:Landroid/hardware/camera2/CameraDevice;

    iget-object p1, p1, Lcom/codex/leicaapp/SoftwareRaw$State;->original:Landroid/hardware/camera2/params/SessionConfiguration;

    invoke-static {v1, p1, p0}, Lcom/codex/leicaapp/SoftwareRaw;->createSession(Landroid/hardware/camera2/CameraDevice;Landroid/hardware/camera2/params/SessionConfiguration;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string p1, "Forced tele session failed"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method static synthetic lambda$observe$4(Ljava/lang/String;Lcom/codex/leicaapp/SoftwareRaw$State;)V
    .registers 5

    const-string v0, "LeicaRaw"

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "rebind RAW physical sensor="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p1, Lcom/codex/leicaapp/SoftwareRaw$State;->camera:Landroid/hardware/camera2/CameraDevice;

    iget-object p1, p1, Lcom/codex/leicaapp/SoftwareRaw$State;->original:Landroid/hardware/camera2/params/SessionConfiguration;

    invoke-static {v1, p1, p0}, Lcom/codex/leicaapp/SoftwareRaw;->createSession(Landroid/hardware/camera2/CameraDevice;Landroid/hardware/camera2/params/SessionConfiguration;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string p1, "RAW lens rebind failed"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method static synthetic lambda$release$2(Lcom/codex/leicaapp/SoftwareRaw$State;Lcom/codex/leicaapp/SoftwareRaw$Frame;)Z
    .registers 2

    iget-object p1, p1, Lcom/codex/leicaapp/SoftwareRaw$Frame;->state:Lcom/codex/leicaapp/SoftwareRaw$State;

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic lambda$remember$5(Lcom/codex/leicaapp/SoftwareRaw$Burst;)Z
    .registers 7

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/codex/leicaapp/SoftwareRaw$Burst;->deadline:J

    const-wide/16 v4, 0x7d0

    add-long/2addr v2, v4

    cmp-long p0, v0, v2

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic lambda$remember$6(Lcom/codex/leicaapp/SoftwareRaw$Burst;Landroid/hardware/camera2/TotalCaptureResult;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/codex/leicaapp/SoftwareRaw;->supplement(Lcom/codex/leicaapp/SoftwareRaw$Burst;Landroid/hardware/camera2/TotalCaptureResult;)V

    return-void
.end method

.method private static levels(Landroid/hardware/camera2/CaptureResult;Landroid/hardware/camera2/CameraCharacteristics;)[F
    .registers 10

    sget-object v0, Landroid/hardware/camera2/CaptureResult;->SENSOR_DYNAMIC_BLACK_LEVEL:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p0, v0}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x4

    if-nez v0, :cond_2

    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_BLACK_LEVEL_PATTERN:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/params/BlackLevelPattern;

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    new-array v4, v3, [F

    move v5, v2

    :goto_0
    if-ge v5, v3, :cond_1

    rem-int/lit8 v6, v5, 0x2

    div-int/lit8 v7, v5, 0x2

    invoke-virtual {v0, v6, v7}, Landroid/hardware/camera2/params/BlackLevelPattern;->getOffsetForIndex(II)I

    move-result v6

    int-to-float v6, v6

    aput v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    move-object v0, v4

    :cond_2
    sget-object v4, Landroid/hardware/camera2/CaptureResult;->SENSOR_DYNAMIC_WHITE_LEVEL:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p0, v4}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    if-nez v4, :cond_3

    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_WHITE_LEVEL:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v4}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p1

    move-object v4, p1

    check-cast v4, Ljava/lang/Integer;

    :cond_3
    sget-object p1, Landroid/hardware/camera2/CaptureResult;->SENSOR_EXPOSURE_TIME:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    sget-object v5, Landroid/hardware/camera2/CaptureResult;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p0, v5}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    sget-object v6, Landroid/hardware/camera2/CaptureResult;->SENSOR_NOISE_PROFILE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p0, v6}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroid/util/Pair;

    if-eqz v4, :cond_6

    if-eqz p1, :cond_6

    if-eqz v5, :cond_6

    if-eqz p0, :cond_6

    array-length v6, p0

    if-ge v6, v3, :cond_4

    goto :goto_2

    :cond_4
    const/16 v1, 0xe

    new-array v1, v1, [F

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    int-to-float v4, v4

    aput v4, v1, v2

    const/4 v4, 0x1

    invoke-static {v0, v2, v1, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-virtual {p1}, Ljava/lang/Long;->doubleValue()D

    move-result-wide v6

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result p1

    int-to-double v4, p1

    mul-double/2addr v6, v4

    const-wide v4, 0x41cdcd6500000000L    # 1.0E9

    div-double/2addr v6, v4

    double-to-float p1, v6

    const/4 v0, 0x5

    aput p1, v1, v0

    nop

    :goto_1
    if-ge v2, v3, :cond_5

    mul-int/lit8 p1, v2, 0x2

    add-int/lit8 v0, p1, 0x6

    aget-object v4, p0, v2

    iget-object v4, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Double;

    invoke-virtual {v4}, Ljava/lang/Double;->floatValue()F

    move-result v4

    aput v4, v1, v0

    add-int/lit8 p1, p1, 0x7

    aget-object v0, p0, v2

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->floatValue()F

    move-result v0

    aput v0, v1, p1

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_5
    return-object v1

    :cond_6
    :goto_2
    return-object v1
.end method

.method private static manager()Landroid/hardware/camera2/CameraManager;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "android.app.ActivityThread"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "currentApplication"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    const-string v1, "camera"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CameraManager;

    return-object v0
.end method

.method private static merge(Lcom/codex/leicaapp/SoftwareRaw$Frame;Landroid/hardware/camera2/CaptureResult;Landroid/hardware/camera2/CameraCharacteristics;Ljava/lang/String;)[B
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    sget-object v0, Lcom/codex/leicaapp/SoftwareRaw;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/codex/leicaapp/SoftwareRaw;->bursts:Ljava/util/Map;

    iget-wide v2, p0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->timestamp:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/codex/leicaapp/SoftwareRaw$Burst;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    if-nez v2, :cond_0

    iget-object p0, p0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->raw:[B

    return-object p0

    :cond_0
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    :try_start_1
    invoke-static {p1, p2}, Lcom/codex/leicaapp/SoftwareRaw;->levels(Landroid/hardware/camera2/CaptureResult;Landroid/hardware/camera2/CameraCharacteristics;)[F

    move-result-object p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->raw:[B
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    monitor-enter v0

    :try_start_2
    iget-wide p2, p0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->timestamp:J

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0

    return-object p1

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    :cond_1
    :try_start_3
    iget-object v1, p0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->raw:[B

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v4, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    monitor-enter v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    :goto_0
    :try_start_4
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iget-wide v7, v2, Lcom/codex/leicaapp/SoftwareRaw$Burst;->deadline:J

    cmp-long v1, v5, v7

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-gez v1, :cond_7

    iget-boolean v1, v2, Lcom/codex/leicaapp/SoftwareRaw$Burst;->done:Z

    if-nez v1, :cond_3

    iget v1, v2, Lcom/codex/leicaapp/SoftwareRaw$Burst;->completed:I

    iget v7, v2, Lcom/codex/leicaapp/SoftwareRaw$Burst;->expected:I

    if-lt v1, v7, :cond_2

    goto :goto_1

    :cond_2
    move v1, v6

    goto :goto_2

    :cond_3
    :goto_1
    move v1, v5

    :goto_2
    iget-object v7, v2, Lcom/codex/leicaapp/SoftwareRaw$Burst;->metadata:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_4
    :goto_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/hardware/camera2/TotalCaptureResult;

    sget-object v9, Lcom/codex/leicaapp/SoftwareRaw;->frames:Ljava/util/LinkedHashMap;

    sget-object v10, Landroid/hardware/camera2/CaptureResult;->SENSOR_TIMESTAMP:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v8, v10}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4

    move v1, v6

    goto :goto_3

    :cond_5
    if-eqz v1, :cond_6

    goto :goto_4

    :cond_6
    sget-object v1, Lcom/codex/leicaapp/SoftwareRaw;->LOCK:Ljava/lang/Object;

    iget-wide v5, v2, Lcom/codex/leicaapp/SoftwareRaw$Burst;->deadline:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    sub-long/2addr v5, v7

    const-wide/16 v7, 0x1

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    invoke-virtual {v1, v5, v6}, Ljava/lang/Object;->wait(J)V

    goto :goto_0

    :cond_7
    :goto_4
    iget-object v1, v2, Lcom/codex/leicaapp/SoftwareRaw$Burst;->metadata:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_8
    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/hardware/camera2/TotalCaptureResult;

    sget-object v8, Landroid/hardware/camera2/CaptureResult;->SENSOR_TIMESTAMP:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v7, v8}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Long;

    sget-object v9, Lcom/codex/leicaapp/SoftwareRaw;->frames:Ljava/util/LinkedHashMap;

    invoke-virtual {v9, v8}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/codex/leicaapp/SoftwareRaw$Frame;

    if-eqz v8, :cond_8

    iget-object v9, v8, Lcom/codex/leicaapp/SoftwareRaw$Frame;->state:Lcom/codex/leicaapp/SoftwareRaw$State;

    iget-object v10, p0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->state:Lcom/codex/leicaapp/SoftwareRaw$State;

    if-ne v9, v10, :cond_8

    iget v9, v8, Lcom/codex/leicaapp/SoftwareRaw$Frame;->width:I

    iget v10, p0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->width:I

    if-ne v9, v10, :cond_8

    iget v9, v8, Lcom/codex/leicaapp/SoftwareRaw$Frame;->height:I

    iget v10, p0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->height:I

    if-ne v9, v10, :cond_8

    iget-object v9, p0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->state:Lcom/codex/leicaapp/SoftwareRaw$State;

    iget-boolean v9, v9, Lcom/codex/leicaapp/SoftwareRaw$State;->forced:Z

    if-eqz v9, :cond_9

    invoke-virtual {v7}, Landroid/hardware/camera2/TotalCaptureResult;->getPhysicalCameraTotalResults()Ljava/util/Map;

    move-result-object v9

    invoke-interface {v9, p3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_8

    goto :goto_6

    :cond_9
    sget-object v9, Landroid/hardware/camera2/CaptureResult;->LOGICAL_MULTI_CAMERA_ACTIVE_PHYSICAL_ID:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v7, v9}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v9

    invoke-static {p3, v9}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_a

    goto :goto_5

    :cond_a
    :goto_6
    invoke-static {v7, p3}, Lcom/codex/leicaapp/SoftwareRaw;->physicalResult(Landroid/hardware/camera2/CaptureResult;Ljava/lang/String;)Landroid/hardware/camera2/CaptureResult;

    move-result-object v7

    invoke-static {v7, p2}, Lcom/codex/leicaapp/SoftwareRaw;->levels(Landroid/hardware/camera2/CaptureResult;Landroid/hardware/camera2/CameraCharacteristics;)[F

    move-result-object v7

    if-eqz v7, :cond_8

    const/4 v9, 0x5

    aget v10, v7, v9

    aget v9, p1, v9

    div-float/2addr v10, v9

    const/high16 v9, 0x3f800000    # 1.0f

    sub-float/2addr v10, v9

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v9

    const v10, 0x3d4ccccd    # 0.05f

    cmpl-float v9, v9, v10

    if-lez v9, :cond_b

    goto :goto_5

    :cond_b
    iget-object v8, v8, Lcom/codex/leicaapp/SoftwareRaw$Frame;->raw:[B

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_c
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :try_start_5
    const-string p1, "LeicaRaw"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "burst paired anchor="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-wide v0, p0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->timestamp:J

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " frames="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "/"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget p3, v2, Lcom/codex/leicaapp/SoftwareRaw$Burst;->expected:I

    add-int/2addr p3, v5

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ne p1, v5, :cond_d

    iget-object p1, p0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->raw:[B
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    sget-object p2, Lcom/codex/leicaapp/SoftwareRaw;->LOCK:Ljava/lang/Object;

    monitor-enter p2

    :try_start_6
    sget-object p3, Lcom/codex/leicaapp/SoftwareRaw;->bursts:Ljava/util/Map;

    iget-wide v0, p0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->timestamp:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-interface {p3, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit p2

    return-object p1

    :catchall_1
    move-exception p0

    monitor-exit p2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    throw p0

    :cond_d
    :try_start_7
    new-array p1, v6, [[B

    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[B

    new-array p2, v6, [[F

    invoke-virtual {v4, p2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [[F

    iget p3, p0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->width:I

    iget v0, p0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->height:I

    invoke-static {p1, p2, p3, v0}, Lcom/codex/leicaapp/SoftwareRaw;->fuse([[B[[FII)[B

    move-result-object p1

    if-eqz p1, :cond_e

    const-string p2, "burst-anchor.raw"

    iget-object p3, p0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->raw:[B

    invoke-static {p2, p3}, Lcom/codex/leicaapp/SoftwareRaw;->diagnostic(Ljava/lang/String;[B)V

    const-string p2, "burst-fused.raw"

    invoke-static {p2, p1}, Lcom/codex/leicaapp/SoftwareRaw;->diagnostic(Ljava/lang/String;[B)V

    :cond_e
    if-nez p1, :cond_f

    iget-object p1, p0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->raw:[B
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    :cond_f
    sget-object p2, Lcom/codex/leicaapp/SoftwareRaw;->LOCK:Ljava/lang/Object;

    monitor-enter p2

    :try_start_8
    sget-object p3, Lcom/codex/leicaapp/SoftwareRaw;->bursts:Ljava/util/Map;

    iget-wide v0, p0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->timestamp:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-interface {p3, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit p2

    return-object p1

    :catchall_2
    move-exception p0

    monitor-exit p2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    throw p0

    :catchall_3
    move-exception p1

    :try_start_9
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    :try_start_a
    throw p1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    :catchall_4
    move-exception p1

    sget-object p2, Lcom/codex/leicaapp/SoftwareRaw;->LOCK:Ljava/lang/Object;

    monitor-enter p2

    :try_start_b
    sget-object p3, Lcom/codex/leicaapp/SoftwareRaw;->bursts:Ljava/util/Map;

    iget-wide v0, p0, Lcom/codex/leicaapp/SoftwareRaw$Frame;->timestamp:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-interface {p3, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit p2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    throw p1

    :catchall_5
    move-exception p0

    :try_start_c
    monitor-exit p2
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    throw p0

    :catchall_6
    move-exception p0

    :try_start_d
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    throw p0
.end method

.method public static observe(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureResult;)Z
    .registers 18

    invoke-static {}, Lorg/haotian/palette/ProMode;->isActive()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    move-object/from16 v0, p1

    sget-object v1, Lcom/codex/leicaapp/SoftwareRaw;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    sget-object v2, Lcom/codex/leicaapp/SoftwareRaw;->states:Ljava/util/Map;

    invoke-virtual/range {p0 .. p0}, Landroid/hardware/camera2/CameraCaptureSession;->getDevice()Landroid/hardware/camera2/CameraDevice;

    move-result-object v3

    invoke-virtual {v3}, Landroid/hardware/camera2/CameraDevice;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/codex/leicaapp/SoftwareRaw$State;

    const/4 v3, 0x1

    if-nez v2, :cond_1

    monitor-exit v1

    return v3

    :cond_1
    iget-boolean v4, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->ready:Z

    const/4 v5, 0x0

    if-eqz v4, :cond_10

    iget-object v4, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->session:Landroid/hardware/camera2/CameraCaptureSession;

    move-object/from16 v6, p0

    if-eq v4, v6, :cond_2

    goto/16 :goto_6

    :cond_2
    sget-object v4, Lcom/codex/leicaapp/SoftwareRaw;->forcedSensors:Ljava/util/Map;

    iget-object v6, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->id:Ljava/lang/String;

    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    iget-boolean v6, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->forced:Z

    if-eqz v4, :cond_3

    move v7, v3

    goto :goto_0

    :cond_3
    move v7, v5

    :goto_0
    if-eq v6, v7, :cond_4

    iput-boolean v5, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->ready:Z

    iput-boolean v3, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->replacing:Z

    sget-object v0, Lcom/codex/leicaapp/SoftwareRaw;->handler:Landroid/os/Handler;

    new-instance v3, Lcom/codex/leicaapp/SoftwareRaw$$ExternalSyntheticLambda3;

    invoke-direct {v3, v4, v2}, Lcom/codex/leicaapp/SoftwareRaw$$ExternalSyntheticLambda3;-><init>(Ljava/lang/String;Lcom/codex/leicaapp/SoftwareRaw$State;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    monitor-exit v1

    return v5

    :cond_4
    iget-boolean v4, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->forced:Z

    if-eqz v4, :cond_5

    iget-object v4, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->sensor:Ljava/lang/String;

    goto :goto_1

    :cond_5
    sget-object v4, Landroid/hardware/camera2/CaptureResult;->LOGICAL_MULTI_CAMERA_ACTIVE_PHYSICAL_ID:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v0, v4}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    :goto_1
    iput-object v4, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->previewSensor:Ljava/lang/String;

    iget-object v4, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->previewSensor:Ljava/lang/String;

    invoke-static {v0, v4}, Lcom/codex/leicaapp/SoftwareRaw;->physicalResult(Landroid/hardware/camera2/CaptureResult;Ljava/lang/String;)Landroid/hardware/camera2/CaptureResult;

    move-result-object v4

    iput-object v4, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->preview:Landroid/hardware/camera2/CaptureResult;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    iput-wide v6, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->previewAt:J

    sget-object v4, Landroid/hardware/camera2/CaptureResult;->SENSOR_TIMESTAMP:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v0, v4}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    if-eqz v4, :cond_8

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    iget-wide v8, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->lastFrameNs:J

    cmp-long v6, v6, v8

    if-lez v6, :cond_8

    iget-wide v6, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->lastFrameNs:J

    const-wide/16 v8, 0x0

    cmp-long v6, v6, v8

    if-eqz v6, :cond_7

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    iget-wide v10, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->lastFrameNs:J

    sub-long/2addr v6, v10

    const-wide/32 v10, 0x1dcd6500

    cmp-long v6, v6, v10

    if-lez v6, :cond_6

    goto :goto_2

    :cond_6
    iget-wide v6, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->maxFrameGap:J

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    iget-wide v12, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->lastFrameNs:J

    sub-long/2addr v10, v12

    invoke-static {v6, v7, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    iput-wide v6, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->maxFrameGap:J

    goto :goto_3

    :cond_7
    :goto_2
    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    iput-wide v6, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->firstFrameNs:J

    iput v5, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->frameCount:I

    iput-wide v8, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->maxFrameGap:J

    :goto_3
    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    iput-wide v6, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->lastFrameNs:J

    iget v6, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->frameCount:I

    add-int/2addr v6, v3

    iput v6, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->frameCount:I

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    iget-wide v10, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->firstFrameNs:J

    sub-long/2addr v6, v10

    const-wide/32 v10, 0x3b9aca00

    cmp-long v6, v6, v10

    if-ltz v6, :cond_8

    const-string v6, "LeicaRaw"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Preview sensor fps="

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget v10, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->frameCount:I

    sub-int/2addr v10, v3

    int-to-double v10, v10

    const-wide v12, 0x41cdcd6500000000L    # 1.0E9

    mul-double/2addr v10, v12

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    iget-wide v14, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->firstFrameNs:J

    sub-long/2addr v12, v14

    long-to-double v12, v12

    div-double/2addr v10, v12

    invoke-virtual {v7, v10, v11}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v10, " maxGapMs="

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-wide v10, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->maxFrameGap:J

    long-to-double v10, v10

    const-wide v12, 0x412e848000000000L    # 1000000.0

    div-double/2addr v10, v12

    invoke-virtual {v7, v10, v11}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    iput-wide v6, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->firstFrameNs:J

    iput v3, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->frameCount:I

    iput-wide v8, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->maxFrameGap:J

    :cond_8
    iget-boolean v4, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->forced:Z

    if-nez v4, :cond_f

    invoke-static {}, Lcom/codex/leicaapp/RawBurstPolicy;->useIspInput()Z

    move-result v4

    if-eqz v4, :cond_9

    goto :goto_5

    :cond_9
    sget-object v4, Landroid/hardware/camera2/CaptureResult;->LOGICAL_MULTI_CAMERA_ACTIVE_PHYSICAL_ID:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v0, v4}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_a

    monitor-exit v1

    return v3

    :cond_a
    iget-object v4, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->sensor:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_e

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    iget-wide v8, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->configuredAt:J

    sub-long/2addr v6, v8

    const-wide/16 v8, 0x7d0

    cmp-long v4, v6, v8

    if-gez v4, :cond_b

    goto :goto_4

    :cond_b
    iget-object v4, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->pendingSensor:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_c

    iput-object v0, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->pendingSensor:Ljava/lang/String;

    iput v5, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->stable:I

    :cond_c
    iget v4, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->stable:I

    add-int/2addr v4, v3

    iput v4, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->stable:I

    const/16 v6, 0x8

    if-ge v4, v6, :cond_d

    monitor-exit v1

    return v3

    :cond_d
    iput-boolean v5, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->ready:Z

    iput-boolean v3, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->replacing:Z

    sget-object v3, Lcom/codex/leicaapp/SoftwareRaw;->handler:Landroid/os/Handler;

    new-instance v4, Lcom/codex/leicaapp/SoftwareRaw$$ExternalSyntheticLambda4;

    invoke-direct {v4, v0, v2}, Lcom/codex/leicaapp/SoftwareRaw$$ExternalSyntheticLambda4;-><init>(Ljava/lang/String;Lcom/codex/leicaapp/SoftwareRaw$State;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    monitor-exit v1

    return v5

    :cond_e
    :goto_4
    const/4 v0, 0x0

    iput-object v0, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->pendingSensor:Ljava/lang/String;

    iput v5, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->stable:I

    monitor-exit v1

    return v3

    :cond_f
    :goto_5
    monitor-exit v1

    return v3

    :cond_10
    :goto_6
    monitor-exit v1

    return v5

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method private static physicalResult(Landroid/hardware/camera2/CaptureResult;Ljava/lang/String;)Landroid/hardware/camera2/CaptureResult;
    .registers 3

    if-eqz p1, :cond_0

    instance-of v0, p0, Landroid/hardware/camera2/TotalCaptureResult;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Landroid/hardware/camera2/TotalCaptureResult;

    invoke-virtual {v0}, Landroid/hardware/camera2/TotalCaptureResult;->getPhysicalCameraTotalResults()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/camera2/TotalCaptureResult;

    if-eqz p1, :cond_0

    return-object p1

    :cond_0
    return-object p0
.end method

.method public static previewMetadata(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureResult;)Landroid/hardware/camera2/CaptureResult;
    .registers 4

    invoke-static {}, Lorg/haotian/palette/ProMode;->isActive()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p1

    :cond_0
    sget-object v0, Lcom/codex/leicaapp/SoftwareRaw;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/codex/leicaapp/SoftwareRaw;->states:Ljava/util/Map;

    invoke-virtual {p0}, Landroid/hardware/camera2/CameraCaptureSession;->getDevice()Landroid/hardware/camera2/CameraDevice;

    move-result-object p0

    invoke-virtual {p0}, Landroid/hardware/camera2/CameraDevice;->getId()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/codex/leicaapp/SoftwareRaw$State;

    if-eqz p0, :cond_1

    iget-boolean v1, p0, Lcom/codex/leicaapp/SoftwareRaw$State;->forced:Z

    if-eqz v1, :cond_1

    iget-object p0, p0, Lcom/codex/leicaapp/SoftwareRaw$State;->sensor:Ljava/lang/String;

    invoke-static {p1, p0}, Lcom/codex/leicaapp/SoftwareRaw;->physicalResult(Landroid/hardware/camera2/CaptureResult;Ljava/lang/String;)Landroid/hardware/camera2/CaptureResult;

    move-result-object p1

    :cond_1
    monitor-exit v0

    return-object p1

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static release(Lcom/codex/leicaapp/SoftwareRaw$State;)V
    .registers 4

    sget-object v0, Lcom/codex/leicaapp/SoftwareRaw;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_0
    iput-boolean v1, p0, Lcom/codex/leicaapp/SoftwareRaw$State;->ready:Z

    sget-object v1, Lcom/codex/leicaapp/SoftwareRaw;->states:Ljava/util/Map;

    iget-object v2, p0, Lcom/codex/leicaapp/SoftwareRaw$State;->id:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p0, :cond_0

    iget-object v2, p0, Lcom/codex/leicaapp/SoftwareRaw$State;->id:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    sget-object v1, Lcom/codex/leicaapp/SoftwareRaw;->frames:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    new-instance v2, Lcom/codex/leicaapp/SoftwareRaw$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/codex/leicaapp/SoftwareRaw$$ExternalSyntheticLambda0;-><init>(Lcom/codex/leicaapp/SoftwareRaw$State;)V

    invoke-interface {v1, v2}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lcom/codex/leicaapp/SoftwareRaw$State;->reader:Landroid/media/ImageReader;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/codex/leicaapp/SoftwareRaw$State;->reader:Landroid/media/ImageReader;

    invoke-virtual {v0}, Landroid/media/ImageReader;->close()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/codex/leicaapp/SoftwareRaw$State;->reader:Landroid/media/ImageReader;

    :cond_1
    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static remember(Landroid/hardware/camera2/TotalCaptureResult;)V
    .registers 15

    sget-object v0, Landroid/hardware/camera2/CaptureResult;->SENSOR_TIMESTAMP:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p0, v0}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    if-eqz v0, :cond_f

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0}, Landroid/hardware/camera2/TotalCaptureResult;->getRequest()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v2

    sget-object v3, Landroid/hardware/camera2/CaptureRequest;->CONTROL_CAPTURE_INTENT:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v2, v3}, Landroid/hardware/camera2/CaptureRequest;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_5

    :cond_0
    sget-object v1, Lcom/codex/leicaapp/SoftwareRaw;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    sget-object v2, Lcom/codex/leicaapp/SoftwareRaw;->results:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, v0, p0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    sget-object v2, Lcom/codex/leicaapp/SoftwareRaw;->results:Ljava/util/LinkedHashMap;

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->size()I

    move-result v3

    const/4 v4, 0x6

    if-le v3, v4, :cond_1

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    sget-object v2, Lcom/codex/leicaapp/SoftwareRaw;->LOCK:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-string v1, "LeicaRaw"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "still result timestamp="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    monitor-enter v2

    :try_start_1
    sget-object v1, Lcom/codex/leicaapp/SoftwareRaw;->bursts:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    monitor-exit v2

    return-void

    :cond_2
    sget-object v1, Lcom/codex/leicaapp/SoftwareRaw;->states:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/codex/leicaapp/SoftwareRaw$State;

    iget-boolean v5, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->ready:Z

    if-eqz v5, :cond_3

    iget-boolean v5, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->forced:Z

    if-eqz v5, :cond_4

    invoke-virtual {p0}, Landroid/hardware/camera2/TotalCaptureResult;->getPhysicalCameraTotalResults()Ljava/util/Map;

    move-result-object v5

    iget-object v6, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->sensor:Ljava/lang/String;

    invoke-interface {v5, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_1

    :cond_4
    invoke-static {}, Lcom/codex/leicaapp/RawBurstPolicy;->useIspInput()Z

    move-result v5

    if-nez v5, :cond_5

    iget-object v5, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->sensor:Ljava/lang/String;

    sget-object v6, Landroid/hardware/camera2/CaptureResult;->LOGICAL_MULTI_CAMERA_ACTIVE_PHYSICAL_ID:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p0, v6}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    :cond_5
    :goto_1
    goto :goto_2

    :cond_6
    move-object v3, v4

    :goto_2
    if-nez v3, :cond_7

    monitor-exit v2

    return-void

    :cond_7
    iget-object v1, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->sensor:Ljava/lang/String;

    invoke-static {p0, v1}, Lcom/codex/leicaapp/SoftwareRaw;->physicalResult(Landroid/hardware/camera2/CaptureResult;Ljava/lang/String;)Landroid/hardware/camera2/CaptureResult;

    move-result-object v1

    invoke-static {}, Lcom/codex/leicaapp/RawBurstPolicy;->useIspInput()Z

    move-result v5

    if-eqz v5, :cond_8

    const-string p0, "LeicaRaw"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "input=physical-ISP-JPEG sensor="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->sensor:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " ISO="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Landroid/hardware/camera2/CaptureResult;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v1, v3}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " postRawBoost="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Landroid/hardware/camera2/CaptureResult;->CONTROL_POST_RAW_SENSITIVITY_BOOST:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v1, v3}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " rawBurst=0"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    monitor-exit v2

    return-void

    :cond_8
    sget-object v5, Landroid/hardware/camera2/CaptureResult;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v1, v5}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    sget-object v6, Landroid/hardware/camera2/CaptureResult;->FLASH_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p0, v6}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    sget-object v7, Landroid/hardware/camera2/CaptureResult;->SENSOR_EXPOSURE_TIME:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v1, v7}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    if-eqz v5, :cond_e

    if-nez v7, :cond_9

    goto/16 :goto_4

    :cond_9
    sget-object v8, Landroid/hardware/camera2/CaptureResult;->SENSOR_NOISE_PROFILE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v1, v8}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/util/Pair;

    nop

    if-eqz v1, :cond_a

    array-length v8, v1

    const/4 v9, 0x4

    if-ne v8, v9, :cond_a

    const/16 v8, 0x8

    new-array v8, v8, [D

    const/4 v10, 0x0

    :goto_3
    if-ge v10, v9, :cond_b

    mul-int/lit8 v11, v10, 0x2

    aget-object v12, v1, v10

    iget-object v12, v12, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v12, Ljava/lang/Double;

    invoke-virtual {v12}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v12

    aput-wide v12, v8, v11

    add-int/lit8 v11, v11, 0x1

    aget-object v12, v1, v10

    iget-object v12, v12, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v12, Ljava/lang/Double;

    invoke-virtual {v12}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v12

    aput-wide v12, v8, v11

    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    :cond_a
    move-object v8, v4

    :cond_b
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    const/4 v11, 0x3

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v11, v6}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v6

    invoke-static {v1, v9, v10, v6, v8}, Lcom/codex/leicaapp/RawBurstPolicy;->frames(IJZ[D)I

    move-result v1

    const-string v6, "LeicaRaw"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "burst budget frames="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " sensor="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, v3, Lcom/codex/leicaapp/SoftwareRaw$State;->sensor:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " ISO="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v9, " exposureNs="

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " noise="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v8}, Ljava/util/Arrays;->toString([D)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v5, 0x1

    if-ne v1, v5, :cond_c

    monitor-exit v2

    return-void

    :cond_c
    sget-object v6, Lcom/codex/leicaapp/SoftwareRaw;->bursts:Ljava/util/Map;

    invoke-interface {v6}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v7

    new-instance v8, Lcom/codex/leicaapp/SoftwareRaw$$ExternalSyntheticLambda1;

    invoke-direct {v8}, Lcom/codex/leicaapp/SoftwareRaw$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v7, v8}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    invoke-interface {v6}, Ljava/util/Map;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_d

    monitor-exit v2

    return-void

    :cond_d
    new-instance v7, Lcom/codex/leicaapp/SoftwareRaw$Burst;

    invoke-direct {v7, v4}, Lcom/codex/leicaapp/SoftwareRaw$Burst;-><init>(Lcom/codex/leicaapp/SoftwareRaw$1;)V

    iput-object v3, v7, Lcom/codex/leicaapp/SoftwareRaw$Burst;->state:Lcom/codex/leicaapp/SoftwareRaw$State;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    iput-wide v3, v7, Lcom/codex/leicaapp/SoftwareRaw$Burst;->anchor:J

    sub-int/2addr v1, v5

    iput v1, v7, Lcom/codex/leicaapp/SoftwareRaw$Burst;->expected:I

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    const-wide/16 v8, 0xdac

    add-long/2addr v3, v8

    iput-wide v3, v7, Lcom/codex/leicaapp/SoftwareRaw$Burst;->deadline:J

    invoke-interface {v6, v0, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/codex/leicaapp/SoftwareRaw;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/codex/leicaapp/SoftwareRaw$$ExternalSyntheticLambda2;

    invoke-direct {v1, v7, p0}, Lcom/codex/leicaapp/SoftwareRaw$$ExternalSyntheticLambda2;-><init>(Lcom/codex/leicaapp/SoftwareRaw$Burst;Landroid/hardware/camera2/TotalCaptureResult;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    monitor-exit v2

    return-void

    :cond_e
    :goto_4
    monitor-exit v2

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :catchall_1
    move-exception p0

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0

    :cond_f
    :goto_5
    return-void
.end method

.method public static rememberRequest(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .registers 5

    sget-object v0, Lcom/codex/leicaapp/SoftwareRaw;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/codex/leicaapp/SoftwareRaw;->uiZooms:Ljava/util/Map;

    sget-object v2, Lcom/codex/leicaapp/SoftwareRaw;->builders:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    if-eqz p1, :cond_0

    sget-object v1, Lcom/codex/leicaapp/SoftwareRaw;->requestZooms:Ljava/util/Map;

    invoke-interface {v1, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static native render(Landroid/graphics/Bitmap;[BIII[F[FII[FZLandroid/graphics/Bitmap;[F)Z
.end method

.method static restoreFilmExposure(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .registers 5

    sget-object v0, Lcom/codex/leicaapp/SoftwareRaw;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/codex/leicaapp/SoftwareRaw;->filmExposure:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    if-eqz v1, :cond_0

    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_EXPOSURE_COMPENSATION:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x1

    aget v3, v1, v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_EXPOSURE_COMPENSATION:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v3, 0x0

    aget v1, v1, v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v2, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static sensorId(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureResult;)Ljava/lang/String;
    .registers 4

    invoke-static {}, Lorg/haotian/palette/ProMode;->isActive()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/hardware/camera2/CameraCaptureSession;->getDevice()Landroid/hardware/camera2/CameraDevice;

    move-result-object v0

    invoke-virtual {v0}, Landroid/hardware/camera2/CameraDevice;->getId()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    sget-object v0, Lcom/codex/leicaapp/SoftwareRaw;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/codex/leicaapp/SoftwareRaw;->states:Ljava/util/Map;

    invoke-virtual {p0}, Landroid/hardware/camera2/CameraCaptureSession;->getDevice()Landroid/hardware/camera2/CameraDevice;

    move-result-object p0

    invoke-virtual {p0}, Landroid/hardware/camera2/CameraDevice;->getId()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/codex/leicaapp/SoftwareRaw$State;

    if-eqz p0, :cond_1

    iget-boolean v1, p0, Lcom/codex/leicaapp/SoftwareRaw$State;->forced:Z

    if-eqz v1, :cond_1

    iget-object p0, p0, Lcom/codex/leicaapp/SoftwareRaw$State;->sensor:Ljava/lang/String;

    goto :goto_0

    :cond_1
    sget-object p0, Landroid/hardware/camera2/CaptureResult;->LOGICAL_MULTI_CAMERA_ACTIVE_PHYSICAL_ID:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, p0}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    :goto_0
    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static setZoom(Ljava/lang/String;F)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    sget-object v0, Lcom/codex/leicaapp/SoftwareRaw;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/codex/leicaapp/SoftwareRaw;->uiZooms:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-interface {v1, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lorg/haotian/leicaport/CasCompat;->isCas()Z
    move-result v1
    if-eqz v1, :cas_zoom_original
    sget-object v1, Lcom/codex/leicaapp/SoftwareRaw;->forcedSensors:Ljava/util/Map;
    invoke-interface {v1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    monitor-exit v0
    return-void
    :cas_zoom_original

    sget-object v1, Lcom/codex/leicaapp/SoftwareRaw;->automaticExtensions:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    invoke-static {}, Lcom/codex/leicaapp/SoftwareRaw;->manager()Landroid/hardware/camera2/CameraManager;

    move-result-object v2

    invoke-virtual {v2, p0}, Landroid/hardware/camera2/CameraManager;->getCameraExtensionCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraExtensionCharacteristics;

    move-result-object v2

    invoke-virtual {v2}, Landroid/hardware/camera2/CameraExtensionCharacteristics;->getSupportedExtensions()Ljava/util/List;

    move-result-object v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v1, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object p1, Lcom/codex/leicaapp/SoftwareRaw;->forcedSensors:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0

    return-void

    :cond_1
    const/high16 v1, 0x40a00000    # 5.0f

    cmpg-float p1, p1, v1

    if-gez p1, :cond_2

    sget-object p1, Lcom/codex/leicaapp/SoftwareRaw;->forcedSensors:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0

    return-void

    :cond_2
    sget-object p1, Lcom/codex/leicaapp/SoftwareRaw;->teleSensors:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    invoke-static {}, Lcom/codex/leicaapp/SoftwareRaw;->manager()Landroid/hardware/camera2/CameraManager;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v2

    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->LENS_INFO_AVAILABLE_FOCAL_LENGTHS:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v2, v4}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [F

    aget v4, v4, v3

    sget-object v5, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_PHYSICAL_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v2, v5}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/util/SizeF;

    invoke-virtual {v5}, Landroid/util/SizeF;->getWidth()F

    move-result v5

    div-float/2addr v4, v5

    nop

    invoke-virtual {v2}, Landroid/hardware/camera2/CameraCharacteristics;->getPhysicalCameraIds()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v5, 0x0

    const v6, 0x7f7fffff    # Float.MAX_VALUE

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {p1, v7}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v8

    sget-object v9, Landroid/hardware/camera2/CameraCharacteristics;->LENS_INFO_AVAILABLE_FOCAL_LENGTHS:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v8, v9}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [F

    aget v9, v9, v3

    sget-object v10, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_PHYSICAL_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v8, v10}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/util/SizeF;

    invoke-virtual {v8}, Landroid/util/SizeF;->getWidth()F

    move-result v8

    div-float/2addr v9, v8

    div-float/2addr v9, v4

    const/high16 v8, 0x40800000    # 4.0f

    cmpl-float v8, v9, v8

    if-ltz v8, :cond_3

    sub-float/2addr v9, v1

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpg-float v8, v8, v6

    if-gez v8, :cond_3

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v5

    move v6, v5

    move-object v5, v7

    :cond_3
    goto :goto_0

    :cond_4
    sget-object p1, Lcom/codex/leicaapp/SoftwareRaw;->teleSensors:Ljava/util/Map;

    invoke-interface {p1, p0, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    sget-object p1, Lcom/codex/leicaapp/SoftwareRaw;->teleSensors:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_6

    sget-object v1, Lcom/codex/leicaapp/SoftwareRaw;->forcedSensors:Ljava/util/Map;

    invoke-interface {v1, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static supplement(Lcom/codex/leicaapp/SoftwareRaw$Burst;Landroid/hardware/camera2/TotalCaptureResult;)V
    .registers 10

    const/4 v0, 0x1

    :try_start_0
    iget-object v1, p0, Lcom/codex/leicaapp/SoftwareRaw$Burst;->state:Lcom/codex/leicaapp/SoftwareRaw$State;

    iget-boolean v2, v1, Lcom/codex/leicaapp/SoftwareRaw$State;->ready:Z

    if-eqz v2, :cond_3

    iget-object v2, v1, Lcom/codex/leicaapp/SoftwareRaw$State;->sensor:Ljava/lang/String;

    invoke-static {p1, v2}, Lcom/codex/leicaapp/SoftwareRaw;->physicalResult(Landroid/hardware/camera2/CaptureResult;Ljava/lang/String;)Landroid/hardware/camera2/CaptureResult;

    move-result-object v2

    iget-object v3, v1, Lcom/codex/leicaapp/SoftwareRaw$State;->camera:Landroid/hardware/camera2/CameraDevice;

    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Landroid/hardware/camera2/CameraDevice;->createCaptureRequest(I)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object v3

    invoke-virtual {p1}, Landroid/hardware/camera2/TotalCaptureResult;->getRequest()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v4

    invoke-virtual {v4}, Landroid/hardware/camera2/CaptureRequest;->getKeys()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v5}, Landroid/hardware/camera2/CaptureRequest$Key;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "android."

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {p1}, Landroid/hardware/camera2/TotalCaptureResult;->getRequest()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/hardware/camera2/CaptureRequest;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    iget-object v4, v1, Lcom/codex/leicaapp/SoftwareRaw$State;->reader:Landroid/media/ImageReader;

    invoke-virtual {v4}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/hardware/camera2/CaptureRequest$Builder;->addTarget(Landroid/view/Surface;)V

    sget-object v4, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v4, Landroid/hardware/camera2/CaptureRequest;->SENSOR_EXPOSURE_TIME:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v6, Landroid/hardware/camera2/CaptureResult;->SENSOR_EXPOSURE_TIME:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v2, v6}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v3, v4, v6}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v4, Landroid/hardware/camera2/CaptureRequest;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v6, Landroid/hardware/camera2/CaptureResult;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v2, v6}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v3, v4, v6}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v4, Landroid/hardware/camera2/CaptureRequest;->SENSOR_FRAME_DURATION:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v6, Landroid/hardware/camera2/CaptureResult;->SENSOR_FRAME_DURATION:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v2, v6}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v3, v4, v6}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v4, Landroid/hardware/camera2/CaptureRequest;->FLASH_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v4, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v4, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_PRECAPTURE_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v4, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v4, Landroid/hardware/camera2/CaptureRequest;->LENS_FOCUS_DISTANCE:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v6, Landroid/hardware/camera2/CaptureResult;->LENS_FOCUS_DISTANCE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v2, v6}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Float;

    invoke-virtual {v3, v4, v6}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v4, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v4, Landroid/hardware/camera2/CaptureRequest;->COLOR_CORRECTION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v4, Landroid/hardware/camera2/CaptureRequest;->COLOR_CORRECTION_GAINS:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v6, Landroid/hardware/camera2/CaptureResult;->COLOR_CORRECTION_GAINS:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v2, v6}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/hardware/camera2/params/RggbChannelVector;

    invoke-virtual {v3, v4, v6}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v4, Landroid/hardware/camera2/CaptureRequest;->COLOR_CORRECTION_TRANSFORM:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v6, Landroid/hardware/camera2/CaptureResult;->COLOR_CORRECTION_TRANSFORM:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v2, v6}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/camera2/params/ColorSpaceTransform;

    invoke-virtual {v3, v4, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_ENABLE_ZSL:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->STATISTICS_LENS_SHADING_MAP_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :goto_1
    iget v4, p0, Lcom/codex/leicaapp/SoftwareRaw$Burst;->expected:I

    if-ge v5, v4, :cond_2

    invoke-virtual {v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    iget-object v1, v1, Lcom/codex/leicaapp/SoftwareRaw$State;->session:Landroid/hardware/camera2/CameraCaptureSession;

    new-instance v3, Lcom/codex/leicaapp/SoftwareRaw$2;

    invoke-direct {v3, p0}, Lcom/codex/leicaapp/SoftwareRaw$2;-><init>(Lcom/codex/leicaapp/SoftwareRaw$Burst;)V

    sget-object v4, Lcom/codex/leicaapp/SoftwareRaw;->handler:Landroid/os/Handler;

    invoke-virtual {v1, v2, v3, v4}, Landroid/hardware/camera2/CameraCaptureSession;->captureBurst(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    const-string v1, "LeicaRaw"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "burst submitted anchor="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, p0, Lcom/codex/leicaapp/SoftwareRaw$Burst;->anchor:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " extra="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/codex/leicaapp/SoftwareRaw$Burst;->expected:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ISO="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Landroid/hardware/camera2/CaptureResult;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, v3}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v1, "Session changed before burst"

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    sget-object v1, Lcom/codex/leicaapp/SoftwareRaw;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_1
    iput-boolean v0, p0, Lcom/codex/leicaapp/SoftwareRaw$Burst;->done:Z

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string p0, "LeicaRaw"

    const-string v0, "burst unavailable; retain anchor"

    invoke-static {p0, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_2
    return-void

    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public static target(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .registers 17

    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v7

    invoke-virtual {v7}, Landroid/hardware/camera2/CaptureRequest;->isReprocess()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    sget-object v1, Lcom/codex/leicaapp/SoftwareRaw;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    sget-object v2, Lcom/codex/leicaapp/SoftwareRaw;->states:Ljava/util/Map;

    sget-object v3, Lcom/codex/leicaapp/SoftwareRaw;->builders:Ljava/util/Map;

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/codex/leicaapp/SoftwareRaw$State;

    if-eqz v4, :cond_1

    iget-object v4, v4, Lcom/codex/leicaapp/SoftwareRaw$State;->session:Landroid/hardware/camera2/CameraCaptureSession;

    instance-of v4, v4, Lcom/codex/leicaapp/OemExtensionSession;

    if-eqz v4, :cond_1

    monitor-exit v1

    return-void

    :cond_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    monitor-enter v1

    :try_start_1
    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/codex/leicaapp/SoftwareRaw$State;

    const/4 v8, 0x2

    if-eqz v4, :cond_6

    iget-object v5, v4, Lcom/codex/leicaapp/SoftwareRaw$State;->caps:Landroid/hardware/camera2/CameraCharacteristics;

    if-eqz v5, :cond_6

    iget-object v5, v4, Lcom/codex/leicaapp/SoftwareRaw$State;->caps:Landroid/hardware/camera2/CameraCharacteristics;

    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_COMPENSATION_RANGE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v5, v6}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/util/Range;

    iget-object v6, v4, Lcom/codex/leicaapp/SoftwareRaw$State;->caps:Landroid/hardware/camera2/CameraCharacteristics;

    sget-object v11, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_COMPENSATION_STEP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v6, v11}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/util/Rational;

    if-eqz v5, :cond_6

    if-eqz v6, :cond_6

    sget-object v11, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_EXPOSURE_COMPENSATION:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v7, v11}, Landroid/hardware/camera2/CaptureRequest;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    if-nez v11, :cond_2

    const/4 v11, 0x0

    goto :goto_0

    :cond_2
    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    :goto_0
    iget-object v12, v4, Lcom/codex/leicaapp/SoftwareRaw$State;->preview:Landroid/hardware/camera2/CaptureResult;

    if-nez v12, :cond_3

    const/4 v4, 0x0

    goto :goto_1

    :cond_3
    iget-object v4, v4, Lcom/codex/leicaapp/SoftwareRaw$State;->preview:Landroid/hardware/camera2/CaptureResult;

    sget-object v12, Landroid/hardware/camera2/CaptureResult;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v4, v12}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    :goto_1
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    sget-object v13, Landroid/hardware/camera2/CaptureRequest;->CONTROL_CAPTURE_INTENT:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v7, v13}, Landroid/hardware/camera2/CaptureRequest;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_4

    if-eqz v4, :cond_4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/16 v12, 0x320

    if-lt v4, v12, :cond_4

    const/4 v4, 0x1

    goto :goto_2

    :cond_4
    const/4 v4, 0x0

    :goto_2
    if-eqz v4, :cond_5

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/util/Range;->clamp(Ljava/lang/Comparable;)Ljava/lang/Comparable;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    goto :goto_3

    :cond_5
    invoke-virtual {v6}, Landroid/util/Rational;->floatValue()F

    move-result v4

    invoke-virtual {v5}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {v5}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static {v11, v4, v6, v5}, Lcom/codex/leicaapp/M9CaptureTuning;->exposureCompensation(IFII)I

    move-result v4

    :goto_3
    sget-object v5, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_EXPOSURE_COMPENSATION:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v5, Lcom/codex/leicaapp/SoftwareRaw;->filmExposure:Ljava/util/Map;

    filled-new-array {v11, v4}, [I

    move-result-object v4

    invoke-interface {v5, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    sget-object v5, Landroid/hardware/camera2/CaptureRequest;->CONTROL_CAPTURE_INTENT:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v7, v5}, Landroid/hardware/camera2/CaptureRequest;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9

    monitor-enter v1

    :try_start_2
    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/codex/leicaapp/SoftwareRaw$State;

    if-eqz v2, :cond_8

    iget-object v3, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->caps:Landroid/hardware/camera2/CameraCharacteristics;

    if-eqz v3, :cond_8

    iget-object v2, v2, Lcom/codex/leicaapp/SoftwareRaw$State;->caps:Landroid/hardware/camera2/CameraCharacteristics;

    sget-object v3, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_AVAILABLE_TARGET_FPS_RANGES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v2, v3}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/util/Range;

    if-eqz v2, :cond_8

    array-length v3, v2

    const/4 v4, 0x0

    :goto_4
    if-ge v4, v3, :cond_8

    aget-object v5, v2, v4

    invoke-virtual {v5}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    const/16 v11, 0x3c

    if-ne v6, v11, :cond_7

    invoke-virtual {v5}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-ne v6, v11, :cond_7

    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v0, v2, v5}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_5

    :cond_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_8
    :goto_5
    monitor-exit v1

    goto :goto_7

    :goto_6
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    :catchall_0
    move-exception v0

    goto :goto_6

    :cond_9
    :goto_7
    sget-object v11, Lcom/codex/leicaapp/SoftwareRaw;->LOCK:Ljava/lang/Object;

    monitor-enter v11

    :try_start_3
    sget-object v12, Lcom/codex/leicaapp/SoftwareRaw;->states:Ljava/util/Map;

    sget-object v13, Lcom/codex/leicaapp/SoftwareRaw;->builders:Ljava/util/Map;

    invoke-interface {v13, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v12, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/codex/leicaapp/SoftwareRaw$State;

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v1, :cond_a

    iget-boolean v3, v1, Lcom/codex/leicaapp/SoftwareRaw$State;->forced:Z

    if-eqz v3, :cond_a

    sget-object v3, Landroid/hardware/camera2/CaptureRequest;->CONTROL_ZOOM_RATIO:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v4, Lcom/codex/leicaapp/SoftwareRaw;->uiZooms:Ljava/util/Map;

    iget-object v5, v1, Lcom/codex/leicaapp/SoftwareRaw$State;->id:Ljava/lang/String;

    const/high16 v6, 0x40a00000    # 5.0f

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v14

    invoke-interface {v4, v5, v14}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    div-float/2addr v4, v6

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v3, Landroid/hardware/camera2/CaptureRequest;->SCALER_CROP_REGION:Landroid/hardware/camera2/CaptureRequest$Key;

    iget-object v1, v1, Lcom/codex/leicaapp/SoftwareRaw$State;->caps:Landroid/hardware/camera2/CameraCharacteristics;

    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_ACTIVE_ARRAY_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v1, v4}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Rect;

    invoke-virtual {v0, v3, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_a
    monitor-exit v11
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    monitor-enter v11

    :try_start_4
    invoke-interface {v13, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v12, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/codex/leicaapp/SoftwareRaw$State;

    invoke-static {v1}, Lcom/codex/leicaapp/LeicaProbe;->llApplyCall(Ljava/lang/Object;)V

    if-eqz v1, :cond_e

    iget-boolean v3, v1, Lcom/codex/leicaapp/SoftwareRaw$State;->ready:Z

    if-eqz v3, :cond_e

    iget-object v3, v1, Lcom/codex/leicaapp/SoftwareRaw$State;->session:Landroid/hardware/camera2/CameraCaptureSession;

    instance-of v3, v3, Lcom/codex/leicaapp/OemExtensionSession;

    if-nez v3, :cond_e

    iget-object v3, v1, Lcom/codex/leicaapp/SoftwareRaw$State;->caps:Landroid/hardware/camera2/CameraCharacteristics;

    iget-object v4, v1, Lcom/codex/leicaapp/SoftwareRaw$State;->preview:Landroid/hardware/camera2/CaptureResult;

    sget-object v5, Lcom/codex/leicaapp/SoftwareRaw;->uiZooms:Ljava/util/Map;

    iget-object v6, v1, Lcom/codex/leicaapp/SoftwareRaw$State;->id:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-interface {v5, v6, v2}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v5

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v14

    iget-wide v9, v1, Lcom/codex/leicaapp/SoftwareRaw$State;->previewAt:J

    sub-long/2addr v14, v9

    const-wide/16 v9, 0x1f4

    cmp-long v2, v14, v9

    if-gez v2, :cond_d

    invoke-static {}, Lcom/codex/leicaapp/RawBurstPolicy;->useIspInput()Z

    move-result v2

    if-eqz v2, :cond_b

    iget-boolean v2, v1, Lcom/codex/leicaapp/SoftwareRaw$State;->forced:Z

    if-eqz v2, :cond_c

    :cond_b
    iget-object v2, v1, Lcom/codex/leicaapp/SoftwareRaw$State;->sensor:Ljava/lang/String;

    iget-object v6, v1, Lcom/codex/leicaapp/SoftwareRaw$State;->previewSensor:Ljava/lang/String;

    invoke-static {v2, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    :cond_c
    const/4 v6, 0x1

    goto :goto_8

    :cond_d
    const/4 v6, 0x0

    :goto_8
    iget-boolean v9, v1, Lcom/codex/leicaapp/SoftwareRaw$State;->mfnr:Z

    move-object/from16 v1, p0

    move-object v2, v3

    move-object v3, v4

    move v4, v5

    move v5, v6

    move v6, v9

    invoke-static/range {v1 .. v6}, Lcom/codex/leicaapp/LowLightCapture;->apply(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CameraCharacteristics;Landroid/hardware/camera2/CaptureResult;FZZ)V

    :cond_e
    monitor-exit v11
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_CAPTURE_INTENT:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v7, v2}, Landroid/hardware/camera2/CaptureRequest;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    return-void

    :cond_f
    monitor-enter v11

    :try_start_5
    invoke-interface {v13, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v12, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/codex/leicaapp/SoftwareRaw$State;

    sget-object v2, Lcom/codex/leicaapp/SoftwareRaw;->targets:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/Surface;

    if-eqz v3, :cond_10

    invoke-virtual {v0, v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->removeTarget(Landroid/view/Surface;)V

    :cond_10
    if-eqz v1, :cond_14

    iget-boolean v3, v1, Lcom/codex/leicaapp/SoftwareRaw$State;->ready:Z

    if-nez v3, :cond_11

    goto :goto_a

    :cond_11
    invoke-static {}, Lcom/codex/leicaapp/RawBurstPolicy;->useIspInput()Z

    move-result v3

    if-nez v3, :cond_12

    iget-object v3, v1, Lcom/codex/leicaapp/SoftwareRaw$State;->reader:Landroid/media/ImageReader;

    invoke-virtual {v3}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->addTarget(Landroid/view/Surface;)V

    iget-object v3, v1, Lcom/codex/leicaapp/SoftwareRaw$State;->reader:Landroid/media/ImageReader;

    invoke-virtual {v3}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v3

    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_12
    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_ENABLE_ZSL:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->STATISTICS_LENS_SHADING_MAP_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    const-string v0, "LeicaRaw"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "still ISP target camera="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, v1, Lcom/codex/leicaapp/SoftwareRaw$State;->id:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " MFNR="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v1, v1, Lcom/codex/leicaapp/SoftwareRaw$State;->mfnr:Z

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " RAW="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/codex/leicaapp/RawBurstPolicy;->useIspInput()Z

    move-result v2

    if-nez v2, :cond_13

    move v9, v4

    goto :goto_9

    :cond_13
    move v9, v3

    :goto_9
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    monitor-exit v11

    return-void

    :cond_14
    :goto_a
    monitor-exit v11

    return-void

    :goto_b
    monitor-exit v11
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw v0

    :catchall_1
    move-exception v0

    goto :goto_b

    :goto_c
    :try_start_6
    monitor-exit v11
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    throw v0

    :catchall_2
    move-exception v0

    goto :goto_c

    :catchall_3
    move-exception v0

    :try_start_7
    monitor-exit v11
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    throw v0

    :goto_d
    :try_start_8
    monitor-exit v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    throw v0

    :catchall_4
    move-exception v0

    goto :goto_d

    :catchall_5
    move-exception v0

    :try_start_9
    monitor-exit v1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    throw v0
.end method
