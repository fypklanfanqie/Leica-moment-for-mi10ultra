.class public final Lcom/codex/leicaapp/MadridShader;
.super Ljava/lang/Object;
.source "MadridShader.java"


# static fields
.field private static final NOISE:[F

.field private static final P_LUT:[F

.field private static inited:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 17
    const/16 v0, 0x100

    new-array v0, v0, [F

    sput-object v0, Lcom/codex/leicaapp/MadridShader;->P_LUT:[F

    .line 18
    const/high16 v0, 0x10000

    new-array v0, v0, [F

    sput-object v0, Lcom/codex/leicaapp/MadridShader;->NOISE:[F

    .line 19
    const/4 v0, 0x0

    sput-boolean v0, Lcom/codex/leicaapp/MadridShader;->inited:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Landroid/graphics/Bitmap;F)V
    .registers 3

    invoke-static {p0, p1}, Lorg/haotian/palette/FastMadrid;->apply(Landroid/graphics/Bitmap;F)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0, p1}, Lcom/codex/leicaapp/MadridShader;->applyOriginal(Landroid/graphics/Bitmap;F)V

    :cond_0
    return-void
.end method

.method public static applyOriginal(Landroid/graphics/Bitmap;F)V
    .registers 17

    .line 61
    invoke-static {}, Lcom/codex/leicaapp/MadridShader;->init()V

    .line 62
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    .line 63
    mul-int v0, v8, v9

    new-array v10, v0, [I

    .line 64
    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, v10

    move v3, v8

    move v6, v8

    move v7, v9

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 65
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, v9, :cond_4

    .line 66
    int-to-float v2, v1

    int-to-float v3, v9

    div-float/2addr v2, v3

    .line 67
    move v3, v0

    :goto_1
    if-ge v3, v8, :cond_3

    .line 68
    mul-int v4, v1, v8

    add-int/2addr v4, v3

    .line 69
    aget v5, v10, v4

    .line 70
    shr-int/lit8 v6, v5, 0x10

    and-int/lit16 v6, v6, 0xff

    int-to-float v6, v6

    const/high16 v7, 0x437f0000    # 255.0f

    div-float/2addr v6, v7

    .line 71
    shr-int/lit8 v11, v5, 0x8

    and-int/lit16 v11, v11, 0xff

    int-to-float v11, v11

    div-float/2addr v11, v7

    .line 72
    and-int/lit16 v5, v5, 0xff

    int-to-float v5, v5

    div-float/2addr v5, v7

    .line 75
    const v7, 0x3e59999a    # 0.2125f

    mul-float/2addr v7, v6

    const v12, 0x3f372474    # 0.7154f

    mul-float/2addr v12, v11

    add-float/2addr v7, v12

    const v12, 0x3d93a92a    # 0.0721f

    mul-float/2addr v12, v5

    add-float/2addr v7, v12

    .line 76
    int-to-float v12, v3

    int-to-float v13, v8

    div-float/2addr v12, v13

    const/high16 v13, 0x3f000000    # 0.5f

    sub-float/2addr v12, v13

    const/high16 v14, 0x3f400000    # 0.75f

    mul-float/2addr v12, v14

    add-float/2addr v12, v13

    .line 77
    sub-float/2addr v12, v13

    sub-float v13, v2, v13

    .line 78
    mul-float/2addr v12, v12

    mul-float/2addr v13, v13

    add-float/2addr v12, v13

    float-to-double v12, v12

    invoke-static {v12, v13}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v12

    double-to-float v12, v12

    .line 79
    sget-object v13, Lcom/codex/leicaapp/MadridShader;->P_LUT:[F

    invoke-static {v7}, Lcom/codex/leicaapp/MadridShader;->clamp255(F)I

    move-result v7

    aget v7, v13, v7

    .line 80
    const v13, 0x3fb33333    # 1.4f

    const v14, 0x3e4ccccd    # 0.2f

    invoke-static {v13, v14, v12}, Lcom/codex/leicaapp/MadridShader;->smoothstep(FFF)F

    move-result v12

    .line 81
    const/high16 v13, 0x3f800000    # 1.0f

    sub-float v14, v13, v7

    mul-float/2addr v14, v12

    add-float/2addr v14, v7

    .line 82
    mul-float/2addr v6, v14

    mul-float/2addr v11, v14

    mul-float/2addr v5, v14

    .line 85
    const v7, 0x3e991687    # 0.299f

    mul-float/2addr v7, v6

    const v12, 0x3de978d5    # 0.114f

    mul-float/2addr v12, v11

    add-float/2addr v7, v12

    const v12, 0x3f1645a2    # 0.587f

    mul-float/2addr v12, v5

    add-float/2addr v7, v12

    .line 86
    sub-float v7, v13, v7

    mul-float v7, v7, p1

    .line 87
    const/4 v12, 0x0

    cmpg-float v14, v7, v12

    if-gez v14, :cond_0

    move v7, v12

    .line 88
    :cond_0
    cmpl-float v14, v7, v13

    if-lez v14, :cond_1

    goto :goto_2

    :cond_1
    move v13, v7

    .line 89
    :goto_2
    cmpl-float v7, v13, v12

    if-lez v7, :cond_2

    .line 90
    sget-object v7, Lcom/codex/leicaapp/MadridShader;->NOISE:[F

    and-int/lit16 v12, v1, 0xff

    shl-int/lit8 v12, v12, 0x8

    and-int/lit16 v14, v3, 0xff

    or-int/2addr v12, v14

    aget v7, v7, v12

    const/high16 v12, 0x40000000    # 2.0f

    mul-float/2addr v7, v12

    .line 91
    mul-float v12, v6, v7

    sub-float/2addr v12, v6

    mul-float/2addr v12, v13

    add-float/2addr v6, v12

    .line 92
    mul-float v12, v11, v7

    sub-float/2addr v12, v11

    mul-float/2addr v12, v13

    add-float/2addr v11, v12

    .line 93
    mul-float/2addr v7, v5

    sub-float/2addr v7, v5

    mul-float/2addr v7, v13

    add-float/2addr v5, v7

    .line 95
    :cond_2
    invoke-static {v6}, Lcom/codex/leicaapp/MadridShader;->clamp255(F)I

    move-result v6

    shl-int/lit8 v6, v6, 0x10

    const/high16 v7, -0x1000000

    or-int/2addr v6, v7

    invoke-static {v11}, Lcom/codex/leicaapp/MadridShader;->clamp255(F)I

    move-result v7

    shl-int/lit8 v7, v7, 0x8

    or-int/2addr v6, v7

    invoke-static {v5}, Lcom/codex/leicaapp/MadridShader;->clamp255(F)I

    move-result v5

    or-int/2addr v5, v6

    aput v5, v10, v4

    .line 67
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_1

    .line 65
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 98
    :cond_4
    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, v10

    move v3, v8

    move v6, v8

    move v7, v9

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 99
    return-void
.end method

.method public static applyToJpeg([BF)[B
    .registers 7

    .line 104
    const-string v0, "MadridShader"

    :try_start_0
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 105
    const/4 v2, 0x1

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inMutable:Z

    .line 106
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v3, v1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 107
    array-length v3, p0

    const/4 v4, 0x0

    invoke-static {p0, v4, v3, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 108
    if-nez v1, :cond_0

    .line 109
    const-string p1, "decode returned null"

    invoke-static {v0, p1}, Lorg/haotian/leicaport/HaotianPort;->logE(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    return-object p0

    .line 112
    :cond_0
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isMutable()Z

    move-result v3

    if-nez v3, :cond_1

    .line 113
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 114
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 115
    move-object v1, v2

    .line 117
    :cond_1
    invoke-static {v1, p1}, Lcom/codex/leicaapp/MadridShader;->apply(Landroid/graphics/Bitmap;F)V

    .line 118
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    array-length v3, p0

    invoke-direct {v2, v3}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 119
    sget-object v3, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    # The shader fallback must follow the same CAS export policy.
    invoke-static {}, Lorg/haotian/leicaport/CasCompat;->isCas()Z

    move-result v4

    if-eqz v4, :cas_shader_original_quality

    const/16 v4, 0x64

    goto :cas_shader_quality_ready

    :cas_shader_original_quality
    const/16 v4, 0x60

    :cas_shader_quality_ready
    invoke-virtual {v1, v3, v4, v2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 120
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 121
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    .line 122
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "shader applied "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "x"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " in="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    array-length v3, p0

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " out="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    array-length v3, v2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " density="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lorg/haotian/leicaport/HaotianPort;->logI(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 123
    return-object v2

    .line 124
    :catchall_0
    move-exception p1

    .line 125
    const-string v1, "apply failed"

    invoke-static {v0, v1, p1}, Lorg/haotian/leicaport/HaotianPort;->logE(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 126
    return-object p0
.end method

.method private static clamp255(F)I
    .registers 2

    .line 55
    const/high16 v0, 0x437f0000    # 255.0f

    mul-float/2addr p0, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p0, v0

    float-to-int p0, p0

    .line 56
    if-gez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const/16 v0, 0xff

    if-le p0, v0, :cond_1

    move p0, v0

    :cond_1
    :goto_0
    return p0
.end method

.method private static declared-synchronized init()V
    .registers 13

    const-class v0, Lcom/codex/leicaapp/MadridShader;

    monitor-enter v0

    .line 22
    :try_start_0
    sget-boolean v1, Lcom/codex/leicaapp/MadridShader;->inited:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 23
    :cond_0
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0x100

    if-ge v2, v3, :cond_1

    .line 24
    int-to-double v3, v2

    const-wide v5, 0x406fe00000000000L    # 255.0

    div-double/2addr v3, v5

    .line 25
    :try_start_1
    sget-object v5, Lcom/codex/leicaapp/MadridShader;->P_LUT:[F

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    sub-double v3, v8, v3

    invoke-static {v6, v7, v3, v4}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    div-double/2addr v8, v3

    double-to-float v3, v8

    aput v3, v5, v2

    .line 23
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 28
    :cond_1
    const/4 v2, 0x6

    new-array v4, v2, [F

    fill-array-data v4, :array_0

    .line 29
    move v5, v1

    :goto_1
    if-ge v5, v3, :cond_4

    .line 30
    move v6, v1

    :goto_2
    if-ge v6, v3, :cond_3

    .line 31
    int-to-float v7, v6

    const/high16 v8, 0x437f0000    # 255.0f

    div-float/2addr v7, v8

    int-to-float v9, v5

    div-float/2addr v9, v8

    .line 32
    const/4 v8, 0x0

    move v10, v1

    :goto_3
    if-ge v10, v2, :cond_2

    .line 33
    aget v11, v4, v10

    add-float v12, v7, v11

    add-float/2addr v11, v9

    .line 34
    invoke-static {v12, v11}, Lcom/codex/leicaapp/MadridShader;->nrand(FF)F

    move-result v11

    add-float/2addr v8, v11

    .line 32
    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    .line 36
    :cond_2
    sget-object v7, Lcom/codex/leicaapp/MadridShader;->NOISE:[F

    shl-int/lit8 v9, v5, 0x8

    or-int/2addr v9, v6

    const/high16 v10, 0x40c00000    # 6.0f

    div-float/2addr v8, v10

    aput v8, v7, v9

    .line 30
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 29
    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 39
    :cond_4
    const/4 v1, 0x1

    sput-boolean v1, Lcom/codex/leicaapp/MadridShader;->inited:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 40
    monitor-exit v0

    return-void

    .line 21
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1

    :array_0
    .array-data 4
        0x3d8f5c29    # 0.07f
        0x3de147ae    # 0.11f
        0x3e051eb8    # 0.13f
        0x3e2e147b    # 0.17f
        0x3e428f5c    # 0.19f
        0x3e6b851f    # 0.23f
    .end array-data
.end method

.method private static nrand(FF)F
    .registers 6

    .line 43
    float-to-double v0, p0

    const-wide v2, 0x4029fac710cb295fL    # 12.9898

    mul-double/2addr v0, v2

    float-to-double p0, p1

    const-wide v2, 0x40538ee978d4fdf4L    # 78.233

    mul-double/2addr p0, v2

    add-double/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide p0

    const-wide v0, 0x40e55dd17318fc50L    # 43758.5453

    mul-double/2addr p0, v0

    .line 44
    invoke-static {p0, p1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    sub-double/2addr p0, v0

    double-to-float p0, p0

    return p0
.end method

.method private static smoothstep(FFF)F
    .registers 3

    .line 48
    sub-float/2addr p2, p0

    sub-float/2addr p1, p0

    div-float/2addr p2, p1

    .line 49
    const/4 p0, 0x0

    cmpg-float p1, p2, p0

    if-gez p1, :cond_0

    move p2, p0

    .line 50
    :cond_0
    const/high16 p0, 0x3f800000    # 1.0f

    cmpl-float p1, p2, p0

    if-lez p1, :cond_1

    move p2, p0

    .line 51
    :cond_1
    mul-float p0, p2, p2

    const/high16 p1, 0x40000000    # 2.0f

    mul-float/2addr p2, p1

    const/high16 p1, 0x40400000    # 3.0f

    sub-float/2addr p1, p2

    mul-float/2addr p0, p1

    return p0
.end method
