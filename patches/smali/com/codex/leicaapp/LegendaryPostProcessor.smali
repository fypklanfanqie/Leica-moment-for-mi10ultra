.class public final Lcom/codex/leicaapp/LegendaryPostProcessor;
.super Ljava/lang/Object;
.source "LegendaryPostProcessor.java"


# static fields
.field private static final CCT_KEYS:[Ljava/lang/String;

.field private static final LUX_KEYS:[Ljava/lang/String;

.field private static final M9_DENSITY_EV:F = -0.95f

.field private static final M9_NEUTRAL_WARMTH:F = 0.3f

.field private static final TAG:Ljava/lang/String; = "LegendaryPost"

.field private static final WARM_GRAY_M9:Z = true

.field private static final WB_PARTIAL:Landroid/hardware/camera2/CaptureRequest$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final WB_TEMPERATURE:Landroid/hardware/camera2/CaptureRequest$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field static appContext:Landroid/content/Context; = null

.field private static cachePath:Ljava/lang/String; = null

.field private static final captureStyles:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CaptureRequest;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final captureTuning:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CaptureRequest;",
            "Landroid/hardware/camera2/CaptureResult;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile liveZoom:F = 0.0f

.field private static volatile liveZoomTime:J = 0x0L

.field private static volatile m10rModelPath:Ljava/lang/String; = null

.field private static volatile m3ModelPath:Ljava/lang/String; = null

.field private static volatile m9ModelPath:Ljava/lang/String; = null

.field private static monopanRunner:Ljava/lang/String; = null

.field private static volatile previewMetadataTime:J = 0x0L

.field private static previewResult:Landroid/hardware/camera2/CaptureResult; = null

.field private static volatile previewZoom:F = 0.0f

.field private static final renderQueue:Lcom/codex/leicaapp/RenderQueue;

.field private static styleModels:Ljava/lang/String; = null

.field private static styleRunner:Ljava/lang/String; = null

.field public static volatile useM10R:Z = false

.field private static volatile useM3:Z = false

.field private static final whiteBalanceCct:I = 0x1388

.field private static final zoomRanges:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/util/Range<",
            "Ljava/lang/Float;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/codex/leicaapp/LegendaryPostProcessor;->captureStyles:Ljava/util/Map;

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/codex/leicaapp/LegendaryPostProcessor;->captureTuning:Ljava/util/Map;

    const/high16 v0, 0x3f800000    # 1.0f

    sput v0, Lcom/codex/leicaapp/LegendaryPostProcessor;->previewZoom:F

    const/high16 v0, 0x7fc00000    # Float.NaN

    sput v0, Lcom/codex/leicaapp/LegendaryPostProcessor;->liveZoom:F

    const-string v0, "com.xiaomi.mivi2.luxIndex"

    const-string v1, "org.quic.camera2.statsconfigs.AECLuxIndex"

    const-string v2, "com.qti.stats.internal.perFrame.AecLux"

    const-string v3, "com.qti.chi.statsaec.AecLux"

    const-string v4, "com.xiaomi.statsconfigs.AecLux"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/codex/leicaapp/LegendaryPostProcessor;->LUX_KEYS:[Ljava/lang/String;

    const-string v0, "com.xiaomi.miCam.awbWrapper.awbCct"

    const-string v1, "org.quic.camera2.statsconfigs.AWBFrameControlCCT"

    const-string v2, "xiaomi.camera.awb.cct"

    const-string v3, "xiaomi.camera.awb.colorTemperature"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/codex/leicaapp/LegendaryPostProcessor;->CCT_KEYS:[Ljava/lang/String;

    :try_start_0
    const-string v0, "leicamodelembed"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "LegendaryPost"

    const-string v2, "APK native Leica runner unavailable"

    invoke-static {v1, v2, v0}, Lorg/haotian/leicaport/HaotianPort;->logE(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    new-instance v0, Landroid/hardware/camera2/CaptureRequest$Key;

    const-string v1, "org.codeaurora.qcamera3.manualWB.color_temperature"

    const-class v2, Ljava/lang/Integer;

    invoke-direct {v0, v1, v2}, Landroid/hardware/camera2/CaptureRequest$Key;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    sput-object v0, Lcom/codex/leicaapp/LegendaryPostProcessor;->WB_TEMPERATURE:Landroid/hardware/camera2/CaptureRequest$Key;

    new-instance v0, Landroid/hardware/camera2/CaptureRequest$Key;

    const-string v1, "org.codeaurora.qcamera3.manualWB.partial_mwb_mode"

    const-class v2, Ljava/lang/Integer;

    invoke-direct {v0, v1, v2}, Landroid/hardware/camera2/CaptureRequest$Key;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    sput-object v0, Lcom/codex/leicaapp/LegendaryPostProcessor;->WB_PARTIAL:Landroid/hardware/camera2/CaptureRequest$Key;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/codex/leicaapp/LegendaryPostProcessor;->zoomRanges:Ljava/util/Map;

    new-instance v0, Lcom/codex/leicaapp/RenderQueue;

    const/4 v1, 0x6

    const-wide/32 v2, 0x6000000

    invoke-direct {v0, v1, v2, v3}, Lcom/codex/leicaapp/RenderQueue;-><init>(IJ)V

    sput-object v0, Lcom/codex/leicaapp/LegendaryPostProcessor;->renderQueue:Lcom/codex/leicaapp/RenderQueue;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static native applyAdaptiveLut(Landroid/graphics/Bitmap;Ljava/lang/String;FF)Z
.end method

.method private static native applyBoldOriginalFilter(Landroid/graphics/Bitmap;Ljava/lang/String;FFFFF)Z
.end method

.method static applyFixedWhiteBalance(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .registers 5

    sget-object v0, Lcom/codex/leicaapp/LegendaryPostProcessor;->WB_TEMPERATURE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/16 v1, 0x1388

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v0, Lcom/codex/leicaapp/LegendaryPostProcessor;->WB_PARTIAL:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p0, v0, v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->COLOR_CORRECTION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    return-void
.end method

.method private static native applyLut(Landroid/graphics/Bitmap;Ljava/lang/String;I)Z
.end method

.method private static native applyMonochrome(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method private static native applyOriginalFilter(Landroid/graphics/Bitmap;Ljava/lang/String;FFFF)Z
.end method

.method private static native applyStyle(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;III)Z
.end method

.method private static applyStyleOriented(Landroid/graphics/Bitmap;III)Z
    .registers 5

    invoke-static {p0, p1, p2, p3}, Lorg/haotian/palette/StyleOrientation;->apply(Landroid/graphics/Bitmap;III)Z

    move-result v0

    invoke-static {v0}, Lorg/haotian/leicaport/HaotianPort;->styleResult(Z)V

    return v0
.end method

.method private static applyStyleOrientedOrig(Landroid/graphics/Bitmap;III)Z
    .registers 19

    new-instance v0, Ljava/io/File;

    const-string v1, "/storage/emulated/0/Android/data/com.starry.leica/files/off_model.flag"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    # The legacy orientation fallback must also execute the model on cas.
    invoke-static {}, Lorg/haotian/leicaport/CasCompat;->isCas()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-lt v0, v1, :cond_1

    sget-object v3, Lcom/codex/leicaapp/LegendaryPostProcessor;->styleRunner:Ljava/lang/String;

    sget-object v4, Lcom/codex/leicaapp/LegendaryPostProcessor;->cachePath:Ljava/lang/String;

    sget-object v5, Lcom/codex/leicaapp/LegendaryPostProcessor;->styleModels:Ljava/lang/String;

    move-object v2, p0

    move/from16 v6, p1

    move/from16 v7, p2

    move/from16 v8, p3

    invoke-static/range {v2 .. v8}, Lcom/codex/leicaapp/LegendaryPostProcessor;->applyStyle(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;III)Z

    move-result v0

    invoke-static {v0}, Lorg/haotian/leicaport/HaotianPort;->styleResult(Z)V

    return v0

    :cond_1
    new-instance v6, Landroid/graphics/Matrix;

    invoke-direct {v6}, Landroid/graphics/Matrix;-><init>()V

    const/high16 v0, -0x3d4c0000    # -90.0f

    invoke-virtual {v6, v0}, Landroid/graphics/Matrix;->setRotate(F)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    const/4 v7, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v7}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    :try_start_0
    sget-object v9, Lcom/codex/leicaapp/LegendaryPostProcessor;->styleRunner:Ljava/lang/String;

    sget-object v10, Lcom/codex/leicaapp/LegendaryPostProcessor;->cachePath:Ljava/lang/String;

    sget-object v11, Lcom/codex/leicaapp/LegendaryPostProcessor;->styleModels:Ljava/lang/String;

    add-int/lit8 v0, p1, 0x5a

    rem-int/lit16 v12, v0, 0x168

    move-object v8, v1

    move/from16 v13, p2

    move/from16 v14, p3

    invoke-static/range {v8 .. v14}, Lcom/codex/leicaapp/LegendaryPostProcessor;->applyStyle(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;III)Z

    move-result v0

    invoke-static {v0}, Lorg/haotian/leicaport/HaotianPort;->styleResult(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    const/4 v0, 0x0

    return v0

    :cond_2
    :try_start_1
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    const/high16 v2, 0x42b40000    # 90.0f

    invoke-virtual {v0, v2}, Landroid/graphics/Matrix;->setRotate(F)V

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    new-instance v2, Landroid/graphics/Canvas;

    move-object v3, p0

    invoke-direct {v2, p0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v0, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    const/4 v0, 0x1

    return v0

    :catchall_0
    move-exception v0

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    throw v0
.end method

.method private static applyWarmChecked(Landroid/graphics/Bitmap;Ljava/lang/String;FFFFFFF)Z
    .registers 11

    new-instance v0, Ljava/io/File;

    const-string v1, "/storage/emulated/0/Android/data/com.starry.leica/files/off_warm.flag"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    invoke-static/range {p0 .. p8}, Lcom/codex/leicaapp/LegendaryPostProcessor;->applyWarmOriginalFilter(Landroid/graphics/Bitmap;Ljava/lang/String;FFFFFFF)Z

    move-result v0

    return v0
.end method

.method private static native applyWarmOriginalFilter(Landroid/graphics/Bitmap;Ljava/lang/String;FFFFFFF)Z
.end method

.method public static bindPreview(IIILandroid/graphics/Rect;)V
    .registers 4

    invoke-static {p0, p1, p2, p3}, Lorg/haotian/leicaport/HaotianPort;->gl(IIILandroid/graphics/Rect;)V

    return-void
.end method

.method public static declared-synchronized buildLegendaryRequest(Landroid/hardware/camera2/CaptureRequest$Builder;)Landroid/hardware/camera2/CaptureRequest;
    .registers 8

    const-class v0, Lcom/codex/leicaapp/LegendaryPostProcessor;

    monitor-enter v0

    :try_start_0
    invoke-static {p0}, Lcom/codex/leicaapp/LowLightCapture;->restore(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    invoke-static {p0}, Lcom/codex/leicaapp/SoftwareRaw;->restoreFilmExposure(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    invoke-virtual {p0}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v1

    invoke-virtual {v1}, Landroid/hardware/camera2/CaptureRequest;->isReprocess()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    monitor-exit v0

    return-object v1

    :cond_0
    const/4 v2, 0x2

    :try_start_1
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget-object v3, Landroid/hardware/camera2/CaptureRequest;->CONTROL_CAPTURE_INTENT:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v1, v3}, Landroid/hardware/camera2/CaptureRequest;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v2

    invoke-static {}, Lcom/codex/leicaapp/RawBurstPolicy;->useIspInput()Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    goto/16 :goto_0

    invoke-static {}, Lorg/haotian/palette/ProMode;->useM3()Z

    move-result v3

    if-nez v3, :cond_2

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    sget-object v3, Lcom/codex/leicaapp/LegendaryPostProcessor;->WB_TEMPERATURE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/16 v6, 0x1388

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {p0, v3, v6}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v3, Lcom/codex/leicaapp/LegendaryPostProcessor;->WB_PARTIAL:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {p0, v3, v6}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v3, Landroid/hardware/camera2/CaptureRequest;->COLOR_CORRECTION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v3, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p0, v3, v4}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    :goto_0
    sget-object v3, Lcom/codex/leicaapp/LegendaryPostProcessor;->WB_TEMPERATURE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {p0, v3, v6}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v3, Lcom/codex/leicaapp/LegendaryPostProcessor;->WB_PARTIAL:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p0, v3, v4}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v3, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p0, v3, v4}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v3, Landroid/hardware/camera2/CaptureRequest;->COLOR_CORRECTION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p0, v3, v4}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :goto_1
    invoke-static {p0}, Lcom/codex/leicaapp/SoftwareRaw;->target(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    invoke-static {p0}, Lorg/haotian/leicaport/HaotianPort;->route(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    invoke-virtual {p0}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v3

    invoke-static {v3, p0}, Lcom/codex/leicaapp/SoftwareRaw;->rememberRequest(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CaptureRequest$Builder;)V

    if-eqz v2, :cond_3

    sget-object p0, Lcom/codex/leicaapp/LegendaryPostProcessor;->captureStyles:Ljava/util/Map;

    invoke-static {}, Lorg/haotian/palette/ProMode;->useM3()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {p0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Lcom/codex/leicaapp/LegendaryPostProcessor;->captureTuning:Ljava/util/Map;

    invoke-static {}, Lcom/codex/leicaapp/LegendaryPostProcessor;->snapshotPreview()Landroid/hardware/camera2/CaptureResult;

    move-result-object v2

    invoke-interface {p0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_3
    monitor-exit v0

    return-object v3

    :catch_0
    move-exception p0

    :try_start_2
    const-string v2, "LegendaryPost"

    const-string v3, "Device rejected M9 white balance"

    invoke-static {v2, v3, p0}, Lorg/haotian/leicaport/HaotianPort;->logE(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static buildRequest(Landroid/hardware/camera2/CaptureRequest$Builder;)Landroid/hardware/camera2/CaptureRequest;
    .registers 3

    invoke-static {}, Lorg/haotian/palette/ProMode;->isActive()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/codex/leicaapp/LegendaryPostProcessor;->buildLegendaryRequest(Landroid/hardware/camera2/CaptureRequest$Builder;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object v1

    :goto_0
    invoke-static {v1, v0}, Lorg/haotian/palette/ProMode;->remember(Landroid/hardware/camera2/CaptureRequest;Z)Landroid/hardware/camera2/CaptureRequest;

    move-result-object v1

    return-object v1
.end method

.method private static captureResult(Ljava/lang/Object;)Landroid/hardware/camera2/CaptureResult;
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "f"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "b"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "c"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    :cond_1
    check-cast v1, Landroid/hardware/camera2/CaptureResult;
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception p0

    const-string v1, "LegendaryPost"

    const-string v2, "Capture metadata unavailable"

    invoke-static {v1, v2, p0}, Lorg/haotian/leicaport/HaotianPort;->logW(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method private static copyAsset(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    # Always refresh model assets from this APK. A previous build may have left
    # a same-named but incompatible or truncated cache file in files/.
    goto :cond_0

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    :try_start_0
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const v1, 0x8000

    :try_start_1
    new-array v1, v1, [B

    :cond_1
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-ltz v2, :cond_2

    if-lez v2, :cond_1

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v3, v2}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_2
    :try_start_2
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_3
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_0
    move-exception v0

    :try_start_3
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz p0, :cond_4

    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_2
    throw p1
.end method

.method static declared-synchronized copyCaptureStyle(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CaptureRequest;)V
    .registers 4

    const-class v0, Lcom/codex/leicaapp/LegendaryPostProcessor;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/codex/leicaapp/LegendaryPostProcessor;->captureStyles:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    goto :goto_0

    :cond_0
    invoke-static {}, Lorg/haotian/palette/ProMode;->useM3()Z

    move-result p0

    :goto_0
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-interface {v1, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Lcom/codex/leicaapp/LegendaryPostProcessor;->captureTuning:Ljava/util/Map;

    invoke-static {}, Lcom/codex/leicaapp/LegendaryPostProcessor;->snapshotPreview()Landroid/hardware/camera2/CaptureResult;

    move-result-object v1

    invoke-interface {p0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static copyTree(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    if-lez v1, :cond_0

    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    array-length v1, v0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, p2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p0, v4, v5}, Lcom/codex/leicaapp/LegendaryPostProcessor;->copyTree(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    :try_start_0
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/high16 p2, 0x10000

    :try_start_1
    new-array p2, p2, [B

    :goto_1
    invoke-virtual {p0, p2}, Ljava/io/InputStream;->read([B)I

    move-result v0

    if-lez v0, :cond_1

    invoke-virtual {p1, p2, v2, v0}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :cond_1
    :try_start_2
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_2
    return-void

    :catchall_0
    move-exception p2

    :try_start_3
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz p0, :cond_3

    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_3
    throw p1
.end method

.method public static currentPreviewZoom()F
    .registers 4

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-wide v2, Lcom/codex/leicaapp/LegendaryPostProcessor;->liveZoomTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x96

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    sget v0, Lcom/codex/leicaapp/LegendaryPostProcessor;->liveZoom:F

    goto :goto_0

    :cond_0
    const/high16 v0, 0x7fc00000    # Float.NaN

    :goto_0
    return v0
.end method

.method private static declared-synchronized ensureModels()V
    .registers 5

    const-class v0, Lcom/codex/leicaapp/LegendaryPostProcessor;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/codex/leicaapp/LegendaryPostProcessor;->m3ModelPath:Ljava/lang/String;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/codex/leicaapp/LegendaryPostProcessor;->m9ModelPath:Ljava/lang/String;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/codex/leicaapp/LegendaryPostProcessor;->m10rModelPath:Ljava/lang/String;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/codex/leicaapp/LegendaryPostProcessor;->styleModels:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    :try_start_1
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v1, :cond_1

    monitor-exit v0

    return-void

    :cond_1
    :try_start_2
    sput-object v1, Lcom/codex/leicaapp/LegendaryPostProcessor;->appContext:Landroid/content/Context;

    invoke-static {v1}, Lorg/haotian/leicaport/HaotianPort;->attachContext(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    iget-object v3, v3, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/libstyletrans_runner.so"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/codex/leicaapp/LegendaryPostProcessor;->styleRunner:Ljava/lang/String;

    new-instance v2, Ljava/io/File;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "leica-v4"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v3, Ljava/io/File;

    const-string v4, ".ready"

    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, "leica-v4"

    invoke-static {v1, v4, v2}, Lcom/codex/leicaapp/LegendaryPostProcessor;->copyTree(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    invoke-virtual {v3}, Ljava/io/File;->createNewFile()Z

    :cond_2
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/codex/leicaapp/LegendaryPostProcessor;->styleModels:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    iget-object v3, v3, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/libmonopan_runner.so"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/codex/leicaapp/LegendaryPostProcessor;->monopanRunner:Ljava/lang/String;

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/codex/leicaapp/LegendaryPostProcessor;->cachePath:Ljava/lang/String;

    const-string v2, "leica_filter_param_m3.bin"

    invoke-static {v1, v2}, Lcom/codex/leicaapp/LegendaryPostProcessor;->copyAsset(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/codex/leicaapp/LegendaryPostProcessor;->m3ModelPath:Ljava/lang/String;

    const-string v2, "leica_filter_param_m9_snapshot.bin"

    invoke-static {v1, v2}, Lcom/codex/leicaapp/LegendaryPostProcessor;->copyAsset(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/codex/leicaapp/LegendaryPostProcessor;->m9ModelPath:Ljava/lang/String;

    sget-object v1, Lcom/codex/leicaapp/LegendaryPostProcessor;->appContext:Landroid/content/Context;

    const-string v2, "leica_filter_param_m10r_snapshot.bin"

    invoke-static {v1, v2}, Lcom/codex/leicaapp/LegendaryPostProcessor;->copyAsset(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/codex/leicaapp/LegendaryPostProcessor;->m10rModelPath:Ljava/lang/String;

    const-string v1, "LegendaryPost"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "APK Leica model chain ready M3="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    new-instance v3, Ljava/io/File;

    sget-object v4, Lcom/codex/leicaapp/LegendaryPostProcessor;->m3ModelPath:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " M9="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    new-instance v3, Ljava/io/File;

    sget-object v4, Lcom/codex/leicaapp/LegendaryPostProcessor;->m9ModelPath:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lorg/haotian/leicaport/HaotianPort;->logI(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_3
    const-string v2, "LegendaryPost"

    const-string v3, "APK Leica model initialization failed"

    invoke-static {v2, v3, v1}, Lorg/haotian/leicaport/HaotianPort;->logE(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :goto_0
    monitor-exit v0

    return-void

    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static isM9()Z
    .registers 1

    invoke-static {}, Lorg/haotian/palette/ProMode;->useM3()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method static synthetic lambda$process$1()V
    .registers 3

    sget-object v0, Lcom/codex/leicaapp/LegendaryPostProcessor;->appContext:Landroid/content/Context;

    const-string v1, "\u672c\u5e27 RAW \u4e0d\u53ef\u7528\uff0c\u5df2\u4f7f\u7528\u76f8\u673a JPEG \u5904\u7406"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static synthetic lambda$process$2()V
    .registers 3

    sget-object v0, Lcom/codex/leicaapp/LegendaryPostProcessor;->appContext:Landroid/content/Context;

    const-string v1, "\u5f95\u5361\u7b97\u6cd5\u5904\u7406\u5931\u8d25\uff0c\u5df2\u4fdd\u7559\u539f\u59cb\u7167\u7247"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static synthetic lambda$queueNotice$0(Ljava/lang/String;)V
    .registers 3

    sget-object v0, Lcom/codex/leicaapp/LegendaryPostProcessor;->appContext:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public static declared-synchronized logicalZoom(FI)F
    .registers 7

    const-class v0, Lcom/codex/leicaapp/LegendaryPostProcessor;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/codex/leicaapp/LegendaryPostProcessor;->appContext:Landroid/content/Context;

    if-nez v1, :cond_0

    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    sput-object v1, Lcom/codex/leicaapp/LegendaryPostProcessor;->appContext:Landroid/content/Context;

    invoke-static {v1}, Lorg/haotian/leicaport/HaotianPort;->attachContext(Landroid/content/Context;)V

    :cond_0
    sget-object v1, Lcom/codex/leicaapp/LegendaryPostProcessor;->zoomRanges:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    sget-object v2, Lcom/codex/leicaapp/LegendaryPostProcessor;->appContext:Landroid/content/Context;

    const-string v3, "camera"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/camera2/CameraManager;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v2

    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_ZOOM_RATIO_RANGE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v2, v4}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Range;

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Range;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_2

    invoke-static {p0}, Ljava/lang/Float;->isFinite(F)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    const/high16 v4, 0x7fc00000    # Float.NaN

    nop

    nop

    nop

    nop

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Lcom/codex/leicaapp/SoftwareRaw;->setZoom(Ljava/lang/String;F)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v4

    :cond_2
    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :catch_0
    move-exception p0

    :try_start_1
    const-string p1, "LegendaryPost"

    const-string v1, "Logical zoom range unavailable"

    invoke-static {p1, v1, p0}, Lorg/haotian/leicaport/HaotianPort;->logW(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    monitor-exit v0

    const/high16 p0, 0x7fc00000    # Float.NaN

    return p0

    :goto_1
    monitor-exit v0

    throw p0
.end method

.method private static madridShade([BLjava/lang/Object;)[B
    .registers 7

    invoke-static {}, Lorg/haotian/palette/MadridPipeline;->finished()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    move-object v0, p0

    invoke-static {}, Lorg/haotian/palette/ProMode;->useM10R()Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Ljava/io/File;

    const-string v3, "/storage/emulated/0/Android/data/com.starry.leica/files/off_shader.flag"

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v0

    :cond_1
    const v1, 0x3e99999a    # 0.3f

    invoke-static {p0, v1}, Lcom/codex/leicaapp/MadridShader;->applyToJpeg([BF)[B

    move-result-object v2

    if-eq v2, p0, :cond_2

    move-object v0, v2

    invoke-static {p0, v0}, Lcom/codex/leicaapp/MadridLegendary;->copyExif([B[B)[B

    move-result-object v0

    const-string v1, "LegendaryPost"

    const-string v2, "M10R official Madrid shader (vignette+grain) APPLIED"

    invoke-static {v1, v2}, Lorg/haotian/leicaport/HaotianPort;->logI(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-object v0
.end method

.method private static madridStyle([BLjava/lang/Object;)[B
    .registers 7

    move-object v0, p0

    invoke-static {}, Lorg/haotian/palette/ProMode;->useM10R()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {}, Lcom/codex/leicaapp/LegendaryPostProcessor;->ensureModels()V

    new-instance v1, Ljava/io/File;

    const-string v3, "/storage/emulated/0/Android/data/com.starry.leica/files/off_madrid.flag"

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_0
    sget-object v2, Lcom/codex/leicaapp/LegendaryPostProcessor;->appContext:Landroid/content/Context;

    if-eqz v2, :cond_2

    invoke-static {p1}, Lcom/codex/leicaapp/LegendaryPostProcessor;->captureResult(Ljava/lang/Object;)Landroid/hardware/camera2/CaptureResult;

    move-result-object v4

    if-nez v4, :cond_1

    invoke-static {}, Lcom/codex/leicaapp/LegendaryPostProcessor;->snapshotPreview()Landroid/hardware/camera2/CaptureResult;

    move-result-object v4

    :cond_1
    invoke-static {}, Lcom/codex/leicaapp/SessionPolicy;->maybeAnnounce()V

    const-string v3, "M10R"

    invoke-static {v2, p0, v3, v4}, Lcom/codex/leicaapp/MadridLegendary;->process(Landroid/content/Context;[BLjava/lang/String;Landroid/hardware/camera2/CaptureResult;)[B

    move-result-object v4

    if-eq v4, p0, :cond_2

    move-object v0, v4

    const-string v3, "LegendaryPost"

    const-string v4, "M10R FINAL: Madrid scene-adaptive grade APPLIED"

    invoke-static {v3, v4}, Lorg/haotian/leicaport/HaotianPort;->logI(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-object v0
.end method

.method private static varargs metadata(Landroid/hardware/camera2/CaptureResult;F[Ljava/lang/String;)F
    .registers 4

    invoke-static {p0, p1, p2}, Lcom/codex/leicaapp/LegendaryPostProcessor;->metadataOriginal(Landroid/hardware/camera2/CaptureResult;F[Ljava/lang/String;)F

    move-result v0

    invoke-static {p0, v0, p2}, Lorg/haotian/leicaport/OemPhotoPolicy;->sceneValue(Landroid/hardware/camera2/CaptureResult;F[Ljava/lang/String;)F

    move-result v0

    return v0
.end method

.method private static varargs metadataOriginal(Landroid/hardware/camera2/CaptureResult;F[Ljava/lang/String;)F
    .registers 11

    if-eqz p0, :cond_4

    :try_start_0
    invoke-virtual {p0}, Landroid/hardware/camera2/CaptureResult;->getKeys()Ljava/util/List;

    move-result-object v0

    array-length v1, p2

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_4

    aget-object v4, p2, v3

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v6}, Landroid/hardware/camera2/CaptureResult$Key;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0, v6}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_1

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Class;->isArray()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-static {v6}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v7

    if-lez v7, :cond_1

    invoke-static {v6, v2}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v6

    :cond_1
    instance-of v7, v6, Ljava/lang/Number;

    if-eqz v7, :cond_2

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->floatValue()F

    move-result v6

    invoke-static {v6}, Ljava/lang/Float;->isFinite(F)Z

    move-result v7
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v7, :cond_2

    return v6

    :cond_2
    goto :goto_1

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catch_0
    move-exception p0

    const-string p2, "LegendaryPost"

    const-string v0, "Capture value unavailable"

    invoke-static {p2, v0, p0}, Lorg/haotian/leicaport/HaotianPort;->logW(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_2

    :cond_4
    nop

    :goto_2
    return p1
.end method

.method public static previewShader(Ljava/lang/String;I)Ljava/lang/String;
    .registers 2

    invoke-static {p0, p1}, Lorg/haotian/leicaport/HaotianPort;->shader(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static process([BLjava/lang/Object;)[B
    .registers 3

    invoke-static {p0, p1}, Lorg/haotian/palette/ProRender;->process([BLjava/lang/Object;)[B

    move-result-object v0

    return-object v0
.end method

.method public static processLegendary([BLjava/lang/Object;)[B
    .registers 3

    invoke-static {p0, p1}, Lorg/haotian/palette/MadridPipeline;->process([BLjava/lang/Object;)[B

    move-result-object v0

    return-object v0
.end method

.method public static processLegendaryChained([BLjava/lang/Object;)[B
    .registers 9

    sget-object v0, Lcom/codex/leicaapp/LegendaryPostProcessor;->appContext:Landroid/content/Context;

    invoke-static {v0}, Lorg/haotian/leicaport/CasProgressNotification;->start(Landroid/content/Context;)V

    const/4 v0, 0x2

    const-string v1, "Preparing photo"

    invoke-static {v0, v1}, Lorg/haotian/leicaport/CasProgressNotification;->update(ILjava/lang/String;)V

    :try_start_notification_pipeline

    invoke-static {}, Lorg/haotian/palette/PaletteEngine;->begin()V

    invoke-static {p0}, Lorg/haotian/leicaport/HaotianPort;->saveIspInput([B)V

    move-object v2, p0

    array-length v0, v2

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    aget-byte v1, v2, v0

    and-int/lit16 v1, v1, 0xff

    const/16 v3, 0xff

    if-ne v1, v3, :cond_0

    const/4 v0, 0x1

    aget-byte v1, v2, v0

    and-int/lit16 v1, v1, 0xff

    const/16 v3, 0xd8

    if-ne v1, v3, :cond_0

    const/16 v0, 0x14

    const-string v1, "Preparing Leica style"

    invoke-static {v0, v1}, Lorg/haotian/leicaport/CasProgressNotification;->update(ILjava/lang/String;)V

    invoke-static {p0, p1}, Lcom/codex/leicaapp/LegendaryPostProcessor;->madridStyle([BLjava/lang/Object;)[B

    move-result-object v2

    invoke-static {p0}, Lcom/codex/leicaapp/LeicaProbe;->in([B)V

    const/16 v0, 0x28

    const-string v1, "Running Leica filter"

    invoke-static {v0, v1}, Lorg/haotian/leicaport/CasProgressNotification;->update(ILjava/lang/String;)V

    invoke-static {v2, p1}, Lcom/codex/leicaapp/LegendaryPostProcessor;->processProbeOrig([BLjava/lang/Object;)[B

    move-result-object v0

    const/16 v1, 0x5f

    const-string v3, "Finishing color and HDR"

    invoke-static {v1, v3}, Lorg/haotian/leicaport/CasProgressNotification;->update(ILjava/lang/String;)V

    invoke-static {v0, p1}, Lcom/codex/leicaapp/LegendaryPostProcessor;->madridShade([BLjava/lang/Object;)[B

    move-result-object v0

    invoke-static {v0}, Lcom/codex/leicaapp/LeicaProbe;->out([B)V

    invoke-static {}, Lorg/haotian/palette/PaletteEngine;->end()V

    const/16 v1, 0x64

    const-string v2, "Photo ready"

    invoke-static {v1, v2}, Lorg/haotian/leicaport/CasProgressNotification;->update(ILjava/lang/String;)V

    invoke-static {}, Lorg/haotian/leicaport/CasProgressNotification;->finish()V

    return-object v0

    :cond_0
    const-string v0, "LegendaryPost"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "discard invalid capture len="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v3, v2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/haotian/leicaport/HaotianPort;->logW(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "\u76f8\u673a\u672a\u8fd4\u56de\u6709\u6548\u56fe\u50cf\uff0c\u672c\u5f20\u5df2\u4e22\u5f03"

    invoke-static {v0}, Lcom/codex/leicaapp/LegendaryPostProcessor;->queueNotice(Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-static {}, Lorg/haotian/palette/PaletteEngine;->end()V

    invoke-static {}, Lorg/haotian/leicaport/CasProgressNotification;->finish()V

    return-object v0

    :try_end_notification_pipeline

    .catchall {:try_start_notification_pipeline .. :try_end_notification_pipeline} :notification_pipeline_failed

    :notification_pipeline_failed

    move-exception v0

    invoke-static {}, Lorg/haotian/leicaport/CasProgressNotification;->finish()V

    :try_start_palette_cleanup

    invoke-static {}, Lorg/haotian/palette/PaletteEngine;->end()V

    :try_end_palette_cleanup

    .catchall {:try_start_palette_cleanup .. :try_end_palette_cleanup} :notification_palette_cleanup_failed

    throw v0

    :notification_palette_cleanup_failed

    move-exception v1

    throw v0
.end method

.method public static processProbeOrig([BLjava/lang/Object;)[B
    .registers 5

    invoke-static {}, Lorg/haotian/palette/QualitySource;->clear()V

    :try_start_0
    invoke-static {p0, p1}, Lcom/codex/leicaapp/LegendaryPostProcessor;->processProbeSource([BLjava/lang/Object;)[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Lorg/haotian/palette/QualitySource;->clear()V

    # A failed original core must not skip an independently selected palette.
    if-ne v0, p0, :palette_done

    invoke-static {}, Lorg/haotian/leicaport/CasCompat;->isCas()Z

    move-result v1

    if-eqz v1, :palette_done

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v1, v2, :palette_done

    invoke-static {v0}, Lorg/haotian/leicaport/CasCompat;->applyPaletteToSource([B)[B

    move-result-object v0

    :palette_done
    return-object v0

    :catchall_0
    move-exception v0

    invoke-static {}, Lorg/haotian/palette/QualitySource;->clear()V

    throw v0
.end method

.method public static processProbeSource([BLjava/lang/Object;)[B
    .registers 37

    invoke-static {}, Lcom/codex/leicaapp/LeicaProbe;->pEnter()V

    move-object/from16 v7, p0

    move-object/from16 v1, p1

    const-string v2, "android.sensor.sensitivity"

    const-string v8, "render queue done pending="

    if-eqz v7, :cond_35

    array-length v0, v7

    const/4 v3, 0x4

    if-ge v0, v3, :cond_0

    goto/16 :goto_21

    :cond_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    const-string v9, "LegendaryPost"

    if-ne v0, v4, :cond_1

    const-string v0, "Unexpected main-thread saver; preserve source without blocking shutter"

    invoke-static {v9, v0}, Lorg/haotian/leicaport/HaotianPort;->logE(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lorg/haotian/palette/ProMode;->useM3()Z

    move-result v10

    invoke-static {}, Lcom/codex/leicaapp/LeicaProbe;->pExif()V

    # cas preserves source bytes on this fallback; no Moment metadata is added.
    invoke-static {}, Lorg/haotian/leicaport/CasCompat;->isCas()Z

    move-result v0

    if-eqz v0, :cas_source_exif_legacy_1

    return-object v7

    :cas_source_exif_legacy_1
    invoke-static {v7, v7, v10}, Lcom/codex/leicaapp/JpegMetadata;->copyExif([B[BZ)[B

    move-result-object v7

    return-object v7

    :cond_1
    invoke-static/range {p1 .. p1}, Lcom/codex/leicaapp/LegendaryPostProcessor;->captureResult(Ljava/lang/Object;)Landroid/hardware/camera2/CaptureResult;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/codex/leicaapp/SoftwareRaw;->capture(Ljava/lang/Object;Landroid/hardware/camera2/CaptureResult;)Landroid/hardware/camera2/CaptureResult;

    move-result-object v4

    invoke-static {v1, v4}, Lorg/haotian/palette/MotionPhoto;->pair(Ljava/lang/Object;Landroid/hardware/camera2/CaptureResult;)V

    invoke-static {v4}, Lcom/codex/leicaapp/SoftwareRaw;->imageMetadata(Landroid/hardware/camera2/CaptureResult;)Landroid/hardware/camera2/CaptureResult;

    move-result-object v5

    instance-of v0, v4, Landroid/hardware/camera2/TotalCaptureResult;

    if-eqz v0, :cond_2

    sget-object v10, Lcom/codex/leicaapp/LegendaryPostProcessor;->captureStyles:Ljava/util/Map;

    move-object v11, v4

    check-cast v11, Landroid/hardware/camera2/TotalCaptureResult;

    invoke-virtual {v11}, Landroid/hardware/camera2/TotalCaptureResult;->getRequest()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Boolean;

    goto :goto_0

    :cond_2
    const/4 v10, 0x0

    :goto_0
    if-eqz v10, :cond_3

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v10

    goto :goto_1

    :cond_3
    invoke-static {}, Lorg/haotian/palette/ProMode;->useM3()Z

    move-result v10

    :goto_1
    invoke-static {}, Lcom/codex/leicaapp/RawBurstPolicy;->useIspInput()Z

    move-result v11

    const/4 v12, 0x1

    if-nez v11, :cond_4

    if-eqz v0, :cond_4

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    move-object v14, v4

    check-cast v14, Landroid/hardware/camera2/TotalCaptureResult;

    invoke-virtual {v14}, Landroid/hardware/camera2/TotalCaptureResult;->getRequest()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v14

    sget-object v15, Lcom/codex/leicaapp/LegendaryPostProcessor;->WB_PARTIAL:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v14, v15}, Landroid/hardware/camera2/CaptureRequest;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v14

    invoke-virtual {v11, v14}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4

    move v11, v12

    goto :goto_2

    :cond_4
    const/4 v11, 0x0

    :goto_2
    if-eqz v0, :cond_5

    sget-object v0, Lcom/codex/leicaapp/LegendaryPostProcessor;->captureTuning:Ljava/util/Map;

    move-object v14, v4

    check-cast v14, Landroid/hardware/camera2/TotalCaptureResult;

    invoke-virtual {v14}, Landroid/hardware/camera2/TotalCaptureResult;->getRequest()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v14

    invoke-interface {v0, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CaptureResult;

    move-object v14, v0

    goto :goto_3

    :cond_5
    const/4 v14, 0x0

    :goto_3
    new-instance v0, Lcom/codex/leicaapp/M9CaptureTuning;

    sget-object v15, Lcom/codex/leicaapp/LegendaryPostProcessor;->CCT_KEYS:[Ljava/lang/String;

    const/high16 v6, 0x7fc00000    # Float.NaN

    invoke-static {v14, v6, v15}, Lcom/codex/leicaapp/LegendaryPostProcessor;->metadata(Landroid/hardware/camera2/CaptureResult;F[Ljava/lang/String;)F

    move-result v13

    sget-object v12, Lcom/codex/leicaapp/LegendaryPostProcessor;->LUX_KEYS:[Ljava/lang/String;

    invoke-static {v14, v6, v12}, Lcom/codex/leicaapp/LegendaryPostProcessor;->metadata(Landroid/hardware/camera2/CaptureResult;F[Ljava/lang/String;)F

    move-result v3

    invoke-direct {v0, v13, v3}, Lcom/codex/leicaapp/M9CaptureTuning;-><init>(FF)V

    new-instance v3, Lcom/codex/leicaapp/M9CaptureTuning;

    if-eqz v11, :cond_6

    const/4 v13, 0x0

    goto :goto_4

    :cond_6
    move-object v13, v5

    :goto_4
    invoke-static {v13, v6, v15}, Lcom/codex/leicaapp/LegendaryPostProcessor;->metadata(Landroid/hardware/camera2/CaptureResult;F[Ljava/lang/String;)F

    move-result v13

    invoke-static {v5, v6, v12}, Lcom/codex/leicaapp/LegendaryPostProcessor;->metadata(Landroid/hardware/camera2/CaptureResult;F[Ljava/lang/String;)F

    move-result v12

    if-eqz v11, :cond_7

    const/4 v0, 0x0

    :cond_7
    invoke-direct {v3, v13, v12, v0}, Lcom/codex/leicaapp/M9CaptureTuning;-><init>(FFLcom/codex/leicaapp/M9CaptureTuning;)V

    iget v11, v3, Lcom/codex/leicaapp/M9CaptureTuning;->cct:I

    iget v12, v3, Lcom/codex/leicaapp/M9CaptureTuning;->lux:I

    const-string v13, " lux="

    if-nez v10, :cond_9

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "M9 shot tuning cct="

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v15, " source="

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v6, v3, Lcom/codex/leicaapp/M9CaptureTuning;->cctSource:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v6, v3, Lcom/codex/leicaapp/M9CaptureTuning;->luxSource:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " wb="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/codex/leicaapp/RawBurstPolicy;->useIspInput()Z

    move-result v6

    if-eqz v6, :cond_8

    const-string v6, "ISP_AUTO_SCENE_BIAS"

    goto :goto_5

    :cond_8
    const-string v6, "RAW_REQUEST_5000"

    :goto_5
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lorg/haotian/leicaport/HaotianPort;->logI(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    sget v0, Lcom/codex/leicaapp/LegendaryPostProcessor;->previewZoom:F

    invoke-static {v4, v0}, Lcom/codex/leicaapp/SoftwareRaw;->displayZoom(Landroid/hardware/camera2/CaptureResult;F)F

    move-result v0

    const/high16 v6, 0x43480000    # 200.0f

    invoke-static {v6, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v6, 0x3dcccccd    # 0.1f

    invoke-static {v6, v0}, Ljava/lang/Math;->max(FF)F

    move-result v15

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v21

    const-wide/32 v23, 0xea60

    rem-long v0, v21, v23

    long-to-float v1, v0

    if-eqz v7, :cond_34

    array-length v0, v7

    const/4 v6, 0x4

    if-ge v0, v6, :cond_a

    goto/16 :goto_20

    :cond_a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v21

    :try_start_0
    sget-object v0, Lcom/codex/leicaapp/LegendaryPostProcessor;->renderQueue:Lcom/codex/leicaapp/RenderQueue;

    array-length v6, v7

    move/from16 v30, v12

    move-object/from16 v31, v13

    int-to-long v12, v6

    invoke-virtual {v0, v12, v13}, Lcom/codex/leicaapp/RenderQueue;->enter(J)Lcom/codex/leicaapp/RenderQueue$Ticket;

    move-result-object v12
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_3

    nop

    if-nez v12, :cond_b

    const-string v0, "\u5904\u7406\u961f\u5217\u5df2\u6ee1\uff0c\u672c\u5f20\u5df2\u4fdd\u7559\u539f\u7247"

    nop

    nop

    nop

    const-string v0, "render queue full; original saved"

    invoke-static {v9, v0}, Lorg/haotian/leicaport/HaotianPort;->logW(Ljava/lang/String;Ljava/lang/String;)I

    # cas preserves source bytes on this fallback; no Moment metadata is added.
    invoke-static {}, Lorg/haotian/leicaport/CasCompat;->isCas()Z

    move-result v0

    if-eqz v0, :cas_source_exif_legacy_2

    return-object v7

    :cas_source_exif_legacy_2
    invoke-static {v7, v7, v10}, Lcom/codex/leicaapp/JpegMetadata;->copyExif([B[BZ)[B

    move-result-object v7

    return-object v7

    :cond_b
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "render queue start pending="

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v0}, Lcom/codex/leicaapp/RenderQueue;->pending()I

    move-result v13

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v13, " waitedMs="

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v23

    move-object/from16 v25, v14

    sub-long v13, v23, v21

    invoke-virtual {v6, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v9, v6}, Lorg/haotian/leicaport/HaotianPort;->logI(Ljava/lang/String;Ljava/lang/String;)I

    nop

    nop

    :try_start_1
    new-instance v6, Landroid/graphics/BitmapFactory$Options;

    invoke-static {}, Lcom/codex/leicaapp/LeicaProbe;->pDecodeIn()V

    invoke-direct {v6}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v13, 0x1

    iput-boolean v13, v6, Landroid/graphics/BitmapFactory$Options;->inMutable:Z

    sget-object v13, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v13, v6, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_c

    if-eqz v10, :cond_c

    :try_start_2
    sget-object v13, Landroid/graphics/ColorSpace$Named;->SRGB:Landroid/graphics/ColorSpace$Named;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_7

    :catchall_0
    move-exception v0

    move-object v2, v8

    move-object/from16 v19, v12

    const/4 v6, 0x0

    :goto_6
    const/4 v14, 0x0

    goto/16 :goto_1f

    :cond_c
    :try_start_3
    sget-object v13, Landroid/graphics/ColorSpace$Named;->DISPLAY_P3:Landroid/graphics/ColorSpace$Named;

    :goto_7
    invoke-static {v13}, Landroid/graphics/ColorSpace;->get(Landroid/graphics/ColorSpace$Named;)Landroid/graphics/ColorSpace;

    move-result-object v13

    iput-object v13, v6, Landroid/graphics/BitmapFactory$Options;->inPreferredColorSpace:Landroid/graphics/ColorSpace;

    array-length v13, v7

    const/4 v14, 0x0

    invoke-static {v7, v14, v13, v6}, Lorg/haotian/palette/MadridPipeline;->decode([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v13

    invoke-static {v7, v13, v10}, Lorg/haotian/palette/QualitySource;->capture([BLandroid/graphics/Bitmap;Z)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_c

    if-nez v13, :cond_e

    :try_start_4
    const-string v1, "JPEG decode returned null"

    invoke-static {v9, v1}, Lorg/haotian/leicaport/HaotianPort;->logE(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    nop

    if-eqz v13, :cond_d

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->recycle()V

    :cond_d
    nop

    invoke-virtual {v12}, Lcom/codex/leicaapp/RenderQueue$Ticket;->close()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Lcom/codex/leicaapp/RenderQueue;->pending()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lorg/haotian/leicaport/HaotianPort;->logI(Ljava/lang/String;Ljava/lang/String;)I

    # cas preserves source bytes on this fallback; no Moment metadata is added.
    invoke-static {}, Lorg/haotian/leicaport/CasCompat;->isCas()Z

    move-result v0

    if-eqz v0, :cas_source_exif_legacy_3

    return-object v7

    :cas_source_exif_legacy_3
    invoke-static {v7, v7, v10}, Lcom/codex/leicaapp/JpegMetadata;->copyExif([B[BZ)[B

    move-result-object v7

    return-object v7

    :catchall_1
    move-exception v0

    move-object v2, v8

    move-object/from16 v19, v12

    move-object v6, v13

    goto :goto_6

    :cond_e
    :try_start_5
    iget-object v0, v6, Landroid/graphics/BitmapFactory$Options;->inPreferredColorSpace:Landroid/graphics/ColorSpace;

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getColorSpace()Landroid/graphics/ColorSpace;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/graphics/ColorSpace;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2f

    const/4 v14, 0x0

    nop

    nop

    nop

    nop

    nop

    nop
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_b

    :try_start_6
    invoke-static {v13}, Lcom/codex/leicaapp/GmProbe;->a(Ljava/lang/Object;)V

    const/4 v6, 0x0

    invoke-static {v13, v6}, Lcom/codex/leicaapp/HdrGainmaps;->attach(Landroid/graphics/Bitmap;Landroid/graphics/Gainmap;)V

    invoke-static {v13}, Lcom/codex/leicaapp/GmProbe;->b(Ljava/lang/Object;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_9

    xor-int/lit8 v0, v10, 0x1

    :try_start_7
    invoke-static {}, Lcom/codex/leicaapp/LeicaProbe;->pDevelop()V

    invoke-static {v4, v13, v0}, Lcom/codex/leicaapp/SoftwareRaw;->develop(Landroid/hardware/camera2/CaptureResult;Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-static {v0}, Lcom/codex/leicaapp/GmProbe;->e(Ljava/lang/Object;)V

    if-eq v0, v13, :cond_f

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :cond_f
    move-object v6, v0

    goto :goto_8

    :catchall_2
    move-exception v0

    move-object v2, v8

    move-object/from16 v19, v12

    move-object v6, v13

    goto/16 :goto_1f

    :catch_0
    move-exception v0

    :try_start_8
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_9

    move-object/from16 v16, v13

    :try_start_9
    const-string v13, "RAW fallback to camera JPEG: "

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lorg/haotian/leicaport/HaotianPort;->logW(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/codex/leicaapp/LeicaProbe;->pModels()V

    invoke-static {}, Lcom/codex/leicaapp/LegendaryPostProcessor;->ensureModels()V

    sget-object v0, Lcom/codex/leicaapp/LegendaryPostProcessor;->appContext:Landroid/content/Context;

    if-eqz v0, :cond_10

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v6

    invoke-direct {v0, v6}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v6, Lcom/codex/leicaapp/LegendaryPostProcessor$$ExternalSyntheticLambda1;

    invoke-direct {v6}, Lcom/codex/leicaapp/LegendaryPostProcessor$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v0, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_8

    :cond_10
    move-object/from16 v6, v16

    :goto_8
    const/4 v13, 0x1

    :try_start_a
    new-array v0, v13, [Ljava/lang/String;

    const/4 v13, 0x0

    aput-object v2, v0, v13

    const/high16 v13, 0x7fc00000    # Float.NaN

    invoke-static {v5, v13, v0}, Lcom/codex/leicaapp/LegendaryPostProcessor;->metadata(Landroid/hardware/camera2/CaptureResult;F[Ljava/lang/String;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->isFinite(F)Z

    move-result v5

    const/4 v13, 0x0

    if-eqz v5, :cond_12

    cmpg-float v5, v0, v13

    if-gtz v5, :cond_11

    goto :goto_a

    :cond_11
    :goto_9
    move v2, v0

    goto :goto_b

    :cond_12
    :goto_a
    const/4 v5, 0x1

    new-array v0, v5, [Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v2, v0, v5

    move-object/from16 v2, v25

    const/high16 v5, 0x7fc00000    # Float.NaN

    invoke-static {v2, v5, v0}, Lcom/codex/leicaapp/LegendaryPostProcessor;->metadata(Landroid/hardware/camera2/CaptureResult;F[Ljava/lang/String;)F

    move-result v0

    goto :goto_9

    :goto_b
    invoke-static {v2}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    if-eqz v0, :cond_14

    cmpg-float v0, v2, v13

    if-gtz v0, :cond_13

    goto :goto_c

    :cond_13
    const/4 v13, 0x0

    goto :goto_d

    :cond_14
    :goto_c
    :try_start_b
    new-instance v0, Landroid/media/ExifInterface;

    new-instance v5, Ljava/io/ByteArrayInputStream;

    invoke-direct {v5, v7}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v0, v5}, Landroid/media/ExifInterface;-><init>(Ljava/io/InputStream;)V

    const-string v5, "ISOSpeedRatings"
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_2
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    const/4 v13, 0x0

    :try_start_c
    invoke-virtual {v0, v5, v13}, Landroid/media/ExifInterface;->getAttributeInt(Ljava/lang/String;I)I

    move-result v0
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_1
    .catchall {:try_start_c .. :try_end_c} :catchall_7

    int-to-float v2, v0

    goto :goto_d

    :catch_1
    move-exception v0

    goto :goto_d

    :catch_2
    move-exception v0

    const/4 v13, 0x0

    :goto_d
    int-to-float v0, v11

    :try_start_d
    iget-boolean v5, v3, Lcom/codex/leicaapp/M9CaptureTuning;->measuredCct:Z

    invoke-static {v0, v5}, Lcom/codex/leicaapp/SceneWhiteBalance;->gains(FZ)[F

    move-result-object v5

    invoke-static {v0}, Lcom/codex/leicaapp/SceneWhiteBalance;->target(F)F

    iget-boolean v3, v3, Lcom/codex/leicaapp/M9CaptureTuning;->measuredCct:Z

    nop

    nop

    if-nez v10, :cond_15

    move-object v3, v6

    nop

    nop

    nop

    goto :goto_e

    :cond_15
    invoke-static {}, Lcom/codex/leicaapp/LeicaProbe;->pFilmInput()V

    invoke-static {v6, v10, v2, v5}, Lcom/codex/leicaapp/FilmInput;->apply(Landroid/graphics/Bitmap;ZF[F)Landroid/graphics/Bitmap;

    move-result-object v3

    :goto_e
    if-eq v3, v6, :cond_16

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    :cond_16
    :try_start_e
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    invoke-static {}, Lcom/codex/leicaapp/LegendaryPostProcessor;->ensureModels()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    nop

    if-eqz v10, :cond_18

    :try_start_f
    sget-object v17, Lcom/codex/leicaapp/LegendaryPostProcessor;->m3ModelPath:Ljava/lang/String;

    if-eqz v17, :cond_18

    sget-object v22, Lcom/codex/leicaapp/LegendaryPostProcessor;->m3ModelPath:Ljava/lang/String;

    move/from16 v2, v30

    int-to-float v13, v2

    move-object/from16 v21, v3

    move/from16 v23, v13

    move/from16 v24, v0

    move/from16 v25, v15

    move/from16 v26, v1

    const/16 v33, 0x3c

    const-string v34, "Applying M3 filter"

    invoke-static/range {v33 .. v34}, Lorg/haotian/leicaport/CasProgressNotification;->update(ILjava/lang/String;)V

    invoke-static {}, Lcom/codex/leicaapp/LeicaProbe;->pOriginalLUT()V

    invoke-static/range {v21 .. v26}, Lcom/codex/leicaapp/LegendaryPostProcessor;->applyOriginalFilter(Landroid/graphics/Bitmap;Ljava/lang/String;FFFF)Z

    move-result v0

    if-eqz v0, :cond_17

    const/16 v33, 0x50

    const-string v34, "Completing M3 monochrome"

    invoke-static/range {v33 .. v34}, Lorg/haotian/leicaport/CasProgressNotification;->update(ILjava/lang/String;)V

    sget-object v0, Lcom/codex/leicaapp/LegendaryPostProcessor;->monopanRunner:Ljava/lang/String;

    sget-object v1, Lcom/codex/leicaapp/LegendaryPostProcessor;->cachePath:Ljava/lang/String;

    invoke-static {v3, v0, v1}, Lcom/codex/leicaapp/LegendaryPostProcessor;->applyMonochrome(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Lorg/haotian/leicaport/HaotianPort;->monoResult(Z)V

    if-eqz v0, :cond_17

    const/16 v33, 0x5a

    const-string v34, "M3 monochrome complete"

    invoke-static/range {v33 .. v34}, Lorg/haotian/leicaport/CasProgressNotification;->update(ILjava/lang/String;)V

    const/4 v13, 0x1

    goto :goto_f

    :cond_17
    const/4 v13, 0x0

    :goto_f
    move-object/from16 v32, v4

    move/from16 v20, v5

    move/from16 v30, v6

    move v0, v13

    const/4 v4, 0x1

    move v13, v2

    goto/16 :goto_16

    :catchall_3
    move-exception v0

    move-object v6, v3

    goto/16 :goto_1c

    :cond_18
    move/from16 v13, v30

    if-nez v10, :cond_21

    const/16 v33, 0x20

    const-string v34, "Applying Leica style model"

    invoke-static/range {v33 .. v34}, Lorg/haotian/leicaport/CasProgressNotification;->update(ILjava/lang/String;)V

    invoke-static {}, Lcom/codex/leicaapp/LegendaryPostProcessor;->styleModelPath()Ljava/lang/String;

    move-result-object v20

    if-eqz v20, :cond_21

    move/from16 v20, v5

    new-instance v5, Landroid/media/ExifInterface;

    move/from16 v30, v6

    new-instance v6, Ljava/io/ByteArrayInputStream;

    invoke-direct {v6, v7}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v5, v6}, Landroid/media/ExifInterface;-><init>(Ljava/io/InputStream;)V

    const-string v6, "Orientation"

    move-object/from16 v32, v4

    const/4 v4, 0x1

    invoke-virtual {v5, v6, v4}, Landroid/media/ExifInterface;->getAttributeInt(Ljava/lang/String;I)I

    move-result v5

    const/4 v6, 0x3

    if-eq v5, v6, :cond_1e

    const/4 v6, 0x4

    if-ne v5, v6, :cond_19

    goto :goto_12

    :cond_19
    const/4 v6, 0x5

    if-eq v5, v6, :cond_1d

    const/4 v6, 0x6

    if-ne v5, v6, :cond_1a

    goto :goto_11

    :cond_1a
    const/4 v6, 0x7

    if-eq v5, v6, :cond_1c

    const/16 v6, 0x8

    if-ne v5, v6, :cond_1b

    goto :goto_10

    :cond_1b
    const/4 v5, 0x0

    goto :goto_13

    :cond_1c
    :goto_10
    const/16 v5, 0x10e

    goto :goto_13

    :cond_1d
    :goto_11
    const/16 v5, 0x5a

    goto :goto_13

    :cond_1e
    :goto_12
    const/16 v5, 0xb4

    :goto_13
    invoke-static {v2}, Ljava/lang/Float;->isFinite(F)Z

    move-result v6

    if-eqz v6, :cond_1f

    const/4 v6, 0x0

    cmpl-float v6, v2, v6

    if-lez v6, :cond_1f

    invoke-static {v2}, Lcom/codex/leicaapp/FilmTone;->denoise(F)F

    move-result v6

    goto :goto_14

    :cond_1f
    const v6, 0x3f19999a    # 0.6f

    :goto_14
    invoke-static {}, Lcom/codex/leicaapp/LeicaProbe;->pSkinSave()V

    invoke-static {v3}, Lcom/codex/leicaapp/SkinProtector;->copyAndSave(Landroid/graphics/Bitmap;)V

    invoke-static {}, Lcom/codex/leicaapp/LeicaProbe;->pStyleIn()V

    invoke-static {v3, v5, v13, v11}, Lcom/codex/leicaapp/LegendaryPostProcessor;->applyStyleOriented(Landroid/graphics/Bitmap;III)Z

    move-result v5

    if-eqz v5, :cond_20

    invoke-static {}, Lcom/codex/leicaapp/LegendaryPostProcessor;->styleModelPath()Ljava/lang/String;

    move-result-object v22

    int-to-float v5, v13

    const v28, -0x408ccccd    # -0.95f

    const v29, 0x3e99999a    # 0.3f

    move-object/from16 v21, v3

    move/from16 v23, v5

    move/from16 v24, v0

    move/from16 v25, v15

    move/from16 v26, v1

    move/from16 v27, v6

    invoke-static {}, Lcom/codex/leicaapp/LeicaProbe;->pWarmIn()V

    const/16 v33, 0x5a

    const-string v34, "Finishing Leica warm tone"

    invoke-static/range {v33 .. v34}, Lorg/haotian/leicaport/CasProgressNotification;->update(ILjava/lang/String;)V

    invoke-static/range {v21 .. v29}, Lcom/codex/leicaapp/LegendaryPostProcessor;->applyWarmChecked(Landroid/graphics/Bitmap;Ljava/lang/String;FFFFFFF)Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-static {}, Lcom/codex/leicaapp/LeicaProbe;->pSkinIn()V

    invoke-static {v3}, Lcom/codex/leicaapp/SkinProtector;->protectAndClear(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v3

    move v0, v4

    goto :goto_15

    :cond_20
    const/4 v0, 0x0

    :goto_15
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "M9 look=rich-b5 fineHalo=on cream=auto HDR=styledGainMap quiet=1                          "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " ISO="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v9, v1}, Lorg/haotian/leicaport/HaotianPort;->logI(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_3

    goto :goto_16

    :cond_21
    move-object/from16 v32, v4

    move/from16 v20, v5

    move/from16 v30, v6

    const/4 v4, 0x1

    const/4 v0, 0x0

    :goto_16
    const-string v16, "M3"

    const-string v18, "M9"

    if-nez v0, :cond_26

    :try_start_10
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Original algorithm failed for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz v10, :cond_22

    move-object/from16 v1, v16

    goto :goto_17

    :cond_22
    move-object/from16 v1, v18

    :goto_17
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lorg/haotian/leicaport/HaotianPort;->logE(Ljava/lang/String;Ljava/lang/String;)I

    # A failed original core is explicitly reported; retain its input JPEG.
    invoke-static {}, Lorg/haotian/leicaport/CasCompat;->isCas()Z

    move-result v0

    if-eqz v0, :cas_quality_original_failure_path

    const-string v0, "CasQuality"

    const-string v1, "ORIGINAL_CORE_FAILED"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "完整徕卡算法未完成，本张保留原片"

    invoke-static {v0}, Lcom/codex/leicaapp/LegendaryPostProcessor;->queueNotice(Ljava/lang/String;)V

    # Complete any mask reader before freeing its saved full-resolution bitmap.
    invoke-static {}, Lorg/haotian/palette/SkinInference;->clear()V

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/codex/leicaapp/SkinProtector;->protectAndClear(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    goto/16 :goto_18

    :cas_quality_original_failure_path
    invoke-static {v3}, Lcom/codex/leicaapp/SkinProtector;->protectAndClear(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-static {}, Lcom/codex/leicaapp/LeicaProbe;->pB43In()V

    invoke-static {v3, v10}, Lcom/codex/leicaapp/B43Tone;->apply(Landroid/graphics/Bitmap;Z)Z

    sget-object v0, Lcom/codex/leicaapp/LegendaryPostProcessor;->appContext:Landroid/content/Context;

    invoke-static {}, Lcom/codex/leicaapp/LeicaProbe;->pLqIn()V

    invoke-static {v3, v7, v10, v0}, Lcom/codex/leicaapp/LeicaQuality;->apply(Landroid/graphics/Bitmap;[BZLandroid/content/Context;)V

    goto/16 :goto_18

    if-eqz v0, :cond_23

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/codex/leicaapp/LegendaryPostProcessor$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/codex/leicaapp/LegendaryPostProcessor$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_3

    :cond_23
    :goto_18
    nop

    if-eqz v3, :cond_24

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    :cond_24
    if-eqz v14, :cond_25

    invoke-virtual {v14}, Landroid/graphics/Gainmap;->getGainmapContents()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_25
    invoke-virtual {v12}, Lcom/codex/leicaapp/RenderQueue$Ticket;->close()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/codex/leicaapp/LegendaryPostProcessor;->renderQueue:Lcom/codex/leicaapp/RenderQueue;

    invoke-virtual {v1}, Lcom/codex/leicaapp/RenderQueue;->pending()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lorg/haotian/leicaport/HaotianPort;->logI(Ljava/lang/String;Ljava/lang/String;)I

    # cas preserves source bytes on this fallback; no Moment metadata is added.
    invoke-static {}, Lorg/haotian/leicaport/CasCompat;->isCas()Z

    move-result v0

    if-eqz v0, :cas_source_exif_legacy_4

    return-object v7

    :cas_source_exif_legacy_4
    invoke-static {v7, v7, v10}, Lcom/codex/leicaapp/JpegMetadata;->copyExif([B[BZ)[B

    move-result-object v7

    return-object v7

    :cond_26
    :try_start_11
    invoke-static {}, Lorg/haotian/leicaport/CasCompat;->isCas()Z

    move-result v0

    if-eqz v0, :cas_quality_success_continue

    const-string v0, "CasQuality"

    const-string v1, "ORIGINAL_CORE_OK"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cas_quality_success_continue
    nop

    nop

    nop

    invoke-static {}, Lcom/codex/leicaapp/LeicaProbe;->pB43In2()V

    invoke-static {v3, v10}, Lcom/codex/leicaapp/B43Tone;->apply(Landroid/graphics/Bitmap;Z)Z

    sget-object v0, Lcom/codex/leicaapp/LegendaryPostProcessor;->appContext:Landroid/content/Context;

    invoke-static {}, Lcom/codex/leicaapp/LeicaProbe;->pLqIn2()V

    invoke-static {v3, v7, v10, v0}, Lcom/codex/leicaapp/LeicaQuality;->apply(Landroid/graphics/Bitmap;[BZLandroid/content/Context;)V

    invoke-static {v3}, Lorg/haotian/palette/PaletteEngine;->apply(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v3

    move-object/from16 v1, p1

    move-object/from16 v2, v32

    invoke-static {}, Lcom/codex/leicaapp/LeicaProbe;->pMarkIn()V

    invoke-static {v3, v1, v7, v2}, Lcom/codex/leicaapp/OriginalWatermark;->apply(Landroid/graphics/Bitmap;Ljava/lang/Object;[BLandroid/hardware/camera2/CaptureResult;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_6

    if-eq v0, v3, :cond_27

    :try_start_12
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_3

    move-object v6, v0

    goto :goto_19

    :cond_27
    move-object v6, v3

    :goto_19
    :try_start_13
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    array-length v1, v7

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v2, 0x5f

    invoke-static {}, Lcom/codex/leicaapp/LeicaProbe;->pCompress()V

    invoke-static {v6}, Lcom/codex/leicaapp/GmProbe;->c(Ljava/lang/Object;)V

    invoke-static {v6, v1, v2, v0}, Lorg/haotian/palette/MadridPipeline;->compress(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v1
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_5

    if-nez v1, :cond_2a

    :try_start_14
    const-string v0, "JPEG encode failed"

    invoke-static {v9, v0}, Lorg/haotian/leicaport/HaotianPort;->logE(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_7

    nop

    if-eqz v6, :cond_28

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    :cond_28
    if-eqz v14, :cond_29

    invoke-virtual {v14}, Landroid/graphics/Gainmap;->getGainmapContents()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_29
    invoke-virtual {v12}, Lcom/codex/leicaapp/RenderQueue$Ticket;->close()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/codex/leicaapp/LegendaryPostProcessor;->renderQueue:Lcom/codex/leicaapp/RenderQueue;

    invoke-virtual {v1}, Lcom/codex/leicaapp/RenderQueue;->pending()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lorg/haotian/leicaport/HaotianPort;->logI(Ljava/lang/String;Ljava/lang/String;)I

    # cas preserves source bytes on this fallback; no Moment metadata is added.
    invoke-static {}, Lorg/haotian/leicaport/CasCompat;->isCas()Z

    move-result v0

    if-eqz v0, :cas_source_exif_legacy_5

    return-object v7

    :cas_source_exif_legacy_5
    invoke-static {v7, v7, v10}, Lcom/codex/leicaapp/JpegMetadata;->copyExif([B[BZ)[B

    move-result-object v7

    return-object v7

    :cond_2a
    :try_start_15
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    if-nez v10, :cond_2b

    move v3, v4

    goto :goto_1a

    :cond_2b
    const/4 v3, 0x0

    :goto_1a
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_5

    const/4 v0, 0x1

    move-object/from16 v1, p0

    move-object/from16 v17, v8

    move/from16 v8, v20

    move-object/from16 v20, v6

    move-object/from16 v19, v12

    move/from16 v12, v30

    move v6, v0

    :try_start_16
    invoke-static/range {v1 .. v6}, Lcom/codex/leicaapp/JpegMetadata;->copyExif([B[BZIIZ)[B

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "processed="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v10, :cond_2c

    move-object/from16 v2, v16

    goto :goto_1b

    :cond_2c
    move-object/from16 v2, v18

    :goto_1b
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v2, v31

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " cct="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " zoom="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " space="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual/range {v20 .. v20}, Landroid/graphics/Bitmap;->getColorSpace()Landroid/graphics/ColorSpace;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/ColorSpace;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " bytes="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    array-length v2, v7

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "->"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    array-length v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v9, v1}, Lorg/haotian/leicaport/HaotianPort;->logI(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_4

    nop

    if-eqz v20, :cond_2d

    invoke-virtual/range {v20 .. v20}, Landroid/graphics/Bitmap;->recycle()V

    :cond_2d
    if-eqz v14, :cond_2e

    invoke-virtual {v14}, Landroid/graphics/Gainmap;->getGainmapContents()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_2e
    invoke-virtual/range {v19 .. v19}, Lcom/codex/leicaapp/RenderQueue$Ticket;->close()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v2, v17

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/codex/leicaapp/LegendaryPostProcessor;->renderQueue:Lcom/codex/leicaapp/RenderQueue;

    invoke-virtual {v2}, Lcom/codex/leicaapp/RenderQueue;->pending()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v9, v1}, Lorg/haotian/leicaport/HaotianPort;->logI(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :catchall_4
    move-exception v0

    move-object/from16 v2, v17

    move-object/from16 v6, v20

    goto :goto_1f

    :catchall_5
    move-exception v0

    move-object/from16 v20, v6

    goto :goto_1c

    :catchall_6
    move-exception v0

    move-object v2, v8

    move-object/from16 v19, v12

    move-object v6, v3

    goto :goto_1f

    :catchall_7
    move-exception v0

    :goto_1c
    move-object v2, v8

    move-object/from16 v19, v12

    goto :goto_1f

    :catchall_8
    move-exception v0

    move-object v2, v8

    move-object/from16 v19, v12

    goto :goto_1e

    :catchall_9
    move-exception v0

    move-object v2, v8

    move-object/from16 v19, v12

    move-object/from16 v16, v13

    goto :goto_1e

    :cond_2f
    move-object v2, v8

    move-object/from16 v19, v12

    move-object/from16 v16, v13

    const/4 v6, 0x0

    :try_start_17
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "JPEG working color space unavailable"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_a

    :catchall_a
    move-exception v0

    goto :goto_1d

    :catchall_b
    move-exception v0

    move-object v2, v8

    move-object/from16 v19, v12

    move-object/from16 v16, v13

    const/4 v6, 0x0

    :goto_1d
    move-object v14, v6

    :goto_1e
    move-object/from16 v6, v16

    goto :goto_1f

    :catchall_c
    move-exception v0

    move-object v2, v8

    move-object/from16 v19, v12

    const/4 v6, 0x0

    move-object v14, v6

    :goto_1f
    :try_start_18
    const-string v1, "post-process failed"

    invoke-static {v9, v1, v0}, Lorg/haotian/leicaport/HaotianPort;->logE(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string v0, "\u5f71\u8c03\u5904\u7406\u5931\u8d25\uff0c\u672c\u5f20\u5df2\u4fdd\u7559\u539f\u7247"

    nop

    nop

    nop
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_d

    nop

    if-eqz v6, :cond_30

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    :cond_30
    if-eqz v14, :cond_31

    invoke-virtual {v14}, Landroid/graphics/Gainmap;->getGainmapContents()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_31
    invoke-virtual/range {v19 .. v19}, Lcom/codex/leicaapp/RenderQueue$Ticket;->close()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/codex/leicaapp/LegendaryPostProcessor;->renderQueue:Lcom/codex/leicaapp/RenderQueue;

    invoke-virtual {v1}, Lcom/codex/leicaapp/RenderQueue;->pending()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lorg/haotian/leicaport/HaotianPort;->logI(Ljava/lang/String;Ljava/lang/String;)I

    # cas preserves source bytes on this fallback; no Moment metadata is added.
    invoke-static {}, Lorg/haotian/leicaport/CasCompat;->isCas()Z

    move-result v0

    if-eqz v0, :cas_source_exif_legacy_6

    return-object v7

    :cas_source_exif_legacy_6
    invoke-static {v7, v7, v10}, Lcom/codex/leicaapp/JpegMetadata;->copyExif([B[BZ)[B

    move-result-object v7

    return-object v7

    :catchall_d
    move-exception v0

    if-eqz v6, :cond_32

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    :cond_32
    if-eqz v14, :cond_33

    invoke-virtual {v14}, Landroid/graphics/Gainmap;->getGainmapContents()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_33
    invoke-virtual/range {v19 .. v19}, Lcom/codex/leicaapp/RenderQueue$Ticket;->close()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/codex/leicaapp/LegendaryPostProcessor;->renderQueue:Lcom/codex/leicaapp/RenderQueue;

    invoke-virtual {v2}, Lcom/codex/leicaapp/RenderQueue;->pending()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v9, v1}, Lorg/haotian/leicaport/HaotianPort;->logI(Ljava/lang/String;Ljava/lang/String;)I

    throw v0

    :catch_3
    move-exception v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    const-string v0, "\u5904\u7406\u5df2\u4e2d\u65ad\uff0c\u672c\u5f20\u5df2\u4fdd\u7559\u539f\u7247"

    invoke-static {v0}, Lcom/codex/leicaapp/LegendaryPostProcessor;->queueNotice(Ljava/lang/String;)V

    # cas preserves source bytes on this fallback; no Moment metadata is added.
    invoke-static {}, Lorg/haotian/leicaport/CasCompat;->isCas()Z

    move-result v0

    if-eqz v0, :cas_source_exif_legacy_7

    return-object v7

    :cas_source_exif_legacy_7
    invoke-static {v7, v7, v10}, Lcom/codex/leicaapp/JpegMetadata;->copyExif([B[BZ)[B

    move-result-object v7

    return-object v7

    :cond_34
    :goto_20
    return-object v7

    :cond_35
    :goto_21
    return-object v7
.end method

.method private static native protectShadows(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Z)Z
.end method

.method private static queueNotice(Ljava/lang/String;)V
    .registers 3

    sget-object v0, Lcom/codex/leicaapp/LegendaryPostProcessor;->appContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/codex/leicaapp/LegendaryPostProcessor$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/codex/leicaapp/LegendaryPostProcessor$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public static rememberCapture(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CaptureResult;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;)V
    .registers 6

    invoke-static {p2}, Lorg/haotian/leicaport/HaotianPort;->observe(Landroid/hardware/camera2/CaptureResult;)V

    invoke-static {p2}, Lcom/codex/leicaapp/SessionPolicy;->observe(Landroid/hardware/camera2/CaptureResult;)V

    invoke-static {p0, p2}, Lcom/codex/leicaapp/SoftwareRaw;->observe(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureResult;)Z

    move-result p3

    if-nez p3, :cond_0

    return-void

    :cond_0
    sget p3, Lcom/codex/leicaapp/LegendaryPostProcessor;->previewZoom:F

    invoke-static {p2, p3}, Lcom/codex/leicaapp/SoftwareRaw;->displayZoom(Landroid/hardware/camera2/CaptureResult;F)F

    move-result p3

    sput p3, Lcom/codex/leicaapp/LegendaryPostProcessor;->previewZoom:F

    sput p3, Lcom/codex/leicaapp/LegendaryPostProcessor;->liveZoom:F

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/codex/leicaapp/LegendaryPostProcessor;->liveZoomTime:J

    invoke-static {p0, p2}, Lcom/codex/leicaapp/SoftwareRaw;->previewMetadata(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureResult;)Landroid/hardware/camera2/CaptureResult;

    move-result-object p0

    const/4 p2, 0x2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    sget-object p3, Landroid/hardware/camera2/CaptureRequest;->CONTROL_CAPTURE_INTENT:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1, p3}, Landroid/hardware/camera2/CaptureRequest;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    invoke-static {p0}, Lcom/codex/leicaapp/LegendaryPostProcessor;->rememberPreview(Landroid/hardware/camera2/CaptureResult;)V

    :cond_1
    return-void
.end method

.method static declared-synchronized rememberPreview(Landroid/hardware/camera2/CaptureResult;)V
    .registers 4

    const-class v0, Lcom/codex/leicaapp/LegendaryPostProcessor;

    monitor-enter v0

    if-nez p0, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    :try_start_0
    sput-object p0, Lcom/codex/leicaapp/LegendaryPostProcessor;->previewResult:Landroid/hardware/camera2/CaptureResult;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sput-wide v1, Lcom/codex/leicaapp/LegendaryPostProcessor;->previewMetadataTime:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized resetPreviewMetadata()V
    .registers 3

    const-class v0, Lcom/codex/leicaapp/LegendaryPostProcessor;

    monitor-enter v0

    const-wide/16 v1, 0x0

    :try_start_0
    sput-wide v1, Lcom/codex/leicaapp/LegendaryPostProcessor;->previewMetadataTime:J

    const/4 v1, 0x0

    sput-object v1, Lcom/codex/leicaapp/LegendaryPostProcessor;->previewResult:Landroid/hardware/camera2/CaptureResult;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized setMode(Ljava/lang/String;)V
    .registers 4

    invoke-static {p0}, Lorg/haotian/leicaport/HaotianPort;->mode(Ljava/lang/String;)V

    const-class v0, Lcom/codex/leicaapp/LegendaryPostProcessor;

    monitor-enter v0

    :try_start_0
    const-string v2, "M10R"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    sput-boolean v2, Lcom/codex/leicaapp/LegendaryPostProcessor;->useM10R:Z

    const-string v1, "M3"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    sput-boolean p0, Lcom/codex/leicaapp/LegendaryPostProcessor;->useM3:Z

    const-string p0, "LegendaryPost"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mode="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lorg/haotian/palette/ProMode;->useM10R()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "M10R"

    goto :goto_0

    :cond_0
    invoke-static {}, Lorg/haotian/palette/ProMode;->useM3()Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "M3"

    goto :goto_0

    :cond_1
    const-string v2, "M9"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lorg/haotian/leicaport/HaotianPort;->logI(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static declared-synchronized snapshotPreview()Landroid/hardware/camera2/CaptureResult;
    .registers 5

    const-class v0, Lcom/codex/leicaapp/LegendaryPostProcessor;

    monitor-enter v0

    :try_start_0
    sget-wide v1, Lcom/codex/leicaapp/LegendaryPostProcessor;->previewMetadataTime:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sget-wide v3, Lcom/codex/leicaapp/LegendaryPostProcessor;->previewMetadataTime:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x3e8

    cmp-long v1, v1, v3

    if-gtz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    sget-object v1, Lcom/codex/leicaapp/LegendaryPostProcessor;->previewResult:Landroid/hardware/camera2/CaptureResult;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static styleModelPath()Ljava/lang/String;
    .registers 3

    invoke-static {}, Lorg/haotian/palette/ProMode;->useM10R()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/io/File;

    const-string v1, "/storage/emulated/0/Android/data/com.starry.leica/files/off_m10rwarm.flag"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/codex/leicaapp/LegendaryPostProcessor;->m9ModelPath:Ljava/lang/String;

    return-object v0

    :cond_0
    sget-object v0, Lcom/codex/leicaapp/LegendaryPostProcessor;->m10rModelPath:Ljava/lang/String;

    return-object v0

    :cond_1
    sget-object v0, Lcom/codex/leicaapp/LegendaryPostProcessor;->m9ModelPath:Ljava/lang/String;

    return-object v0
.end method
