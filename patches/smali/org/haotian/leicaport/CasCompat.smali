.class public final Lorg/haotian/leicaport/CasCompat;
.super Ljava/lang/Object;
.source "CasCompat.java"

# Keep all lens routing diagnostics in the same persistent port log.
.method public static traceZoom(Ljava/lang/String;FI)V
    .registers 6
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "CAS lens "
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v1, " value="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    const-string v1, " state="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "CasCompat"
    invoke-static {v1, v0}, Lorg/haotian/leicaport/HaotianPort;->logI(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

# Process-local immutable capability successes for fixed cas rear lenses only.
# Volatile reads avoid a lock on frequent getters; writes merge under a monitor.
.field private static volatile verifiedRearMask:I
.field private static volatile selectedRearLens:I = -0x1

.method public static isCas()Z
    .registers 2
    const-string v0, "cas"
    sget-object v1, Landroid/os/Build;->DEVICE:Ljava/lang/String;
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

# Direct Camera2 open/close was verified for cas IDs 2/3/4 despite their absence
# from enumeration. Validate each known physical lens separately; omit SAT 5.
.method public static cameraIds(Landroid/hardware/camera2/CameraManager;)[Ljava/lang/String;
    .registers 8
    invoke-static {}, Lorg/haotian/leicaport/CasCompat;->isCas()Z
    move-result v0
    if-nez v0, :cas_lenses
    invoke-virtual {p0}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;
    move-result-object v0
    return-object v0

    :cas_lenses
    const-string v1, "0"
    const-string v2, "3"
    const-string v3, "2"
    const-string v4, "4"
    filled-new-array {v1, v2, v3, v4}, [Ljava/lang/String;
    move-result-object v1
    const/4 v0, 0x0
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V
    :lens_loop
    array-length v3, v1
    if-ge v0, v3, :lens_done
    aget-object v3, v1, v0
    invoke-static {p0, v3}, Lorg/haotian/leicaport/CasCompat;->usableRear(Landroid/hardware/camera2/CameraManager;Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :lens_next
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :lens_next
    add-int/lit8 v0, v0, 0x1
    goto :lens_loop
    :lens_done
    const/4 v0, 0x0
    new-array v0, v0, [Ljava/lang/String;
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Ljava/lang/String;
    return-object v0
.end method

.method public static usableRear(Landroid/hardware/camera2/CameraManager;Ljava/lang/String;)Z
    .registers 10
    const/4 v0, 0x0
    const/4 v5, 0x0
    invoke-static {}, Lorg/haotian/leicaport/CasCompat;->isCas()Z
    move-result v6
    if-eqz v6, :rear_cache_miss
    invoke-static {p1}, Lorg/haotian/leicaport/CasCompat;->rearCacheBit(Ljava/lang/String;)I
    move-result v5
    sget v6, Lorg/haotian/leicaport/CasCompat;->verifiedRearMask:I
    and-int/2addr v6, v5
    if-eqz v6, :rear_cache_miss
    const/4 v0, 0x1
    return v0
    :rear_cache_miss
    :try_start
    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;
    move-result-object v1
    sget-object v2, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;
    invoke-virtual {v1, v2}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/Integer;
    if-eqz v2, :unavailable
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I
    move-result v2
    const/4 v3, 0x1
    if-ne v2, v3, :unavailable
    sget-object v2, Landroid/hardware/camera2/CameraCharacteristics;->LENS_INFO_AVAILABLE_FOCAL_LENGTHS:Landroid/hardware/camera2/CameraCharacteristics$Key;
    invoke-virtual {v1, v2}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, [F
    if-eqz v2, :unavailable
    array-length v3, v2
    if-eqz v3, :unavailable
    aget v3, v2, v0
    const/4 v4, 0x0
    cmpg-float v4, v4, v3
    if-gez v4, :unavailable
    invoke-static {v3}, Ljava/lang/Float;->isNaN(F)Z
    move-result v4
    if-nez v4, :unavailable
    invoke-static {v3}, Ljava/lang/Float;->isInfinite(F)Z
    move-result v4
    if-nez v4, :unavailable
    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;
    invoke-virtual {v1, v4}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/hardware/camera2/params/StreamConfigurationMap;
    if-eqz v1, :unavailable
    const/16 v4, 0x100
    invoke-virtual {v1, v4}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(I)[Landroid/util/Size;
    move-result-object v1
    if-eqz v1, :unavailable
    array-length v4, v1
    if-eqz v4, :unavailable
    aget-object v1, v1, v0
    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I
    move-result v4
    if-lez v4, :unavailable
    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I
    move-result v1
    if-lez v1, :unavailable
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v4, "LENS id="
    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v4, " focalMm="
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    const-string v3, " rear=true jpeg=true"
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const-string v3, "CasCompat"
    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    # This is reached only after rear-facing, focal and JPEG checks succeed.
    # Zero means non-cas or an unknown ID; those are deliberately never cached.
    invoke-static {v5}, Lorg/haotian/leicaport/CasCompat;->rememberRear(I)V
    const/4 v0, 0x1
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :failed
    .catch Ljava/lang/LinkageError; {:try_start .. :try_end} :failed
    :unavailable
    return v0
    :failed
    move-exception v1
    const-string v2, "CasCompat"
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "Skipping unavailable rear lens "
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    const/4 v0, 0x0
    return v0
.end method

.method private static rearCacheBit(Ljava/lang/String;)I
    .registers 3
    const-string v0, "0"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :cache_id_2
    const/4 v0, 0x1
    return v0
    :cache_id_2
    const-string v0, "2"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :cache_id_3
    const/4 v0, 0x2
    return v0
    :cache_id_3
    const-string v0, "3"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :cache_id_4
    const/4 v0, 0x4
    return v0
    :cache_id_4
    const-string v0, "4"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :cache_id_unknown
    const/16 v0, 0x8
    return v0
    :cache_id_unknown
    const/4 v0, 0x0
    return v0
.end method

.method private static rememberRear(I)V
    .registers 3
    if-eqz p0, :cache_write_done
    const-class v0, Lorg/haotian/leicaport/CasCompat;
    monitor-enter v0
    :cache_write_start
    sget v1, Lorg/haotian/leicaport/CasCompat;->verifiedRearMask:I
    or-int/2addr v1, p0
    sput v1, Lorg/haotian/leicaport/CasCompat;->verifiedRearMask:I
    monitor-exit v0
    :cache_write_end
    .catchall {:cache_write_start .. :cache_write_end} :cache_write_failed
    :cache_write_done
    return-void
    :cache_write_failed
    move-exception v1
    monitor-exit v0
    throw v1
.end method

.method public static validatedId(I)I
    .registers 7
    const/4 v0, -0x2
    if-eqz p0, :known
    const/4 v1, 0x2
    if-eq p0, v1, :known
    const/4 v1, 0x3
    if-eq p0, v1, :known
    const/4 v1, 0x4
    if-ne p0, v1, :done
    :known
    :try_start
    # Same proven Global accessor used by u6/c.init, not a guessed context API.
    invoke-static {}, Lcom/xiaomi/camera/basic/Global;->getApplication()Landroid/app/Application;
    move-result-object v1
    if-eqz v1, :done
    const-string v2, "camera"
    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/hardware/camera2/CameraManager;
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    invoke-static {v1, v2}, Lorg/haotian/leicaport/CasCompat;->usableRear(Landroid/hardware/camera2/CameraManager;Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :done
    move v0, p0
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :failed
    .catch Ljava/lang/LinkageError; {:try_start .. :try_end} :failed
    :done
    return v0
    :failed
    move-exception v1
    return v0
.end method

.method public static manualLensIds()Ljava/util/ArrayList;
    .registers 6
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    const/4 v1, 0x4
    new-array v1, v1, [I
    fill-array-data v1, :lens_order
    const/4 v2, 0x0
    :manual_loop
    array-length v3, v1
    if-ge v2, v3, :manual_done
    aget v3, v1, v2
    invoke-static {v3}, Lorg/haotian/leicaport/CasCompat;->validatedId(I)I
    move-result v3
    if-ltz v3, :manual_next
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :manual_next
    add-int/lit8 v2, v2, 0x1
    goto :manual_loop
    :manual_done
    return-object v0
    :lens_order
    .array-data 4
        0x3
        0x0
        0x2
        0x4
    .end array-data
.end method

.method public static lensZoom(I)Ljava/lang/Float;
    .registers 3
    if-eqz p0, :main
    const/4 v0, 0x2
    if-eq p0, v0, :short_tele
    const/4 v0, 0x3
    if-eq p0, v0, :ultra
    const/4 v0, 0x4
    if-eq p0, v0, :long_tele
    const/4 v0, 0x0
    return-object v0
    :main
    const/high16 v0, 0x3f800000
    goto :zoom_done
    :short_tele
    const/high16 v0, 0x40000000
    goto :zoom_done
    :ultra
    const/high16 v0, 0x3f000000    # full ultrawide view: 0.5f
    goto :zoom_done
    :long_tele
    const/high16 v0, 0x40a00000
    :zoom_done
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    return-object v0
.end method



.method public static isMode256Rear(I)Z
    .registers 3
    const/16 v0, 0x100
    if-ne p0, v0, :not_cas_rear
    invoke-static {}, Lorg/haotian/leicaport/CasCompat;->isCas()Z
    move-result v0
    if-eqz v0, :not_cas_rear
    invoke-static {}, Lg2/a;->g()Lu2/X;
    move-result-object v0
    invoke-virtual {v0}, Lu2/X;->O()Z
    move-result v0
    if-nez v0, :not_cas_rear
    const/4 v0, 0x1
    return v0
    :not_cas_rear
    const/4 v0, 0x0
    return v0
.end method

# Resolve cas Legendary global zoom ratios to an already validated physical rear sensor.
# Boundaries match the four rear optical bases: 0.5x, 1x, 2x and 5x.
# The 0.6x shortcut uses the same ultrawide sensor with local 1.2x crop.
.method public static selectLensForZoom(F)I
    .registers 6
    const/high16 v0, 0x40a00000    # 5.0f
    cmpl-float v0, p0, v0
    if-ltz v0, :try_tele
    const/4 v0, 0x4
    invoke-static {v0}, Lorg/haotian/leicaport/CasCompat;->validatedId(I)I
    move-result v0
    if-ltz v0, :fallback_main
    sput v0, Lorg/haotian/leicaport/CasCompat;->selectedRearLens:I
    return v0
    :try_tele
    const/high16 v0, 0x40000000    # 2.0f
    cmpl-float v0, p0, v0
    if-ltz v0, :try_main
    const/4 v0, 0x2
    invoke-static {v0}, Lorg/haotian/leicaport/CasCompat;->validatedId(I)I
    move-result v0
    if-ltz v0, :fallback_main
    sput v0, Lorg/haotian/leicaport/CasCompat;->selectedRearLens:I
    return v0
    :try_main
    const/high16 v0, 0x3f800000    # 1.0f
    cmpl-float v0, p0, v0
    if-ltz v0, :try_ultra
    const/4 v0, 0x0
    invoke-static {v0}, Lorg/haotian/leicaport/CasCompat;->validatedId(I)I
    move-result v0
    if-ltz v0, :try_ultra
    sput v0, Lorg/haotian/leicaport/CasCompat;->selectedRearLens:I
    return v0
    :try_ultra
    const/4 v0, 0x3
    invoke-static {v0}, Lorg/haotian/leicaport/CasCompat;->validatedId(I)I
    move-result v0
    if-ltz v0, :fallback_main
    sput v0, Lorg/haotian/leicaport/CasCompat;->selectedRearLens:I
    return v0
    :fallback_main
    const/4 v0, 0x0
    invoke-static {v0}, Lorg/haotian/leicaport/CasCompat;->validatedId(I)I
    move-result v0
    if-ltz v0, :lens_unavailable
    sput v0, Lorg/haotian/leicaport/CasCompat;->selectedRearLens:I
    return v0
    :lens_unavailable
    const/4 v0, -0x1
    return v0
.end method


.method public static localZoomForId(FI)F
    .registers 6
    const/high16 v0, 0x3f800000    # 1.0f
    if-nez p1, :local_id_2
    move v1, v0
    goto :local_scale
    :local_id_2
    const/4 v1, 0x2
    if-eq p1, v1, :local_short_tele
    const/4 v1, 0x3
    if-eq p1, v1, :local_ultra
    const/4 v1, 0x4
    if-eq p1, v1, :local_long_tele
    return p0
    :local_short_tele
    const/high16 v1, 0x40000000    # 2.0f
    goto :local_scale
    :local_ultra
    const/high16 v1, 0x3f000000    # full ultrawide base: 0.5f
    goto :local_scale
    :local_long_tele
    const/high16 v1, 0x40a00000    # 5.0f
    :local_scale
    div-float/2addr p0, v1
    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F
    move-result p0
    const/high16 v1, 0x41200000    # 10.0f
    invoke-static {v1, p0}, Ljava/lang/Math;->min(FF)F
    move-result p0
    return p0
.end method



.method public static selectedLensId()I
    .registers 3
    const/16 v0, 0x100
    invoke-static {v0}, Lcom/android/camera/data/data/i;->N(I)F
    move-result v0
    invoke-static {v0}, Lorg/haotian/leicaport/CasCompat;->selectLensForZoom(F)I
    move-result v0
    return v0
.end method

.method public static applyPaletteToSource([B)[B
    .registers 14

    .line 21
    const-string v7, "CasPalette"

    .line 0
    const-string v0, "SOURCE_PALETTE_RENDERED width="

    .line 21
    invoke-static {}, Lorg/haotian/leicaport/CasCompat;->isCas()Z

    move-result v1

    if-eqz v1, :cond_14

    if-eqz p0, :cond_14

    array-length v1, p0

    const/4 v8, 0x4

    if-lt v1, v8, :cond_14

    const/4 v1, 0x0

    aget-byte v2, p0, v1

    const/16 v3, 0xff

    and-int/2addr v2, v3

    if-ne v2, v3, :cond_14

    const/4 v2, 0x1

    aget-byte v4, p0, v2

    and-int/2addr v3, v4

    const/16 v4, 0xd8

    if-ne v3, v4, :cond_14

    .line 23
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    if-ne v3, v4, :cond_0

    goto/16 :goto_3

    :cond_0
    const/4 v3, 0x0

    .line 28
    :try_start_0
    const-class v4, Lorg/haotian/palette/PaletteEngine;

    const-string v5, "capture"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 29
    invoke-virtual {v4, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 30
    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/ThreadLocal;

    .line 31
    invoke-virtual {v4}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/haotian/palette/PaletteValues;

    if-nez v4, :cond_1

    .line 32
    invoke-static {}, Lorg/haotian/palette/PaletteEngine;->values()Lorg/haotian/palette/PaletteValues;

    move-result-object v4

    :cond_1
    if-eqz v4, :cond_f

    .line 33
    invoke-virtual {v4}, Lorg/haotian/palette/PaletteValues;->active()Z

    move-result v4

    if-nez v4, :cond_2

    goto/16 :goto_0

    .line 35
    :cond_2
    new-instance v4, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v4}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 36
    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v5, v4, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 38
    array-length v5, p0

    invoke-static {p0, v1, v5, v4}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v9
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v9, :cond_e

    .line 40
    :try_start_1
    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    .line 41
    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    .line 42
    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getColorSpace()Landroid/graphics/ColorSpace;

    move-result-object v4

    if-eqz v4, :cond_d

    .line 45
    invoke-static {v9}, Lorg/haotian/palette/PaletteEngine;->apply(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v12
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-ne v12, v9, :cond_5

    .line 48
    :try_start_2
    const-string v0, "SOURCE_PALETTE_SKIPPED engine retained source bitmap"

    invoke-static {v7, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v12, :cond_3

    if-eq v12, v9, :cond_3

    .line 81
    invoke-virtual {v12}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->recycle()V

    :cond_3
    if-eqz v9, :cond_4

    .line 82
    invoke-virtual {v9}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->recycle()V

    :cond_4
    return-object p0

    :cond_5
    if-eqz v12, :cond_c

    .line 51
    :try_start_3
    invoke-virtual {v12}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v5

    if-nez v5, :cond_c

    .line 52
    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    if-ne v5, v10, :cond_c

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    if-ne v5, v11, :cond_c

    .line 53
    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getColorSpace()Landroid/graphics/ColorSpace;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/graphics/ColorSpace;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_c

    .line 57
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x22

    if-lt v5, v6, :cond_6

    invoke-virtual {v12, v3}, Landroid/graphics/Bitmap;->setGainmap(Landroid/graphics/Gainmap;)V

    .line 58
    :cond_6
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 59
    sget-object v5, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v6, 0x64

    invoke-virtual {v12, v5, v6, v3}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 62
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    .line 63
    new-instance v5, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v5}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 64
    iput-boolean v2, v5, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 65
    array-length v2, v3

    invoke-static {v3, v1, v2, v5}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 66
    iget v1, v5, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-ne v1, v10, :cond_a

    iget v1, v5, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-ne v1, v11, :cond_a

    iget-object v1, v5, Landroid/graphics/BitmapFactory$Options;->outColorSpace:Landroid/graphics/ColorSpace;

    .line 67
    invoke-virtual {v4, v1}, Landroid/graphics/ColorSpace;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, v3

    move v3, v4

    move v4, v10

    move v5, v11

    .line 71
    invoke-static/range {v1 .. v6}, Lcom/codex/leicaapp/JpegMetadata;->copyExif([B[BZIIZ)[B

    move-result-object v1

    if-eqz v1, :cond_9

    .line 72
    array-length v2, v1

    if-lt v2, v8, :cond_9

    .line 73
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " height="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "; original core remains unavailable"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v12, :cond_7

    if-eq v12, v9, :cond_7

    .line 81
    invoke-virtual {v12}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_7

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->recycle()V

    :cond_7
    if-eqz v9, :cond_8

    .line 82
    invoke-virtual {v9}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_8

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->recycle()V

    :cond_8
    return-object v1

    .line 72
    :cond_9
    :try_start_4
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Palette Exif output missing"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 68
    :cond_a
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Encoded JPEG dimensions or ICC color space mismatch"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 60
    :cond_b
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Palette JPEG encode failed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 54
    :cond_c
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Palette changed source dimensions or color space"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :catchall_0
    move-exception v0

    move-object v3, v12

    goto :goto_2

    :catch_0
    move-exception v0

    move-object v3, v12

    goto :goto_1

    .line 43
    :cond_d
    :try_start_5
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Source JPEG color space unavailable"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_1
    move-exception v0

    goto :goto_1

    .line 39
    :cond_e
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Source JPEG decode failed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :cond_f
    :goto_0
    return-object p0

    :catchall_1
    move-exception v0

    move-object v9, v3

    goto :goto_2

    :catch_2
    move-exception v0

    move-object v9, v3

    .line 77
    :goto_1
    :try_start_6
    const-string v1, "SOURCE_PALETTE_FAILED preserving source JPEG"

    invoke-static {v7, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    if-eqz v3, :cond_10

    if-eq v3, v9, :cond_10

    .line 81
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_10

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    :cond_10
    if-eqz v9, :cond_11

    .line 82
    invoke-virtual {v9}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_11

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->recycle()V

    :cond_11
    return-object p0

    :catchall_2
    move-exception v0

    :goto_2
    if-eqz v3, :cond_12

    if-eq v3, v9, :cond_12

    .line 81
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_12

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    :cond_12
    if-eqz v9, :cond_13

    .line 82
    invoke-virtual {v9}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_13

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->recycle()V

    .line 83
    :cond_13
    throw v0

    :cond_14
    :goto_3
    return-object p0
.end method
