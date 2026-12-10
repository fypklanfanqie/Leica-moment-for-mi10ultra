.class public final Lorg/haotian/leicaport/cpu/StyleOrtExecutor;
.super Ljava/lang/Object;
.source "StyleOrtExecutor.java"


# static fields
.field private static final BUF_MASK_FLOATS:I = 0xec400

.field private static final BUF_SHARED_FLOATS:I = 0x2c4c00

.field static final BUF_X6_FLOATS:I = 0x1b1800

.field private static final ENC_LUT:[F

.field private static final H4K:I = 0xc00

.field private static final INV_127_5:F = 0.007843138f

.field private static final MARGIN:I = 0x10

.field private static final NH:I = 0x300

.field private static final NW:I = 0x400

.field private static final PAD:I = 0x30

.field private static final PH:I = 0x360

.field private static final PW:I = 0x460

.field private static final SEG_S:I = 0x100

.field static final STEP:I = 0x200

.field private static final TAG:Ljava/lang/String; = "StyleOrtExecutor"

.field private static final TILE:I = 0x220

.field private static final W4K:I = 0x1000

.field private static final ZERO_Q:F = -1.0039216f

.field private static volatile sAllowNnapi:Z

.field private static volatile sAllowXnn:Z

.field private static volatile sLastEp:Ljava/lang/String;

.field private static volatile sLastThr:I

.field private static volatile sNnapiBroken:Z

.field private static volatile sParWorkers:I

.field private static volatile sProvidersLogged:Z

.field private static final sTileDone:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static volatile sTileTotal:I

.field private static final sTileFillNs:Ljava/util/concurrent/atomic/AtomicLong;
.field private static final sTileRunNs:Ljava/util/concurrent/atomic/AtomicLong;
.field private static final sTileWriteNs:Ljava/util/concurrent/atomic/AtomicLong;
.field private static sColorfixStartNs:J
.field private static sColorfixReadyNs:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 55
    invoke-static {}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->buildEncLut()[F

    move-result-object v0

    sput-object v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->ENC_LUT:[F

    .line 57
    const-string v0, "cpu"

    sput-object v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sLastEp:Ljava/lang/String;

    .line 58
    const/4 v0, 0x0

    sput v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sLastThr:I

    .line 59
    sput-boolean v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sAllowNnapi:Z

    .line 60
    sput-boolean v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sNnapiBroken:Z

    .line 61
    sput-boolean v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sProvidersLogged:Z

    .line 62
    const/4 v1, 0x1

    sput-boolean v1, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sAllowXnn:Z

    .line 63
    sput v1, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sParWorkers:I

    .line 64
    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v1, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sTileDone:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 65
    const/16 v0, 0x30

    sput v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sTileTotal:I

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;
    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V
    sput-object v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sTileFillNs:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;
    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V
    sput-object v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sTileRunNs:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;
    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V
    sput-object v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sTileWriteNs:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    return-void
.end method

.method public static declared-synchronized apply(Landroid/content/Context;Landroid/graphics/Bitmap;II)Z
    .registers 11

    const-class v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;

    monitor-enter v0

    .line 92
    const/4 v1, 0x0

    if-eqz p0, :cond_8

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 95
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isMutable()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    if-eq v2, v3, :cond_1

    goto/16 :goto_2

    .line 99
    :cond_1
    invoke-static {p0}, Lorg/haotian/leicaport/cpu/OrtModelAssets;->ensureReady(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 100
    const-string p0, "StyleOrtExecutor"

    const-string p1, "ORT model assets not ready"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 101
    monitor-exit v0

    return v1

    .line 103
    :cond_2
    :try_start_1
    invoke-static {p2, p3}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->selectStyleModel(II)Ljava/lang/String;

    move-result-object v5

    .line 104
    invoke-static {p0, v5}, Lorg/haotian/leicaport/cpu/OrtModelAssets;->modelFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    .line 105
    const-string p3, "colorfix_544x544.onnx"

    invoke-static {p0, p3}, Lorg/haotian/leicaport/cpu/OrtModelAssets;->modelFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p3

    .line 106
    if-eqz p2, :cond_6

    if-eqz p3, :cond_6

    invoke-virtual {p2}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-virtual {p3}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_1

    .line 110
    :cond_3
    const-string v2, "ort_nnapi_on.flag"

    invoke-static {p0, v2}, Lorg/haotian/leicaport/CasOrtSupport;->hasFlag(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_4

    sget-boolean v2, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sNnapiBroken:Z

    if-nez v2, :cond_4

    move v2, v3

    goto :goto_0

    :cond_4
    move v2, v1

    :goto_0
    sput-boolean v2, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sAllowNnapi:Z

    .line 111
    const-string v2, "ort_xnn_off.flag"

    invoke-static {p0, v2}, Lorg/haotian/leicaport/CasOrtSupport;->hasFlag(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_5

    move v1, v3

    :cond_5
    sput-boolean v1, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sAllowXnn:Z

    .line 112
    invoke-static {p0}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->resolveParWorkers(Landroid/content/Context;)I

    move-result v1

    sput v1, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sParWorkers:I

    .line 113
    invoke-static {p0}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->isRotCcw(Landroid/content/Context;)Z

    move-result v6

    .line 114
    invoke-static {p0}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->resolveSegPath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    .line 115
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    move-object v1, p1

    invoke-static/range {v1 .. v6}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->runPipeline(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return p0

    .line 107
    :cond_6
    :goto_1
    :try_start_2
    const-string p0, "StyleOrtExecutor"

    const-string p1, "model files missing"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 108
    monitor-exit v0

    return v1

    .line 96
    :cond_7
    :goto_2
    :try_start_3
    const-string p0, "StyleOrtExecutor"

    const-string p1, "unsupported bitmap"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 97
    monitor-exit v0

    return v1

    .line 91
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    .line 93
    :cond_8
    :goto_3
    monitor-exit v0

    return v1
.end method

.method private static applyCpuThreads(Ljava/lang/Class;Ljava/lang/Object;I)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            "I)V"
        }
    .end annotation

    .line 781
    const/4 v0, 0x0

    const/4 v1, 0x1

    :try_start_0
    const-string v2, "setIntraOpNumThreads"

    new-array v3, v1, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v0

    invoke-virtual {p0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 782
    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v3, v0

    invoke-virtual {v2, p1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 784
    goto :goto_0

    .line 783
    :catchall_0
    move-exception p2

    .line 786
    :goto_0
    :try_start_1
    const-string p2, "setInterOpNumThreads"

    new-array v2, v1, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v3, v2, v0

    invoke-virtual {p0, p2, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 787
    new-array p2, v1, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, p2, v0

    invoke-virtual {p0, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 789
    goto :goto_1

    .line 788
    :catchall_1
    move-exception p0

    .line 790
    :goto_1
    return-void
.end method

.method private static buildEncLut()[F
    .registers 5

    .line 81
    const/16 v0, 0x100

    new-array v1, v0, [F

    .line 82
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 83
    int-to-float v3, v2

    const/high16 v4, 0x43000000    # 128.0f

    sub-float/2addr v3, v4

    const v4, 0x3c008081

    mul-float/2addr v3, v4

    aput v3, v1, v2

    .line 82
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 85
    :cond_0
    return-object v1
.end method

.method private static buildSessionOptions(Ljava/lang/Class;Ljava/lang/Class;IZ)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Class<",
            "*>;IZ)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 670
    sget-boolean v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sAllowNnapi:Z

    if-eqz v0, :cond_0

    sget-boolean v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sNnapiBroken:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {p0, p1, p2, v0, p3}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->buildSessionOptionsFull(Ljava/lang/Class;Ljava/lang/Class;IZZ)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static buildSessionOptionsFull(Ljava/lang/Class;Ljava/lang/Class;IZZ)Ljava/lang/Object;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Class<",
            "*>;IZZ)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 675
    const-string v0, "0"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {p1, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 677
    const/4 v3, 0x1

    :try_start_0
    const-string v4, "addConfigEntry"

    const/4 v5, 0x2

    new-array v6, v5, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    aput-object v7, v6, v1

    const-class v7, Ljava/lang/String;

    aput-object v7, v6, v3

    invoke-virtual {p1, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 678
    new-array v6, v5, [Ljava/lang/Object;

    const-string v7, "session.intra_op.allow_spinning"

    aput-object v7, v6, v1

    aput-object v0, v6, v3

    invoke-virtual {v4, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 679
    new-array v5, v5, [Ljava/lang/Object;

    const-string v6, "session.inter_op.allow_spinning"

    aput-object v6, v5, v1

    aput-object v0, v5, v3

    invoke-virtual {v4, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 681
    goto :goto_0

    .line 680
    :catchall_0
    move-exception v0

    .line 682
    :goto_0
    invoke-static {p0}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->queryProvidersOnce(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object p0

    .line 683
    nop

    .line 684
    if-eqz p3, :cond_0

    const-string p3, "NNAPI"

    invoke-virtual {p0, p3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 685
    invoke-static {p1, v2}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->tryEnableNnapi(Ljava/lang/Class;Ljava/lang/Object;)Z

    move-result p3

    goto :goto_1

    .line 687
    :cond_0
    move p3, v1

    :goto_1
    nop

    .line 688
    if-eqz p4, :cond_1

    const-string p4, "XNNPACK"

    invoke-virtual {p0, p4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 689
    invoke-static {p1, v2, p2}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->tryEnableXnnpackDirect(Ljava/lang/Class;Ljava/lang/Object;I)Z

    move-result v1

    .line 692
    :cond_1
    if-eqz v1, :cond_2

    .line 693
    invoke-static {p1, v2, v3}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->applyCpuThreads(Ljava/lang/Class;Ljava/lang/Object;I)V

    goto :goto_2

    .line 695
    :cond_2
    invoke-static {p1, v2, p2}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->applyCpuThreads(Ljava/lang/Class;Ljava/lang/Object;I)V

    .line 697
    :goto_2
    invoke-static {p3, v1}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->formatEpTag(ZZ)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sLastEp:Ljava/lang/String;

    .line 698
    sput p2, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sLastThr:I

    .line 699
    return-object v2
.end method

.method private static calcTileIntraThreads(I)I
    .registers 3

    .line 657
    invoke-static {}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->calcWorkerThreads()I

    move-result v0

    .line 658
    const/4 v1, 0x1

    if-gt p0, v1, :cond_0

    .line 659
    return v0

    .line 661
    :cond_0
    div-int/2addr v0, p0

    .line 662
    const/4 p0, 0x2

    if-ge v0, p0, :cond_1

    .line 663
    move v0, p0

    .line 665
    :cond_1
    return v0
.end method

.method private static calcWorkerThreads()I
    .registers 2

    .line 645
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    .line 646
    add-int/lit8 v0, v0, -0x1

    .line 647
    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    .line 648
    move v0, v1

    .line 650
    :cond_0
    const/4 v1, 0x4

    if-le v0, v1, :cond_1

    .line 651
    move v0, v1

    .line 653
    :cond_1
    return v0
.end method

.method private static checkSampleAt(Ljava/nio/FloatBuffer;I)I
    .registers 2

    .line 839
    invoke-virtual {p0, p1}, Ljava/nio/FloatBuffer;->get(I)F

    move-result p0

    .line 840
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result p1

    if-nez p1, :cond_3

    invoke-static {p0}, Ljava/lang/Float;->isInfinite(F)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_1

    .line 843
    :cond_0
    const p1, -0x40828f5c    # -0.99f

    cmpl-float p1, p0, p1

    if-gtz p1, :cond_2

    const p1, -0x407d70a4    # -1.02f

    cmpg-float p0, p0, p1

    if-gez p0, :cond_1

    goto :goto_0

    .line 846
    :cond_1
    const/4 p0, 0x0

    return p0

    .line 844
    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0

    .line 841
    :cond_3
    :goto_1
    const/4 p0, -0x1

    return p0
.end method

.method private static clampDec(F)B
    .registers 2

    .line 633
    const/high16 v0, 0x42ff0000    # 127.5f

    mul-float/2addr p0, v0

    const/high16 v0, 0x43000000    # 128.0f

    add-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 634
    if-gez p0, :cond_0

    .line 635
    const/4 p0, 0x0

    goto :goto_0

    .line 636
    :cond_0
    const/16 v0, 0xff

    if-le p0, v0, :cond_1

    .line 637
    move p0, v0

    .line 639
    :cond_1
    :goto_0
    int-to-byte p0, p0

    return p0
.end method

.method private static clampSegIdx(I)I
    .registers 2

    .line 552
    if-gez p0, :cond_0

    .line 553
    const/4 p0, 0x0

    return p0

    .line 555
    :cond_0
    const/16 v0, 0x100

    if-lt p0, v0, :cond_1

    .line 556
    const/16 p0, 0xff

    return p0

    .line 558
    :cond_1
    return p0
.end method

.method static closeQuietly(Ljava/lang/Object;)V
    .registers 5

    .line 1125
    if-nez p0, :cond_0

    .line 1126
    return-void

    .line 1129
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "close"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1131
    goto :goto_0

    .line 1130
    :catchall_0
    move-exception p0

    .line 1132
    :goto_0
    return-void
.end method

.method private static commitColorfixRow([B[B[BI)V
    .registers 8

    .line 986
    rsub-int v0, p3, 0xc00

    .line 987
    const/16 v1, 0x200

    if-le v0, v1, :cond_0

    .line 988
    move v0, v1

    .line 990
    :cond_0
    nop

    .line 991
    const/4 v1, 0x0

    const/16 v2, 0x10

    if-lt v0, v2, :cond_1

    .line 992
    add-int v3, p3, v0

    sub-int/2addr v3, v2

    mul-int/lit16 v3, v3, 0x3000

    .line 993
    const/high16 v2, 0x30000

    invoke-static {p0, v3, p1, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 995
    :cond_1
    mul-int/lit16 p3, p3, 0x3000

    mul-int/lit16 v0, v0, 0x3000

    invoke-static {p2, v1, p0, p3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 996
    return-void
.end method

.method private static containsXnnpack(Ljava/util/Set;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "*>;)Z"
        }
    .end annotation

    .line 775
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 776
    const-string v0, "XNNPACK"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method private static copyBitmapRows(Landroid/graphics/Bitmap;IIII[B)V
    .registers 19

    .line 330
    move v8, p1

    new-array v9, v8, [I

    .line 331
    const/4 v10, 0x0

    move v11, v10

    :goto_0
    move v12, p2

    if-ge v11, v12, :cond_1

    .line 332
    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x1

    move-object v0, p0

    move-object v1, v9

    move v3, p1

    move v5, v11

    move v6, p1

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 333
    add-int v0, v11, p3

    mul-int/lit16 v0, v0, 0x1000

    add-int v0, v0, p4

    .line 334
    move v1, v10

    :goto_1
    if-ge v1, v8, :cond_0

    .line 335
    aget v2, v9, v1

    .line 336
    add-int v3, v0, v1

    mul-int/lit8 v3, v3, 0x3

    .line 337
    ushr-int/lit8 v4, v2, 0x10

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, p5, v3

    .line 338
    add-int/lit8 v4, v3, 0x1

    ushr-int/lit8 v5, v2, 0x8

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, p5, v4

    .line 339
    add-int/lit8 v3, v3, 0x2

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, p5, v3

    .line 334
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 331
    :cond_0
    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    .line 342
    :cond_1
    return-void
.end method

.method private static copyRgb3([BII)V
    .registers 5

    .line 370
    aget-byte v0, p0, p1

    aput-byte v0, p0, p2

    .line 371
    add-int/lit8 v0, p2, 0x1

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    aput-byte v1, p0, v0

    .line 372
    add-int/lit8 p2, p2, 0x2

    add-int/lit8 p1, p1, 0x2

    aget-byte p1, p0, p1

    aput-byte p1, p0, p2

    .line 373
    return-void
.end method

.method private static copyTileFloatToRow([F[BII)V
    .registers 14

    .line 1084
    nop

    .line 1085
    rsub-int p2, p2, 0xc00

    .line 1086
    const/16 v0, 0x200

    if-le p2, v0, :cond_0

    .line 1087
    move p2, v0

    .line 1089
    :cond_0
    rsub-int v1, p3, 0x1000

    .line 1090
    if-le v1, v0, :cond_1

    .line 1091
    goto :goto_0

    .line 1090
    :cond_1
    move v0, v1

    .line 1093
    :goto_0
    nop

    .line 1094
    const/4 v1, 0x0

    move v2, v1

    :goto_1
    if-ge v2, p2, :cond_3

    .line 1095
    add-int/lit8 v3, v2, 0x10

    mul-int/lit16 v3, v3, 0x220

    add-int/lit8 v3, v3, 0x10

    .line 1096
    mul-int/lit16 v4, v2, 0x1000

    add-int/2addr v4, p3

    .line 1097
    move v5, v1

    :goto_2
    if-ge v5, v0, :cond_2

    .line 1098
    add-int v6, v3, v5

    .line 1099
    add-int v7, v4, v5

    mul-int/lit8 v7, v7, 0x3

    .line 1100
    aget v8, p0, v6

    invoke-static {v8}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->clampDec(F)B

    move-result v8

    aput-byte v8, p1, v7

    .line 1101
    add-int/lit8 v8, v7, 0x1

    const v9, 0x48400

    add-int/2addr v9, v6

    aget v9, p0, v9

    invoke-static {v9}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->clampDec(F)B

    move-result v9

    aput-byte v9, p1, v8

    .line 1102
    add-int/lit8 v7, v7, 0x2

    const v8, 0x90800

    add-int/2addr v8, v6

    aget v6, p0, v8

    invoke-static {v6}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->clampDec(F)B

    move-result v6

    aput-byte v6, p1, v7

    .line 1097
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 1094
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 1105
    :cond_3
    return-void
.end method

.method private static cropStyled1024x768(Ljava/nio/FloatBuffer;)[B
    .registers 10

    .line 897
    const/high16 v0, 0x240000

    new-array v0, v0, [B

    .line 898
    nop

    .line 899
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0x300

    if-ge v2, v3, :cond_1

    .line 900
    add-int/lit8 v3, v2, 0x30

    mul-int/lit16 v3, v3, 0x460

    add-int/lit8 v3, v3, 0x30

    .line 901
    mul-int/lit16 v4, v2, 0x400

    .line 902
    move v5, v1

    :goto_1
    const/16 v6, 0x400

    if-ge v5, v6, :cond_0

    .line 903
    add-int v6, v3, v5

    add-int v7, v4, v5

    mul-int/lit8 v7, v7, 0x3

    const v8, 0xec400

    invoke-static {p0, v6, v8, v0, v7}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->putDecRgb3(Ljava/nio/FloatBuffer;II[BI)V

    .line 902
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 899
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 906
    :cond_1
    return-object v0
.end method

.method private static downsample4x4Box([B[B)V
    .registers 17

    .line 607
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0x300

    if-ge v1, v2, :cond_3

    .line 608
    shl-int/lit8 v2, v1, 0x2

    .line 609
    mul-int/lit16 v3, v1, 0x400

    .line 610
    move v4, v0

    :goto_1
    const/16 v5, 0x400

    if-ge v4, v5, :cond_2

    .line 611
    shl-int/lit8 v5, v4, 0x2

    .line 612
    nop

    .line 613
    nop

    .line 614
    nop

    .line 615
    move v6, v0

    move v7, v6

    move v8, v7

    move v9, v8

    :goto_2
    const/4 v10, 0x4

    if-ge v6, v10, :cond_1

    .line 616
    add-int v11, v2, v6

    mul-int/lit16 v11, v11, 0x1000

    add-int/2addr v11, v5

    .line 617
    move v12, v0

    :goto_3
    if-ge v12, v10, :cond_0

    .line 618
    add-int v13, v11, v12

    mul-int/lit8 v13, v13, 0x3

    .line 619
    aget-byte v14, p0, v13

    and-int/lit16 v14, v14, 0xff

    add-int/2addr v7, v14

    .line 620
    add-int/lit8 v14, v13, 0x1

    aget-byte v14, p0, v14

    and-int/lit16 v14, v14, 0xff

    add-int/2addr v8, v14

    .line 621
    add-int/lit8 v13, v13, 0x2

    aget-byte v13, p0, v13

    and-int/lit16 v13, v13, 0xff

    add-int/2addr v9, v13

    .line 617
    add-int/lit8 v12, v12, 0x1

    goto :goto_3

    .line 615
    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 624
    :cond_1
    add-int v5, v3, v4

    mul-int/lit8 v5, v5, 0x3

    .line 625
    add-int/lit8 v7, v7, 0x8

    ushr-int/lit8 v6, v7, 0x4

    int-to-byte v6, v6

    aput-byte v6, p1, v5

    .line 626
    add-int/lit8 v6, v5, 0x1

    add-int/lit8 v8, v8, 0x8

    ushr-int/lit8 v7, v8, 0x4

    int-to-byte v7, v7

    aput-byte v7, p1, v6

    .line 627
    add-int/lit8 v5, v5, 0x2

    add-int/lit8 v9, v9, 0x8

    ushr-int/lit8 v6, v9, 0x4

    int-to-byte v6, v6

    aput-byte v6, p1, v5

    .line 610
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 607
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 630
    :cond_3
    return-void
.end method

.method private static drawRotatedBack(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Z)V
    .registers 6

    .line 251
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 252
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    .line 253
    const/4 v2, 0x0

    if-eqz p2, :cond_0

    .line 254
    const/high16 p2, 0x42b40000    # 90.0f

    invoke-virtual {v1, p2}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 255
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v1, p1, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_0

    .line 257
    :cond_0
    const/high16 p2, -0x3d4c0000    # -90.0f

    invoke-virtual {v1, p2}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 258
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v1, v2, p1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 260
    :goto_0
    const/4 p1, 0x0

    invoke-virtual {v0, p0, v1, p1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 261
    return-void
.end method

.method private static drawScaledBack(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
    .registers 7

    .line 282
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 283
    new-instance v1, Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    const/4 v4, 0x0

    invoke-direct {v1, v4, v4, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 284
    new-instance v2, Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    invoke-direct {v2, v4, v4, v3, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 285
    const/4 p1, 0x0

    invoke-virtual {v0, p0, v1, v2, p1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 286
    return-void
.end method

.method private static encU8(B)F
    .registers 2

    .line 594
    and-int/lit16 p0, p0, 0xff

    int-to-float p0, p0

    const/high16 v0, 0x43000000    # 128.0f

    sub-float/2addr p0, v0

    const v0, 0x3c008081

    mul-float/2addr p0, v0

    return p0
.end method

.method private static encodeAlphaToMaskQ(F)F
    .registers 2

    .line 562
    const/high16 v0, 0x437f0000    # 255.0f

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 563
    if-gez p0, :cond_0

    .line 564
    const/4 p0, 0x0

    goto :goto_0

    .line 565
    :cond_0
    const/16 v0, 0xff

    if-le p0, v0, :cond_1

    .line 566
    move p0, v0

    .line 568
    :cond_1
    :goto_0
    int-to-float p0, p0

    const/high16 v0, 0x43000000    # 128.0f

    sub-float/2addr p0, v0

    const v0, 0x3c008081

    mul-float/2addr p0, v0

    return p0
.end method

.method static extractOutputFloatBuffer(Ljava/lang/Object;)Ljava/nio/FloatBuffer;
    .registers 8

    .line 1109
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "ai.onnxruntime.OrtSession$Result"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "get"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    .line 1110
    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v6

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1111
    if-nez p0, :cond_0

    .line 1112
    return-object v0

    .line 1114
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getFloatBuffer"

    new-array v3, v6, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v6, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1115
    instance-of v1, p0, Ljava/nio/FloatBuffer;

    if-eqz v1, :cond_1

    .line 1116
    check-cast p0, Ljava/nio/FloatBuffer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 1120
    :cond_1
    goto :goto_0

    .line 1118
    :catchall_0
    move-exception p0

    .line 1119
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "extractOutputFloatBuffer fail: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "StyleOrtExecutor"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1121
    :goto_0
    return-object v0
.end method

.method private static extractPaddedBig(Landroid/graphics/Bitmap;IIII[B)V
    .registers 6

    .line 322
    invoke-static/range {p0 .. p5}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->copyBitmapRows(Landroid/graphics/Bitmap;IIII[B)V

    .line 323
    const/16 p0, 0x1000

    if-ne p1, p0, :cond_0

    const/16 p0, 0xc00

    if-eq p2, p0, :cond_1

    .line 324
    :cond_0
    invoke-static {p1, p2, p3, p4, p5}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->fillReflect101Borders(IIII[B)V

    .line 326
    :cond_1
    return-void
.end method

.method static fillColorfixTileClean([B[B[BLjava/nio/FloatBuffer;II[F)V
    .registers 23

    .line 1000
    move-object/from16 v0, p3

    move/from16 v1, p4

    const v2, 0x1b1800

    move-object/from16 v11, p6

    .line 1001
    nop

    .line 1002
    add-int/lit8 v12, v1, -0x10

    .line 1003
    add-int/lit8 v13, p5, -0x10

    .line 1004
    const/4 v14, 0x0

    move v15, v14

    :goto_0
    const/16 v3, 0x220

    if-ge v15, v3, :cond_3

    .line 1005
    add-int v3, v12, v15

    .line 1006
    mul-int/lit16 v8, v15, 0x220

    .line 1007
    if-ltz v3, :cond_2

    const/16 v4, 0xc00

    if-lt v3, v4, :cond_0

    goto :goto_1

    .line 1011
    :cond_0
    ushr-int/lit8 v4, v3, 0x2

    mul-int/lit16 v4, v4, 0x400

    .line 1012
    if-ge v3, v1, :cond_1

    .line 1013
    sub-int/2addr v3, v12

    mul-int/lit16 v6, v3, 0x1000

    .line 1014
    const v9, 0x48400

    move-object/from16 v3, p0

    move-object/from16 v5, p2

    move v7, v13

    move-object v10, v11

    invoke-static/range {v3 .. v10}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->fillTileRowArr([BI[BIIII[F)V

    .line 1015
    goto :goto_2

    .line 1016
    :cond_1
    mul-int/lit16 v6, v3, 0x1000

    .line 1017
    const v9, 0x48400

    move-object/from16 v3, p0

    move-object/from16 v5, p1

    move v7, v13

    move-object v10, v11

    invoke-static/range {v3 .. v10}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->fillTileRowArr([BI[BIIII[F)V

    goto :goto_2

    .line 1008
    :cond_2
    :goto_1
    const v3, 0x48400

    invoke-static {v11, v8, v3}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->fillTileRowZeroArr([FII)V

    .line 1009
    nop

    .line 1004
    :goto_2
    add-int/lit8 v15, v15, 0x1

    goto :goto_0

    .line 1020
    :cond_3
    invoke-virtual/range {p3 .. p3}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    .line 1021
    invoke-virtual {v0, v11, v14, v2}, Ljava/nio/FloatBuffer;->put([FII)Ljava/nio/FloatBuffer;

    .line 1022
    invoke-virtual {v0, v14}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 1023
    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->limit(I)Ljava/nio/Buffer;

    .line 1024
    return-void
.end method

.method private static fillMaskAlphaRow([FFILjava/nio/FloatBuffer;)V
    .registers 10

    .line 525
    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int v0, v0

    invoke-static {v0}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->clampSegIdx(I)I

    move-result v0

    .line 526
    add-int/lit8 v1, v0, 0x1

    invoke-static {v1}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->clampSegIdx(I)I

    move-result v1

    .line 527
    invoke-static {p1}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->fracSegCoord(F)F

    move-result p1

    .line 528
    mul-int/lit16 v0, v0, 0x100

    .line 529
    mul-int/lit16 v1, v1, 0x100

    .line 530
    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x460

    if-ge v2, v3, :cond_0

    .line 531
    add-int/lit8 v3, v2, -0x30

    const/16 v4, 0x400

    invoke-static {v3, v4}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->reflect100(II)I

    move-result v3

    .line 532
    int-to-float v3, v3

    const/high16 v4, 0x3f000000    # 0.5f

    add-float/2addr v3, v4

    const/high16 v5, 0x43800000    # 256.0f

    mul-float/2addr v3, v5

    const/high16 v5, 0x44800000    # 1024.0f

    div-float/2addr v3, v5

    sub-float/2addr v3, v4

    .line 533
    invoke-static {p0, v0, v1, p1, v3}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sampleAlphaBilinear([FIIFF)F

    move-result v3

    .line 534
    add-int v4, p2, v2

    invoke-static {v3}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->encodeAlphaToMaskQ(F)F

    move-result v3

    invoke-virtual {p3, v4, v3}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 530
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 536
    :cond_0
    return-void
.end method

.method private static fillMaskFromAlphas256([FLjava/nio/FloatBuffer;)V
    .registers 7

    .line 494
    invoke-virtual {p1}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    .line 495
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0x360

    if-ge v1, v2, :cond_0

    .line 496
    add-int/lit8 v2, v1, -0x30

    const/16 v3, 0x300

    invoke-static {v2, v3}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->reflect100(II)I

    move-result v2

    .line 497
    int-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v2, v3

    const/high16 v4, 0x43800000    # 256.0f

    mul-float/2addr v2, v4

    const/high16 v4, 0x44400000    # 768.0f

    div-float/2addr v2, v4

    sub-float/2addr v2, v3

    .line 498
    mul-int/lit16 v3, v1, 0x460

    invoke-static {p0, v2, v3, p1}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->fillMaskAlphaRow([FFILjava/nio/FloatBuffer;)V

    .line 495
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 500
    :cond_0
    invoke-virtual {p1, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 501
    const p0, 0xec400

    invoke-virtual {p1, p0}, Ljava/nio/FloatBuffer;->limit(I)Ljava/nio/Buffer;

    .line 502
    return-void
.end method

.method private static fillMaskFromSelfieSeg(Ljava/lang/String;Z[BLjava/nio/FloatBuffer;)Z
    .registers 7

    .line 407
    const/high16 v0, 0xc0000

    const/4 v1, 0x0

    :try_start_0
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 408
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    .line 409
    invoke-static {p2, v0}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->fillSegInput256([BLjava/nio/FloatBuffer;)V

    .line 410
    invoke-static {p0, p1, v0}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->runSegSession(Ljava/lang/String;ZLjava/nio/FloatBuffer;)[F

    move-result-object p0

    .line 411
    if-eqz p0, :cond_1

    array-length p1, p0

    const/high16 p2, 0x10000

    if-ge p1, p2, :cond_0

    goto :goto_0

    .line 414
    :cond_0
    invoke-static {p0, p3}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->fillMaskFromAlphas256([FLjava/nio/FloatBuffer;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 415
    const/4 p0, 0x1

    return p0

    .line 412
    :cond_1
    :goto_0
    return v1

    .line 416
    :catchall_0
    move-exception p0

    .line 417
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "selfie_seg fallback to zero mask: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "StyleOrtExecutor"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 418
    return v1
.end method

.method private static fillMaskZero(Ljava/nio/FloatBuffer;)V
    .registers 4

    .line 598
    invoke-virtual {p0}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    .line 599
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const v2, 0xec400

    if-ge v1, v2, :cond_0

    .line 600
    const v2, -0x407f7f7f

    invoke-virtual {p0, v1, v2}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 599
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 602
    :cond_0
    invoke-virtual {p0, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 603
    invoke-virtual {p0, v2}, Ljava/nio/FloatBuffer;->limit(I)Ljava/nio/Buffer;

    .line 604
    return-void
.end method

.method private static fillReflect101Borders(IIII[B)V
    .registers 12

    .line 346
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p1, :cond_2

    .line 347
    add-int v2, v1, p2

    const/16 v3, 0x1000

    mul-int/2addr v2, v3

    .line 348
    move v4, v0

    :goto_1
    if-ge v4, p3, :cond_0

    .line 349
    sub-int v5, v4, p3

    invoke-static {v5, p0}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->reflect101(II)I

    move-result v5

    add-int/2addr v5, p3

    .line 350
    add-int/2addr v5, v2

    mul-int/lit8 v5, v5, 0x3

    add-int v6, v2, v4

    mul-int/lit8 v6, v6, 0x3

    invoke-static {p4, v5, v6}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->copyRgb3([BII)V

    .line 348
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 352
    :cond_0
    add-int v4, p3, p0

    :goto_2
    if-ge v4, v3, :cond_1

    .line 353
    sub-int v5, v4, p3

    invoke-static {v5, p0}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->reflect101(II)I

    move-result v5

    add-int/2addr v5, p3

    .line 354
    add-int/2addr v5, v2

    mul-int/lit8 v5, v5, 0x3

    add-int v6, v2, v4

    mul-int/lit8 v6, v6, 0x3

    invoke-static {p4, v5, v6}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->copyRgb3([BII)V

    .line 352
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 346
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 358
    :cond_2
    nop

    .line 359
    nop

    :goto_3
    const/16 p0, 0x3000

    if-ge v0, p2, :cond_3

    .line 360
    sub-int p3, v0, p2

    invoke-static {p3, p1}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->reflect101(II)I

    move-result p3

    add-int/2addr p3, p2

    .line 361
    mul-int/2addr p3, p0

    mul-int/lit16 v1, v0, 0x3000

    invoke-static {p4, p3, p4, v1, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 359
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 363
    :cond_3
    add-int p3, p2, p1

    :goto_4
    const/16 v0, 0xc00

    if-ge p3, v0, :cond_4

    .line 364
    sub-int v0, p3, p2

    invoke-static {v0, p1}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->reflect101(II)I

    move-result v0

    add-int/2addr v0, p2

    .line 365
    mul-int/2addr v0, p0

    mul-int/lit16 v1, p3, 0x3000

    invoke-static {p4, v0, p4, v1, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 363
    add-int/lit8 p3, p3, 0x1

    goto :goto_4

    .line 367
    :cond_4
    return-void
.end method

.method private static fillSegInput256([BLjava/nio/FloatBuffer;)V
    .registers 18

    .line 424
    move-object/from16 v0, p1

    invoke-virtual/range {p1 .. p1}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    .line 425
    nop

    .line 426
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0x100

    if-ge v2, v3, :cond_3

    .line 427
    mul-int/lit8 v4, v2, 0x3

    .line 428
    mul-int/lit16 v5, v2, 0x100

    .line 429
    move v6, v1

    :goto_1
    if-ge v6, v3, :cond_2

    .line 430
    shl-int/lit8 v7, v6, 0x2

    .line 431
    nop

    .line 432
    nop

    .line 433
    nop

    .line 434
    move v8, v1

    move v9, v8

    move v10, v9

    move v11, v10

    :goto_2
    const/4 v12, 0x3

    if-ge v8, v12, :cond_1

    .line 435
    add-int v13, v4, v8

    mul-int/lit16 v13, v13, 0x400

    add-int/2addr v13, v7

    .line 436
    move v14, v1

    :goto_3
    const/4 v15, 0x4

    if-ge v14, v15, :cond_0

    .line 437
    add-int v15, v13, v14

    mul-int/2addr v15, v12

    .line 438
    aget-byte v3, p0, v15

    and-int/lit16 v3, v3, 0xff

    add-int/2addr v9, v3

    .line 439
    add-int/lit8 v3, v15, 0x1

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    add-int/2addr v10, v3

    .line 440
    add-int/lit8 v15, v15, 0x2

    aget-byte v3, p0, v15

    and-int/lit16 v3, v3, 0xff

    add-int/2addr v11, v3

    .line 436
    add-int/lit8 v14, v14, 0x1

    const/16 v3, 0x100

    goto :goto_3

    .line 434
    :cond_0
    add-int/lit8 v8, v8, 0x1

    const/16 v3, 0x100

    goto :goto_2

    .line 443
    :cond_1
    add-int v3, v5, v6

    .line 444
    add-int/lit8 v9, v9, 0x6

    div-int/lit8 v9, v9, 0xc

    int-to-float v7, v9

    const/high16 v8, 0x42ff0000    # 127.5f

    sub-float/2addr v7, v8

    const v9, 0x3c008081

    mul-float/2addr v7, v9

    invoke-virtual {v0, v3, v7}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 445
    const/high16 v7, 0x10000

    add-int/2addr v7, v3

    add-int/lit8 v10, v10, 0x6

    div-int/lit8 v10, v10, 0xc

    int-to-float v10, v10

    sub-float/2addr v10, v8

    mul-float/2addr v10, v9

    invoke-virtual {v0, v7, v10}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 446
    const/high16 v7, 0x20000

    add-int/2addr v7, v3

    add-int/lit8 v11, v11, 0x6

    div-int/lit8 v11, v11, 0xc

    int-to-float v3, v11

    sub-float/2addr v3, v8

    mul-float/2addr v3, v9

    invoke-virtual {v0, v7, v3}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 429
    add-int/lit8 v6, v6, 0x1

    const/16 v3, 0x100

    goto :goto_1

    .line 426
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 449
    :cond_3
    invoke-virtual {v0, v1}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 450
    const/high16 v1, 0x30000

    invoke-virtual {v0, v1}, Ljava/nio/FloatBuffer;->limit(I)Ljava/nio/Buffer;

    .line 451
    return-void
.end method

.method private static fillStyleInputs([BLjava/lang/String;ZLjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;)Ljava/lang/String;
    .registers 6

    .line 395
    const/high16 v0, 0x240000

    new-array v0, v0, [B

    .line 396
    invoke-static {p0, v0}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->downsample4x4Box([B[B)V

    .line 397
    invoke-static {v0, p3}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->fillStyleRgb([BLjava/nio/FloatBuffer;)V

    .line 398
    if-eqz p1, :cond_0

    invoke-static {p1, p2, v0, p4}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->fillMaskFromSelfieSeg(Ljava/lang/String;Z[BLjava/nio/FloatBuffer;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 399
    const-string p0, "selfie"

    return-object p0

    .line 401
    :cond_0
    invoke-static {p4}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->fillMaskZero(Ljava/nio/FloatBuffer;)V

    .line 402
    const-string p0, "zero"

    return-object p0
.end method

.method private static fillStyleRgb([BLjava/nio/FloatBuffer;)V
    .registers 7

    .line 572
    invoke-virtual {p1}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    .line 573
    nop

    .line 574
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0x360

    if-ge v1, v2, :cond_0

    .line 575
    add-int/lit8 v2, v1, -0x30

    const/16 v3, 0x300

    invoke-static {v2, v3}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->reflect100(II)I

    move-result v2

    .line 576
    mul-int/lit16 v2, v2, 0x400

    mul-int/lit16 v3, v1, 0x460

    const v4, 0xec400

    invoke-static {p0, v2, v3, v4, p1}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->fillStyleRgbRow([BIIILjava/nio/FloatBuffer;)V

    .line 574
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 578
    :cond_0
    invoke-virtual {p1, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 579
    const p0, 0x2c4c00

    invoke-virtual {p1, p0}, Ljava/nio/FloatBuffer;->limit(I)Ljava/nio/Buffer;

    .line 580
    return-void
.end method

.method private static fillStyleRgbRow([BIIILjava/nio/FloatBuffer;)V
    .registers 10

    .line 583
    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x460

    if-ge v0, v1, :cond_0

    .line 584
    add-int/lit8 v1, v0, -0x30

    const/16 v2, 0x400

    invoke-static {v1, v2}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->reflect100(II)I

    move-result v1

    .line 585
    add-int/2addr v1, p1

    mul-int/lit8 v1, v1, 0x3

    .line 586
    add-int v2, p2, v0

    .line 587
    aget-byte v3, p0, v1

    invoke-static {v3}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->encU8(B)F

    move-result v3

    invoke-virtual {p4, v2, v3}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 588
    add-int v3, p3, v2

    add-int/lit8 v4, v1, 0x1

    aget-byte v4, p0, v4

    invoke-static {v4}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->encU8(B)F

    move-result v4

    invoke-virtual {p4, v3, v4}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 589
    mul-int/lit8 v3, p3, 0x2

    add-int/2addr v3, v2

    add-int/lit8 v1, v1, 0x2

    aget-byte v1, p0, v1

    invoke-static {v1}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->encU8(B)F

    move-result v1

    invoke-virtual {p4, v3, v1}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 583
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 591
    :cond_0
    return-void
.end method

.method private static fillTileRowArr([BI[BIIII[F)V
    .registers 19

    .line 1029
    sget-object v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->ENC_LUT:[F

    .line 1030
    nop

    .line 1031
    mul-int/lit8 v1, p6, 0x2

    .line 1032
    mul-int/lit8 v2, p6, 0x3

    .line 1033
    mul-int/lit8 v3, p6, 0x4

    .line 1034
    mul-int/lit8 v4, p6, 0x5

    .line 1035
    const/4 v5, 0x0

    :goto_0
    const/16 v6, 0x220

    if-ge v5, v6, :cond_2

    .line 1036
    add-int v6, p4, v5

    .line 1037
    add-int v7, p5, v5

    .line 1038
    if-ltz v6, :cond_1

    const/16 v8, 0x1000

    if-lt v6, v8, :cond_0

    goto :goto_1

    .line 1046
    :cond_0
    ushr-int/lit8 v8, v6, 0x2

    add-int/2addr v8, p1

    mul-int/lit8 v8, v8, 0x3

    .line 1047
    add-int/2addr v6, p3

    mul-int/lit8 v6, v6, 0x3

    .line 1048
    aget-byte v9, p0, v8

    and-int/lit16 v9, v9, 0xff

    aget v9, v0, v9

    aput v9, p7, v7

    .line 1049
    add-int v9, p6, v7

    add-int/lit8 v10, v8, 0x1

    aget-byte v10, p0, v10

    and-int/lit16 v10, v10, 0xff

    aget v10, v0, v10

    aput v10, p7, v9

    .line 1050
    add-int v9, v1, v7

    add-int/lit8 v8, v8, 0x2

    aget-byte v8, p0, v8

    and-int/lit16 v8, v8, 0xff

    aget v8, v0, v8

    aput v8, p7, v9

    .line 1051
    add-int v8, v2, v7

    aget-byte v9, p2, v6

    and-int/lit16 v9, v9, 0xff

    aget v9, v0, v9

    aput v9, p7, v8

    .line 1052
    add-int v8, v3, v7

    add-int/lit8 v9, v6, 0x1

    aget-byte v9, p2, v9

    and-int/lit16 v9, v9, 0xff

    aget v9, v0, v9

    aput v9, p7, v8

    .line 1053
    add-int/2addr v7, v4

    add-int/lit8 v6, v6, 0x2

    aget-byte v6, p2, v6

    and-int/lit16 v6, v6, 0xff

    aget v6, v0, v6

    aput v6, p7, v7

    goto :goto_2

    .line 1039
    :cond_1
    :goto_1
    const v6, -0x407f7f7f

    aput v6, p7, v7

    .line 1040
    add-int v8, p6, v7

    aput v6, p7, v8

    .line 1041
    add-int v8, v1, v7

    aput v6, p7, v8

    .line 1042
    add-int v8, v2, v7

    aput v6, p7, v8

    .line 1043
    add-int v8, v3, v7

    aput v6, p7, v8

    .line 1044
    add-int/2addr v7, v4

    aput v6, p7, v7

    .line 1035
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 1056
    :cond_2
    return-void
.end method

.method private static fillTileRowZeroArr([FII)V
    .registers 11

    .line 1059
    nop

    .line 1060
    mul-int/lit8 v0, p2, 0x2

    .line 1061
    mul-int/lit8 v1, p2, 0x3

    .line 1062
    mul-int/lit8 v2, p2, 0x4

    .line 1063
    mul-int/lit8 v3, p2, 0x5

    .line 1064
    const/4 v4, 0x0

    :goto_0
    const/16 v5, 0x220

    if-ge v4, v5, :cond_0

    .line 1065
    add-int v5, p1, v4

    .line 1066
    const v6, -0x407f7f7f

    aput v6, p0, v5

    .line 1067
    add-int v7, p2, v5

    aput v6, p0, v7

    .line 1068
    add-int v7, v0, v5

    aput v6, p0, v7

    .line 1069
    add-int v7, v1, v5

    aput v6, p0, v7

    .line 1070
    add-int v7, v2, v5

    aput v6, p0, v7

    .line 1071
    add-int/2addr v5, v3

    aput v6, p0, v5

    .line 1064
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1073
    :cond_0
    return-void
.end method

.method private static formatEpTag(ZZ)Ljava/lang/String;
    .registers 2

    .line 744
    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    .line 745
    const-string p0, "nnapi+xnn"

    return-object p0

    .line 747
    :cond_0
    if-eqz p0, :cond_1

    .line 748
    const-string p0, "nnapi"

    return-object p0

    .line 750
    :cond_1
    if-eqz p1, :cond_2

    .line 751
    const-string p0, "xnn"

    return-object p0

    .line 753
    :cond_2
    const-string p0, "cpu"

    return-object p0
.end method

.method private static fracSegCoord(F)F
    .registers 3

    .line 518
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-ltz v1, :cond_1

    const/high16 v1, 0x437f0000    # 255.0f

    cmpl-float v1, p0, v1

    if-ltz v1, :cond_0

    goto :goto_0

    .line 521
    :cond_0
    float-to-double v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-float v0, v0

    sub-float/2addr p0, v0

    return p0

    .line 519
    :cond_1
    :goto_0
    return v0
.end method

.method static isOutputSane(Ljava/nio/FloatBuffer;I)Z
    .registers 8

    .line 820
    const/4 v0, 0x0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/nio/FloatBuffer;->limit()I

    move-result v1

    if-ge v1, p1, :cond_0

    goto :goto_1

    .line 823
    :cond_0
    div-int/lit8 v1, p1, 0x40

    .line 824
    const/4 v2, 0x1

    if-ge v1, v2, :cond_1

    .line 825
    move v1, v2

    .line 827
    :cond_1
    nop

    .line 828
    move v3, v0

    move v4, v3

    :goto_0
    if-ge v3, p1, :cond_3

    .line 829
    invoke-static {p0, v3}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->checkSampleAt(Ljava/nio/FloatBuffer;I)I

    move-result v5

    .line 830
    if-gez v5, :cond_2

    .line 831
    return v0

    .line 833
    :cond_2
    add-int/2addr v4, v5

    .line 828
    add-int/2addr v3, v1

    goto :goto_0

    .line 835
    :cond_3
    if-lez v4, :cond_4

    move v0, v2

    :cond_4
    return v0

    .line 821
    :cond_5
    :goto_1
    return v0
.end method

.method private static isRotCcw(Landroid/content/Context;)Z
    .registers 2

    .line 126
    const-string v0, "ort_rot_cw.flag"

    invoke-static {p0, v0}, Lorg/haotian/leicaport/CasOrtSupport;->hasFlag(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 127
    const/4 p0, 0x0

    return p0

    .line 129
    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private static logOrtOk(Ljava/lang/String;IIZLjava/lang/String;IJJJ)V
    .registers 14

    .line 507
    nop

    .line 508
    if-eqz p3, :cond_0

    .line 509
    const-string p3, "ccw"

    goto :goto_0

    .line 508
    :cond_0
    const-string p3, "cw"

    .line 511
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ORT_OK model="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " size="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "x"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " rot="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " mask="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " ep="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object p1, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sLastEp:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " thr="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget p1, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sLastThr:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " par="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " styleMs="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p6, p7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " colorfixMs="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p8, p9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " totalMs="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p10, p11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "StyleOrtExecutor"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 515
    return-void
.end method

.method static onColorfixTileDone()V
    .registers 2

    .line 68
    sget-object v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sTileDone:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    .line 69
    sget v1, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sTileTotal:I

    .line 70
    if-gtz v1, :cond_0

    .line 71
    const/16 v1, 0x30

    .line 73
    :cond_0
    mul-int/lit8 v0, v0, 0x20

    div-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x32

    .line 74
    const/16 v1, 0x52

    if-le v0, v1, :cond_1

    .line 75
    move v0, v1

    .line 77
    :cond_1
    invoke-static {v0}, Lorg/haotian/leicaport/CasOrtSupport;->progress(I)V

    .line 78
    return-void
.end method

.method private static putDecRgb3(Ljava/nio/FloatBuffer;II[BI)V
    .registers 7

    .line 891
    invoke-virtual {p0, p1}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v0

    invoke-static {v0}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->clampDec(F)B

    move-result v0

    aput-byte v0, p3, p4

    .line 892
    add-int/lit8 v0, p4, 0x1

    add-int v1, p2, p1

    invoke-virtual {p0, v1}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v1

    invoke-static {v1}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->clampDec(F)B

    move-result v1

    aput-byte v1, p3, v0

    .line 893
    add-int/lit8 p4, p4, 0x2

    mul-int/lit8 p2, p2, 0x2

    add-int/2addr p2, p1

    invoke-virtual {p0, p2}, Ljava/nio/FloatBuffer;->get(I)F

    move-result p0

    invoke-static {p0}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->clampDec(F)B

    move-result p0

    aput-byte p0, p3, p4

    .line 894
    return-void
.end method

.method private static queryProvidersOnce(Ljava/lang/Class;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 704
    :try_start_0
    const-string v0, "getAvailableProviders"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {p0, v0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-array v0, v1, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 705
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 706
    sget-boolean v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sProvidersLogged:Z

    if-nez v0, :cond_0

    .line 707
    const/4 v0, 0x1

    sput-boolean v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sProvidersLogged:Z

    .line 708
    const-string v0, "StyleOrtExecutor"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ORT_PROVIDERS="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 710
    :cond_0
    return-object p0

    .line 711
    :catchall_0
    move-exception p0

    .line 712
    const-string p0, ""

    return-object p0
.end method

.method static reflect100(II)I
    .registers 4

    .line 306
    const/4 v0, 0x1

    if-gt p1, v0, :cond_0

    .line 307
    const/4 p0, 0x0

    return p0

    .line 309
    :cond_0
    :goto_0
    if-ltz p0, :cond_2

    if-lt p0, p1, :cond_1

    goto :goto_1

    .line 317
    :cond_1
    return p0

    .line 310
    :cond_2
    :goto_1
    if-gez p0, :cond_3

    .line 311
    neg-int p0, p0

    sub-int/2addr p0, v0

    .line 313
    :cond_3
    if-lt p0, p1, :cond_0

    .line 314
    mul-int/lit8 v1, p1, 0x2

    sub-int/2addr v1, v0

    sub-int p0, v1, p0

    goto :goto_0
.end method

.method static reflect101(II)I
    .registers 3

    .line 290
    const/4 v0, 0x1

    if-gt p1, v0, :cond_0

    .line 291
    const/4 p0, 0x0

    return p0

    .line 293
    :cond_0
    :goto_0
    if-ltz p0, :cond_2

    if-lt p0, p1, :cond_1

    goto :goto_1

    .line 301
    :cond_1
    return p0

    .line 294
    :cond_2
    :goto_1
    if-gez p0, :cond_3

    .line 295
    neg-int p0, p0

    .line 297
    :cond_3
    if-lt p0, p1, :cond_0

    .line 298
    mul-int/lit8 v0, p1, 0x2

    add-int/lit8 v0, v0, -0x2

    sub-int p0, v0, p0

    goto :goto_0
.end method

.method private static resolveParWorkers(Landroid/content/Context;)I
    .registers 2

    .line 119
    const-string v0, "ort_par2.flag"

    invoke-static {p0, v0}, Lorg/haotian/leicaport/CasOrtSupport;->hasFlag(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 120
    const/4 p0, 0x2

    return p0

    .line 122
    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private static resolveSegPath(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 133
    const-string v0, "ort_mask_off.flag"

    invoke-static {p0, v0}, Lorg/haotian/leicaport/CasOrtSupport;->hasFlag(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 134
    return-object v1

    .line 136
    :cond_0
    const-string v0, "selfie_seg.onnx"

    invoke-static {p0, v0}, Lorg/haotian/leicaport/cpu/OrtModelAssets;->modelFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 137
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 138
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 140
    :cond_1
    return-object v1
.end method

.method private static rotate90(Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;
    .registers 9

    .line 241
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    .line 242
    if-eqz p1, :cond_0

    .line 243
    const/high16 p1, -0x3d4c0000    # -90.0f

    invoke-virtual {v5, p1}, Landroid/graphics/Matrix;->setRotate(F)V

    goto :goto_0

    .line 245
    :cond_0
    const/high16 p1, 0x42b40000    # 90.0f

    invoke-virtual {v5, p1}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 247
    :goto_0
    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const/4 v6, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private static awaitWorker(Ljava/lang/Thread;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .registers 5

    const/4 v0, 0x0
    :join_again
    :try_start_join
    invoke-virtual {p0}, Ljava/lang/Thread;->join()V
    :try_end_join
    .catch Ljava/lang/InterruptedException; {:try_start_join .. :try_end_join} :join_interrupted

    if-eqz v0, :join_done
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V
    :join_done
    return-void

    :join_interrupted
    move-exception v1
    const/4 v0, 0x1
    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
    goto :join_again
.end method

.method private static createSessionClosingOptions(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    :try_start_create
    const-string v0, "createSession"
    const/4 v1, 0x2
    new-array v1, v1, [Ljava/lang/Class;
    const-class v2, Ljava/lang/String;
    const/4 v3, 0x0
    aput-object v2, v1, v3
    const/4 v2, 0x1
    aput-object p1, v1, v2
    invoke-virtual {p0, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
    filled-new-array {p3, p4}, [Ljava/lang/Object;
    move-result-object v1
    invoke-virtual {v0, p2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    :try_end_create
    .catchall {:try_start_create .. :try_end_create} :create_failed

    invoke-static {p4}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V
    return-object v0

    :create_failed
    move-exception v0
    invoke-static {p4}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V
    throw v0
.end method

.method private static createColorfixScratch(I)[[F
    .registers 4
    const/4 v1, 0x4
    new-array v0, v1, [[F
    const v1, 0x1b1800
    new-array v2, v1, [F
    const/4 v1, 0x0
    aput-object v2, v0, v1
    const v1, 0xd8c00
    new-array v2, v1, [F
    const/4 v1, 0x1
    aput-object v2, v0, v1
    const/4 v1, 0x2
    if-lt p0, v1, :scratch_done
    const v1, 0x1b1800
    new-array v2, v1, [F
    const/4 v1, 0x2
    aput-object v2, v0, v1
    const v1, 0xd8c00
    new-array v2, v1, [F
    const/4 v1, 0x3
    aput-object v2, v0, v1
    :scratch_done
    return-object v0
.end method

.method private static resetColorfixTiming()V
    .registers 3
    const-wide/16 v1, 0x0
    sget-object v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sTileFillNs:Ljava/util/concurrent/atomic/AtomicLong;
    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V
    sget-object v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sTileRunNs:Ljava/util/concurrent/atomic/AtomicLong;
    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V
    sget-object v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sTileWriteNs:Ljava/util/concurrent/atomic/AtomicLong;
    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V
    sput-wide v1, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sColorfixReadyNs:J
    invoke-static {}, Ljava/lang/System;->nanoTime()J
    move-result-wide v0
    sput-wide v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sColorfixStartNs:J
    return-void
.end method

.method private static markColorfixReady()V
    .registers 2
    invoke-static {}, Ljava/lang/System;->nanoTime()J
    move-result-wide v0
    sput-wide v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sColorfixReadyNs:J
    return-void
.end method

.method static recordTileStage(IJ)V
    .registers 5
    if-eqz p0, :stage_fill
    const/4 v0, 0x1
    if-eq p0, v0, :stage_run
    sget-object v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sTileWriteNs:Ljava/util/concurrent/atomic/AtomicLong;
    goto :record_stage
    :stage_fill
    sget-object v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sTileFillNs:Ljava/util/concurrent/atomic/AtomicLong;
    goto :record_stage
    :stage_run
    sget-object v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sTileRunNs:Ljava/util/concurrent/atomic/AtomicLong;
    :record_stage
    invoke-virtual {v0, p1, p2}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J
    return-void
.end method

.method private static logColorfixTiming()V
    .registers 8
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "COLORFIX_PROFILE tiles="
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    sget-object v4, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sTileDone:Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I
    move-result v7
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-wide/32 v5, 0xf4240
    const-string v1, " fillMs="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    sget-object v4, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sTileFillNs:Ljava/util/concurrent/atomic/AtomicLong;
    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicLong;->get()J
    move-result-wide v2
    div-long/2addr v2, v5
    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    const-string v1, " runMs="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    sget-object v4, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sTileRunNs:Ljava/util/concurrent/atomic/AtomicLong;
    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicLong;->get()J
    move-result-wide v2
    div-long/2addr v2, v5
    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    const-string v1, " writeMs="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    sget-object v4, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sTileWriteNs:Ljava/util/concurrent/atomic/AtomicLong;
    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicLong;->get()J
    move-result-wide v2
    div-long/2addr v2, v5
    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    const-string v1, " prepareMs="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    sget-wide v2, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sColorfixReadyNs:J
    sget-wide v4, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sColorfixStartNs:J
    sub-long/2addr v2, v4
    const-wide/32 v5, 0xf4240
    div-long/2addr v2, v5
    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    const-string v1, " wallMs="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-static {}, Ljava/lang/System;->nanoTime()J
    move-result-wide v2
    sget-wide v4, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sColorfixStartNs:J
    sub-long/2addr v2, v4
    const-wide/32 v5, 0xf4240
    div-long/2addr v2, v5
    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "StyleOrtExecutor"
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

.method private static runColorfixRow(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;[J[B[B[B[BLjava/nio/FloatBuffer;III[[F)Z
    .registers 39

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;
    const/4 v1, 0x0
    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V
    new-instance v18, Ljava/util/concurrent/atomic/AtomicBoolean;
    move-object/from16 v2, v18
    invoke-direct {v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V
    const/16 v20, 0x0
    move-object/from16 v21, p13

    :try_start_row
    new-instance v19, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;
    move-object/from16 v1, v19
    move-object/from16 v2, p0
    move-object/from16 v3, p1
    move-object/from16 v4, p2
    move-object/from16 v5, p3
    move-object/from16 v6, p4
    move-object/from16 v7, p5
    move-object/from16 v8, p6
    move-object/from16 v9, p7
    move-object/from16 v10, p8
    move/from16 v11, p10
    move/from16 v12, p11
    move-object v13, v0
    move-object/from16 v14, v18
    move-object/from16 v15, p9
    const/16 v23, 0x0
    aget-object v16, v21, v23
    const/16 v23, 0x1
    aget-object v17, v21, v23
    invoke-direct/range {v1 .. v17}, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;[J[B[B[B[BIILjava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/nio/FloatBuffer;[F[F)V

    const/4 v1, 0x2
    move/from16 v2, p12
    if-lt v2, v1, :run_primary
    new-instance v22, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;
    move-object/from16 v1, v22
    move-object/from16 v2, p0
    move-object/from16 v3, p1
    move-object/from16 v4, p2
    move-object/from16 v5, p3
    move-object/from16 v6, p4
    move-object/from16 v7, p5
    move-object/from16 v8, p6
    move-object/from16 v9, p7
    move-object/from16 v10, p8
    move/from16 v11, p10
    move/from16 v12, p11
    move-object v13, v0
    move-object/from16 v14, v18
    const/4 v15, 0x0
    const/16 v23, 0x2
    aget-object v16, v21, v23
    const/16 v23, 0x3
    aget-object v17, v21, v23
    invoke-direct/range {v1 .. v17}, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;[J[B[B[B[BIILjava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/nio/FloatBuffer;[F[F)V

    new-instance v1, Ljava/lang/Thread;
    move-object/from16 v2, v22
    const-string v3, "OrtColorfixW2"
    invoke-direct {v1, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V
    move-object/from16 v20, v1
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    :run_primary
    invoke-virtual/range {v19 .. v19}, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->run()V
    :try_end_row
    .catchall {:try_start_row .. :try_end_row} :row_failed

    if-eqz v20, :row_joined
    move-object/from16 v1, v20
    move-object/from16 v2, v18
    invoke-static {v1, v2}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->awaitWorker(Ljava/lang/Thread;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    :row_joined
    invoke-virtual/range {v18 .. v18}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z
    move-result v0
    xor-int/lit8 v0, v0, 0x1
    return v0

    # A started secondary worker must finish before its shared session closes.
    :row_failed
    move-exception v24
    if-eqz v20, :row_rethrow
    move-object/from16 v1, v20
    move-object/from16 v2, v18
    const/4 v3, 0x1
    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
    invoke-static {v1, v2}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->awaitWorker(Ljava/lang/Thread;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    :row_rethrow
    throw v24
.end method

.method private static runColorfixSession(Ljava/lang/String;[B[BLjava/nio/FloatBuffer;)Z
    .registers 28

    invoke-static {}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->resetColorfixTiming()V

    .line 911
    sget-boolean v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sAllowXnn:Z

    .line 912
    sget v14, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sParWorkers:I

    .line 913
    nop

    .line 915
    const/4 v15, 0x0

    const/4 v1, 0x0

    :try_start_0
    const-string v2, "ai.onnxruntime.OrtEnvironment"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 916
    const-string v3, "ai.onnxruntime.OrtSession$SessionOptions"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 917
    const-string v4, "ai.onnxruntime.OrtSession"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 918
    const-string v5, "ai.onnxruntime.OnnxTensor"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 920
    const-string v6, "getEnvironment"

    new-array v7, v15, [Ljava/lang/Class;

    invoke-virtual {v2, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v7, v15, [Ljava/lang/Object;

    invoke-virtual {v6, v1, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    .line 921
    invoke-static {v14}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->calcTileIntraThreads(I)I

    move-result v6

    .line 922
    invoke-static {v2, v3, v6, v0}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->buildSessionOptions(Ljava/lang/Class;Ljava/lang/Class;IZ)Ljava/lang/Object;

    move-result-object v0

    .line 923
    const/4 v7, 0x2
    const/4 v12, 0x1
    move-object/from16 v6, p0
    invoke-static {v2, v3, v13, v6, v0}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->createSessionClosingOptions(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v16
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 925
    :try_start_1
    const-string v0, "createTensor"

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Class;

    aput-object v2, v1, v15

    const-class v2, Ljava/nio/FloatBuffer;

    aput-object v2, v1, v12

    const-class v2, [J

    aput-object v2, v1, v7

    invoke-virtual {v5, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 926
    const-string v1, "run"

    new-array v2, v12, [Ljava/lang/Class;

    const-class v3, Ljava/util/Map;

    aput-object v3, v2, v15

    invoke-virtual {v4, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v17

    .line 927
    const/4 v1, 0x4

    new-array v11, v1, [J

    fill-array-data v11, :array_0

    .line 931
    const/high16 v1, 0x30000

    new-array v10, v1, [B

    .line 932
    const/high16 v1, 0x600000

    new-array v9, v1, [B

    .line 933
    nop

    .line 934
    nop

    .line 935
    sget-object v1, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sTileDone:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1, v15}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 936
    const/16 v1, 0x30

    sput v1, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sTileTotal:I

    # Scratch arrays live for this session, rather than one row of eight tiles.
    invoke-static {v14}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->createColorfixScratch(I)[[F
    move-result-object v23
    invoke-static {}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->markColorfixReady()V

    .line 938
    move v8, v15

    :goto_0
    const/16 v1, 0xc00

    if-ge v8, v1, :cond_1

    .line 939
    const/16 v18, 0x8

    move-object v1, v13

    move-object/from16 v2, v16

    move-object v3, v0

    move-object/from16 v4, v17

    move-object v5, v11

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move/from16 p0, v8

    move-object v8, v10

    move-object/from16 v19, v9

    move-object/from16 v20, v10

    move-object/from16 v10, p3

    move-object/from16 v21, v11

    move/from16 v11, p0

    move/from16 v22, v12

    move/from16 v12, v18

    move-object/from16 v18, v13

    move v13, v14

    move-object/from16 v14, v23
    invoke-static/range {v1 .. v14}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->runColorfixRow(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;[J[B[B[B[BLjava/nio/FloatBuffer;III[[F)Z

    move-result v1
    sget v14, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sParWorkers:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 942
    if-nez v1, :cond_0

    .line 943
    nop

    .line 952
    invoke-static/range {v16 .. v16}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 943
    return v15

    .line 945
    :cond_0
    move/from16 v4, p0

    move-object/from16 v1, p2

    move-object/from16 v3, v19

    move-object/from16 v2, v20

    :try_start_2
    invoke-static {v1, v2, v3, v4}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->commitColorfixRow([B[B[BI)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 938
    add-int/lit16 v8, v4, 0x200

    move-object v10, v2

    move-object v9, v3

    move-object/from16 v13, v18

    move-object/from16 v11, v21

    move/from16 v12, v22

    goto :goto_0

    .line 947
    :cond_1
    invoke-static {}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->logColorfixTiming()V
    move/from16 v22, v12

    .line 952
    invoke-static/range {v16 .. v16}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 947
    return v22

    .line 948
    :catchall_0
    move-exception v0

    move-object/from16 v1, v16

    goto :goto_1

    :catchall_1
    move-exception v0

    .line 949
    :goto_1
    :try_start_3
    const-string v2, "StyleOrtExecutor"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "runColorfixSession fail: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 950
    nop

    .line 952
    invoke-static {v1}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 950
    return v15

    .line 952
    :catchall_2
    move-exception v0

    invoke-static {v1}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 953
    throw v0

    nop

    :array_0
    .array-data 8
        0x1
        0x6
        0x220
        0x220
    .end array-data
.end method

.method private static runColorfixWithFallback(Ljava/lang/String;[B[BLjava/nio/FloatBuffer;)Z
    .registers 7

    .line 808
    invoke-static {p0, p1, p2, p3}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->runColorfixSession(Ljava/lang/String;[B[BLjava/nio/FloatBuffer;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 809
    return v1

    .line 811
    :cond_0
    sget-boolean v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sAllowNnapi:Z

    if-eqz v0, :cond_1

    sget-boolean v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sNnapiBroken:Z

    if-nez v0, :cond_1

    .line 812
    const-string v0, "StyleOrtExecutor"

    const-string v2, "NNAPI colorfix failed -> trip circuit breaker & retry XNNPACK/CPU"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 813
    sput-boolean v1, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sNnapiBroken:Z

    .line 814
    invoke-static {p0, p1, p2, p3}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->runColorfixSession(Ljava/lang/String;[B[BLjava/nio/FloatBuffer;)Z

    move-result p0

    return p0

    .line 816
    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private static runPipeline(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 36

    .line 152
    move-object/from16 v1, p0

    move/from16 v4, p5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 153
    nop

    .line 155
    const/4 v13, 0x0

    :try_start_0
    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->getThreadPriority(I)I

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 156
    const/4 v0, -0x1

    :try_start_1
    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 158
    move v14, v5

    goto :goto_1

    .line 157
    :catchall_0
    move-exception v0

    goto :goto_0

    :catchall_1
    move-exception v0

    move v5, v13

    :goto_0
    move v14, v5

    .line 159
    :goto_1
    nop

    .line 160
    nop

    .line 161
    nop

    .line 162
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 163
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    .line 165
    nop

    .line 166
    if-le v5, v0, :cond_1

    .line 167
    :try_start_2
    invoke-static {v1, v4}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->rotate90(Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;

    move-result-object v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_7

    .line 168
    if-nez v6, :cond_0

    .line 169
    nop

    .line 232
    :try_start_3
    invoke-static {v14}, Landroid/os/Process;->setThreadPriority(I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 234
    goto :goto_2

    .line 233
    :catchall_2
    move-exception v0

    .line 169
    :goto_2
    return v13

    .line 171
    :cond_0
    const/4 v7, 0x1

    goto :goto_3

    .line 166
    :cond_1
    move-object v6, v1

    move v7, v13

    .line 173
    :goto_3
    :try_start_4
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    .line 174
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    .line 175
    nop

    .line 176
    const/16 v10, 0x1000

    if-gt v8, v10, :cond_3

    const/16 v10, 0xc00

    if-le v9, v10, :cond_2

    goto :goto_4

    :cond_2
    move-object v8, v6

    move v9, v13

    goto :goto_6

    .line 177
    :cond_3
    :goto_4
    invoke-static {v6, v8, v9}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->scaleDownTo4K(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object v8
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_7

    .line 178
    if-nez v8, :cond_4

    .line 179
    nop

    .line 232
    :try_start_5
    invoke-static {v14}, Landroid/os/Process;->setThreadPriority(I)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 234
    goto :goto_5

    .line 233
    :catchall_3
    move-exception v0

    .line 179
    :goto_5
    return v13

    .line 181
    :cond_4
    const/4 v9, 0x1

    .line 183
    :goto_6
    :try_start_6
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    .line 184
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    .line 185
    rsub-int v12, v11, 0xc00

    div-int/lit8 v12, v12, 0x2

    .line 186
    rsub-int v15, v10, 0x1000

    div-int/lit8 v15, v15, 0x2

    .line 188
    const/high16 v13, 0x2400000

    new-array v13, v13, [B

    .line 189
    move-object/from16 v16, v8

    move/from16 v17, v10

    move/from16 v18, v11

    move/from16 v19, v12

    move/from16 v20, v15

    move-object/from16 v21, v13

    invoke-static/range {v16 .. v21}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->extractPaddedBig(Landroid/graphics/Bitmap;IIII[B)V

    .line 191
    const v16, 0xb13000

    move/from16 v22, v5

    invoke-static/range {v16 .. v16}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v5

    move/from16 v23, v0

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 192
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    .line 193
    const v5, 0x3b1000

    invoke-static {v5}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v5

    move-wide/from16 v24, v2

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 194
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v2

    .line 197
    const/16 v3, 0x2c

    invoke-static {v3}, Lorg/haotian/leicaport/CasOrtSupport;->progress(I)V

    .line 198
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    .line 199
    sget-boolean v3, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sAllowXnn:Z

    move-object/from16 v5, p3

    invoke-static {v13, v5, v3, v0, v2}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->fillStyleInputs([BLjava/lang/String;ZLjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;)Ljava/lang/String;

    move-result-object v5

    .line 200
    sget-boolean v3, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sAllowXnn:Z

    move-object/from16 p3, v5

    move-object/from16 v5, p1

    invoke-static {v5, v3, v0, v2}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->runStyleSessionWithFallback(Ljava/lang/String;ZLjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;)[B

    move-result-object v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_7

    .line 201
    if-nez v2, :cond_5

    .line 202
    nop

    .line 232
    :try_start_7
    invoke-static {v14}, Landroid/os/Process;->setThreadPriority(I)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 234
    goto :goto_7

    .line 233
    :catchall_4
    move-exception v0

    .line 202
    :goto_7
    const/4 v1, 0x0

    return v1

    .line 204
    :cond_5
    :try_start_8
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    sub-long v26, v18, v16

    .line 207
    const/16 v3, 0x32

    invoke-static {v3}, Lorg/haotian/leicaport/CasOrtSupport;->progress(I)V

    .line 208
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    .line 209
    move-object/from16 v3, p2

    invoke-static {v3, v2, v13, v0}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->runColorfixWithFallback(Ljava/lang/String;[B[BLjava/nio/FloatBuffer;)Z

    move-result v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    .line 210
    if-nez v0, :cond_6

    .line 211
    nop

    .line 232
    :try_start_9
    invoke-static {v14}, Landroid/os/Process;->setThreadPriority(I)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    .line 234
    goto :goto_8

    .line 233
    :catchall_5
    move-exception v0

    .line 211
    :goto_8
    const/4 v1, 0x0

    return v1

    .line 213
    :cond_6
    :try_start_a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long v28, v2, v16

    .line 215
    move-object/from16 v16, v8

    move/from16 v17, v10

    move/from16 v18, v11

    move/from16 v19, v12

    move/from16 v20, v15

    move-object/from16 v21, v13

    invoke-static/range {v16 .. v21}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->writeBackCrop(Landroid/graphics/Bitmap;IIII[B)V

    .line 216
    if-eqz v9, :cond_7

    if-eq v8, v6, :cond_7

    .line 217
    invoke-static {v8, v6}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->drawScaledBack(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V

    .line 218
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->recycle()V

    .line 220
    :cond_7
    if-eqz v7, :cond_8

    if-eq v6, v1, :cond_8

    .line 221
    invoke-static {v6, v1, v4}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->drawRotatedBack(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Z)V

    .line 222
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    .line 224
    :cond_8
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long v11, v0, v24

    .line 225
    sget v6, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sParWorkers:I

    move-object/from16 v1, p4

    move/from16 v2, v23

    move/from16 v3, v22

    move/from16 v4, p5

    move-object/from16 v5, p3

    move-wide/from16 v7, v26

    move-wide/from16 v9, v28

    invoke-static/range {v1 .. v12}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->logOrtOk(Ljava/lang/String;IIZLjava/lang/String;IJJJ)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    .line 226
    nop

    .line 232
    :try_start_b
    invoke-static {v14}, Landroid/os/Process;->setThreadPriority(I)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    .line 234
    goto :goto_9

    .line 233
    :catchall_6
    move-exception v0

    .line 226
    :goto_9
    const/4 v1, 0x1

    return v1

    .line 227
    :catchall_7
    move-exception v0

    .line 228
    :try_start_c
    const-string v1, "StyleOrtExecutor"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ORT_FAIL err="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_9

    .line 229
    nop

    .line 232
    :try_start_d
    invoke-static {v14}, Landroid/os/Process;->setThreadPriority(I)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    .line 234
    goto :goto_a

    .line 233
    :catchall_8
    move-exception v0

    .line 229
    :goto_a
    const/4 v1, 0x0

    return v1

    .line 231
    :catchall_9
    move-exception v0

    move-object v1, v0

    .line 232
    :try_start_e
    invoke-static {v14}, Landroid/os/Process;->setThreadPriority(I)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_a

    .line 234
    goto :goto_b

    .line 233
    :catchall_a
    move-exception v0

    .line 235
    :goto_b
    throw v1
.end method

.method private static runSegSession(Ljava/lang/String;ZLjava/nio/FloatBuffer;)[F
    .registers 13

    .line 454
    nop

    .line 455
    nop

    .line 456
    nop

    .line 457
    nop

    .line 459
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "ai.onnxruntime.OrtEnvironment"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 460
    const-string v2, "ai.onnxruntime.OrtSession$SessionOptions"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 461
    const-string v3, "ai.onnxruntime.OnnxTensor"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 462
    const-string v4, "getEnvironment"

    const/4 v5, 0x0

    new-array v6, v5, [Ljava/lang/Class;

    invoke-virtual {v1, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v6, v5, [Ljava/lang/Object;

    invoke-virtual {v4, v0, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 463
    invoke-static {}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->calcWorkerThreads()I

    move-result v6

    invoke-static {v1, v2, v6, p1}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->buildSessionOptions(Ljava/lang/Class;Ljava/lang/Class;IZ)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 464
    :try_start_1
    const-string v6, "createSession"

    const/4 v7, 0x2

    new-array v8, v7, [Ljava/lang/Class;

    const-class v9, Ljava/lang/String;

    aput-object v9, v8, v5

    const/4 v9, 0x1

    aput-object v2, v8, v9

    invoke-virtual {v1, v6, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 465
    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v2, v4, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 467
    :try_start_2
    const-string v2, "createTensor"

    const/4 v6, 0x3

    new-array v8, v6, [Ljava/lang/Class;

    aput-object v1, v8, v5

    const-class v1, Ljava/nio/FloatBuffer;

    aput-object v1, v8, v9

    const-class v1, [J

    aput-object v1, v8, v7

    invoke-virtual {v3, v2, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 468
    new-array v2, v6, [Ljava/lang/Object;

    aput-object v4, v2, v5

    aput-object p2, v2, v9
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    const/4 p2, 0x4

    :try_start_3
    new-array p2, p2, [J

    fill-array-data p2, :array_0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    aput-object p2, v2, v7

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 469
    :try_start_5
    const-string v1, "pixel_values"

    invoke-static {v1, p2}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    .line 471
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "run"

    new-array v4, v9, [Ljava/lang/Class;

    const-class v6, Ljava/util/Map;

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 472
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 473
    :try_start_6
    invoke-static {v1}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->extractOutputFloatBuffer(Ljava/lang/Object;)Ljava/nio/FloatBuffer;

    move-result-object v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 474
    if-nez v2, :cond_0

    .line 475
    nop

    .line 485
    invoke-static {v1}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 486
    invoke-static {p2}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 487
    invoke-static {p0}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 488
    invoke-static {p1}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 475
    return-object v0

    .line 477
    :cond_0
    const/high16 v3, 0x10000

    :try_start_7
    new-array v3, v3, [F

    .line 478
    invoke-virtual {v2, v5}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 479
    invoke-virtual {v2, v3}, Ljava/nio/FloatBuffer;->get([F)Ljava/nio/FloatBuffer;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 480
    nop

    .line 485
    invoke-static {v1}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 486
    invoke-static {p2}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 487
    invoke-static {p0}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 488
    invoke-static {p1}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 480
    return-object v3

    .line 481
    :catchall_0
    move-exception v2

    goto :goto_2

    :catchall_1
    move-exception v2

    move-object v1, v0

    goto :goto_2

    :catchall_2
    move-exception p2

    move-object v2, p2

    goto :goto_0

    :catchall_3
    move-exception v2

    :goto_0
    move-object p2, v0

    goto :goto_1

    :catchall_4
    move-exception v2

    move-object p0, v0

    move-object p2, p0

    goto :goto_1

    :catchall_5
    move-exception v2

    move-object p0, v0

    move-object p1, p0

    move-object p2, p1

    :goto_1
    move-object v1, p2

    .line 482
    :goto_2
    :try_start_8
    const-string v3, "StyleOrtExecutor"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "runSegSession err="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    .line 483
    nop

    .line 485
    invoke-static {v1}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 486
    invoke-static {p2}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 487
    invoke-static {p0}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 488
    invoke-static {p1}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 483
    return-object v0

    .line 485
    :catchall_6
    move-exception v0

    invoke-static {v1}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 486
    invoke-static {p2}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 487
    invoke-static {p0}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 488
    invoke-static {p1}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 489
    throw v0

    nop

    :array_0
    .array-data 8
        0x1
        0x3
        0x100
        0x100
    .end array-data
.end method

.method private static runStyleSession(Ljava/lang/String;ZLjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;)[B
    .registers 16

    .line 850
    const-string v0, "StyleOrtExecutor"

    .line 851
    nop

    .line 852
    nop

    .line 853
    nop

    .line 855
    const/4 v1, 0x0

    :try_start_0
    const-string v2, "ai.onnxruntime.OrtEnvironment"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 856
    const-string v3, "ai.onnxruntime.OrtSession$SessionOptions"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 857
    const-string v4, "ai.onnxruntime.OrtSession"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 858
    const-string v5, "ai.onnxruntime.OnnxTensor"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 860
    const-string v6, "getEnvironment"

    const/4 v7, 0x0

    new-array v8, v7, [Ljava/lang/Class;

    invoke-virtual {v2, v6, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v8, v7, [Ljava/lang/Object;

    invoke-virtual {v6, v1, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 861
    invoke-static {}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->calcWorkerThreads()I

    move-result v8

    invoke-static {v2, v3, v8, p1}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->buildSessionOptions(Ljava/lang/Class;Ljava/lang/Class;IZ)Ljava/lang/Object;

    move-result-object p1

    .line 862
    const/4 v9, 0x2
    const/4 v11, 0x1
    invoke-static {v2, v3, v6, p0, p1}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->createSessionClosingOptions(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 864
    :try_start_1
    const-string p1, "createTensor"

    const/4 v3, 0x3

    new-array v8, v3, [Ljava/lang/Class;

    aput-object v2, v8, v7

    const-class v2, Ljava/nio/FloatBuffer;

    aput-object v2, v8, v11

    const-class v2, [J

    aput-object v2, v8, v9

    invoke-virtual {v5, p1, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 865
    new-array v2, v3, [Ljava/lang/Object;

    aput-object v6, v2, v7

    aput-object p2, v2, v11
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    const/4 p2, 0x4

    :try_start_2
    new-array v5, p2, [J

    fill-array-data v5, :array_0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    :try_start_3
    aput-object v5, v2, v9

    invoke-virtual {p1, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_5

    .line 866
    :try_start_4
    new-array v3, v3, [Ljava/lang/Object;

    aput-object v6, v3, v7

    aput-object p3, v3, v11
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :try_start_5
    new-array p2, p2, [J

    fill-array-data p2, :array_1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :try_start_6
    aput-object p2, v3, v9

    invoke-virtual {p1, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 868
    :try_start_7
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    .line 869
    const-string p3, "rgb"

    invoke-interface {p2, p3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 870
    const-string p3, "mask"

    invoke-interface {p2, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 872
    const-string p3, "run"

    new-array v3, v11, [Ljava/lang/Class;

    const-class v5, Ljava/util/Map;

    aput-object v5, v3, v7

    invoke-virtual {v4, p3, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p3

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p3, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 873
    :try_start_8
    invoke-static {p2}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->extractOutputFloatBuffer(Ljava/lang/Object;)Ljava/nio/FloatBuffer;

    move-result-object p3

    .line 874
    const v3, 0x2c4c00

    invoke-static {p3, v3}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->isOutputSane(Ljava/nio/FloatBuffer;I)Z

    move-result v3

    if-nez v3, :cond_0

    .line 875
    const-string p3, "styletrans output sanity check failed"

    invoke-static {v0, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 876
    nop

    .line 883
    invoke-static {p2}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 884
    invoke-static {v2}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 885
    invoke-static {p1}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 886
    invoke-static {p0}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 876
    return-object v1

    .line 878
    :cond_0
    :try_start_9
    invoke-static {p3}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->cropStyled1024x768(Ljava/nio/FloatBuffer;)[B

    move-result-object p3
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 883
    invoke-static {p2}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 884
    invoke-static {v2}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 885
    invoke-static {p1}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 886
    invoke-static {p0}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 878
    return-object p3

    .line 879
    :catchall_0
    move-exception p3

    goto :goto_3

    :catchall_1
    move-exception p3

    move-object p2, v1

    goto :goto_3

    :catchall_2
    move-exception p1

    move-object p3, p1

    goto :goto_0

    :catchall_3
    move-exception p3

    :goto_0
    move-object p1, v1

    move-object p2, p1

    goto :goto_3

    :catchall_4
    move-exception p1

    move-object p3, p1

    goto :goto_1

    :catchall_5
    move-exception p3

    :goto_1
    move-object p1, v1

    goto :goto_2

    :catchall_6
    move-exception p3

    move-object p0, v1

    move-object p1, p0

    :goto_2
    move-object p2, p1

    move-object v2, p2

    .line 880
    :goto_3
    :try_start_a
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "runStyleSession fail: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v0, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    .line 881
    nop

    .line 883
    invoke-static {p2}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 884
    invoke-static {v2}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 885
    invoke-static {p1}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 886
    invoke-static {p0}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 881
    return-object v1

    .line 883
    :catchall_7
    move-exception p3

    invoke-static {p2}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 884
    invoke-static {v2}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 885
    invoke-static {p1}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 886
    invoke-static {p0}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 887
    throw p3

    :array_0
    .array-data 8
        0x1
        0x3
        0x360
        0x460
    .end array-data

    :array_1
    .array-data 8
        0x1
        0x1
        0x360
        0x460
    .end array-data
.end method

.method private static runStyleSessionWithFallback(Ljava/lang/String;ZLjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;)[B
    .registers 6

    .line 794
    invoke-static {p0, p1, p2, p3}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->runStyleSession(Ljava/lang/String;ZLjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;)[B

    move-result-object v0

    .line 795
    if-eqz v0, :cond_0

    .line 796
    return-object v0

    .line 798
    :cond_0
    sget-boolean v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sAllowNnapi:Z

    if-eqz v0, :cond_1

    sget-boolean v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sNnapiBroken:Z

    if-nez v0, :cond_1

    .line 799
    const-string v0, "StyleOrtExecutor"

    const-string v1, "NNAPI styletrans failed -> trip circuit breaker & retry XNNPACK/CPU"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 800
    const/4 v0, 0x1

    sput-boolean v0, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->sNnapiBroken:Z

    .line 801
    invoke-static {p0, p1, p2, p3}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->runStyleSession(Ljava/lang/String;ZLjava/nio/FloatBuffer;Ljava/nio/FloatBuffer;)[B

    move-result-object p0

    return-object p0

    .line 803
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static sampleAlphaBilinear([FIIFF)F
    .registers 8

    .line 539
    float-to-double v0, p4

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int v0, v0

    invoke-static {v0}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->clampSegIdx(I)I

    move-result v0

    .line 540
    add-int/lit8 v1, v0, 0x1

    invoke-static {v1}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->clampSegIdx(I)I

    move-result v1

    .line 541
    invoke-static {p4}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->fracSegCoord(F)F

    move-result p4

    .line 542
    add-int v2, p1, v0

    aget v2, p0, v2

    .line 543
    add-int/2addr p1, v1

    aget p1, p0, p1

    .line 544
    add-int/2addr v0, p2

    aget v0, p0, v0

    .line 545
    add-int/2addr p2, v1

    aget p0, p0, p2

    .line 546
    sub-float/2addr p1, v2

    mul-float/2addr p1, p4

    add-float/2addr v2, p1

    .line 547
    sub-float/2addr p0, v0

    mul-float/2addr p0, p4

    add-float/2addr v0, p0

    .line 548
    sub-float/2addr v0, v2

    mul-float/2addr v0, p3

    add-float/2addr v2, v0

    return v2
.end method

.method private static scaleDownTo4K(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    .registers 6

    .line 264
    int-to-float p1, p1

    const/high16 v0, 0x45800000    # 4096.0f

    div-float/2addr v0, p1

    .line 265
    int-to-float p2, p2

    const/high16 v1, 0x45400000    # 3072.0f

    div-float/2addr v1, p2

    .line 266
    nop

    .line 267
    cmpg-float v2, v1, v0

    if-gez v2, :cond_0

    .line 268
    move v0, v1

    .line 270
    :cond_0
    mul-float/2addr p1, v0

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr p1, v1

    float-to-int p1, p1

    .line 271
    mul-float/2addr p2, v0

    add-float/2addr p2, v1

    float-to-int p2, p2

    .line 272
    const/16 v0, 0x1000

    if-le p1, v0, :cond_1

    .line 273
    move p1, v0

    .line 275
    :cond_1
    const/16 v0, 0xc00

    if-le p2, v0, :cond_2

    .line 276
    move p2, v0

    .line 278
    :cond_2
    const/4 v0, 0x1

    invoke-static {p0, p1, p2, v0}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private static selectStyleModel(II)Ljava/lang/String;
    .registers 3

    .line 144
    const/16 v0, 0x104

    if-le p0, v0, :cond_0

    const/16 p0, 0x1254

    if-ge p1, p0, :cond_0

    .line 145
    const-string p0, "styletrans_low_864x1120.onnx"

    return-object p0

    .line 147
    :cond_0
    const-string p0, "styletrans_high_864x1120.onnx"

    return-object p0
.end method

.method private static tryEnableNnapi(Ljava/lang/Class;Ljava/lang/Object;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            ")Z"
        }
    .end annotation

    .line 719
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "ai.onnxruntime.providers.NNAPIFlags"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 720
    const-string v2, "USE_FP16"

    invoke-static {v1, v2}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v2

    .line 721
    const-string v3, "CPU_DISABLED"

    invoke-static {v1, v3}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v1

    .line 722
    invoke-static {v2, v1}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v1

    .line 723
    const-string v2, "addNnapi"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Ljava/util/EnumSet;

    aput-object v5, v4, v0

    invoke-virtual {p0, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 724
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 725
    return v3

    .line 726
    :catchall_0
    move-exception p0

    .line 727
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "NNAPI enable skip: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "StyleOrtExecutor"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 728
    return v0
.end method

.method private static tryEnableXnnpack(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;I)Z
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            "I)Z"
        }
    .end annotation

    .line 758
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "getAvailableProviders"

    new-array v2, v0, [Ljava/lang/Class;

    invoke-virtual {p0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 759
    instance-of v1, p0, Ljava/util/Set;

    if-nez v1, :cond_0

    .line 760
    return v0

    .line 762
    :cond_0
    check-cast p0, Ljava/util/Set;

    invoke-static {p0}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->containsXnnpack(Ljava/util/Set;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 763
    return v0

    .line 765
    :cond_1
    const-string p0, "addXnnpack"

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Ljava/util/Map;

    aput-object v3, v2, v0

    invoke-virtual {p1, p0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 766
    const-string p1, "intra_op_num_threads"

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p1

    .line 767
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 768
    return v1

    .line 769
    :catchall_0
    move-exception p0

    .line 770
    return v0
.end method

.method private static tryEnableXnnpackDirect(Ljava/lang/Class;Ljava/lang/Object;I)Z
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            "I)Z"
        }
    .end annotation

    .line 734
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "addXnnpack"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/util/Map;

    aput-object v4, v3, v0

    invoke-virtual {p0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 735
    const-string v1, "intra_op_num_threads"

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p2

    .line 736
    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 737
    return v2

    .line 738
    :catchall_0
    move-exception p0

    .line 739
    return v0
.end method

.method private static writeBackCrop(Landroid/graphics/Bitmap;IIII[B)V
    .registers 19

    .line 377
    move v8, p1

    new-array v9, v8, [I

    .line 378
    const/4 v10, 0x0

    move v11, v10

    :goto_0
    move v12, p2

    if-ge v11, v12, :cond_1

    .line 379
    add-int v0, v11, p3

    mul-int/lit16 v0, v0, 0x1000

    .line 380
    move v1, v10

    :goto_1
    if-ge v1, v8, :cond_0

    .line 381
    add-int v2, v0, v1

    add-int v2, v2, p4

    mul-int/lit8 v2, v2, 0x3

    .line 382
    aget-byte v3, p5, v2

    and-int/lit16 v3, v3, 0xff

    .line 383
    add-int/lit8 v4, v2, 0x1

    aget-byte v4, p5, v4

    and-int/lit16 v4, v4, 0xff

    .line 384
    add-int/lit8 v2, v2, 0x2

    aget-byte v2, p5, v2

    and-int/lit16 v2, v2, 0xff

    .line 385
    shl-int/lit8 v3, v3, 0x10

    const/high16 v5, -0x1000000

    or-int/2addr v3, v5

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v3, v4

    or-int/2addr v2, v3

    aput v2, v9, v1

    .line 380
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 387
    :cond_0
    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x1

    move-object v0, p0

    move-object v1, v9

    move v3, p1

    move v5, v11

    move v6, p1

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 378
    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    .line 389
    :cond_1
    return-void
.end method

.method static writeTileCenterToRow(Ljava/nio/FloatBuffer;[BII[F)V
    .registers 8

    .line 1076
    nop

    .line 1077
    const v0, 0xd8c00

    move-object/from16 v1, p4

    .line 1078
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 1079
    invoke-virtual {p0, v1, v2, v0}, Ljava/nio/FloatBuffer;->get([FII)Ljava/nio/FloatBuffer;

    .line 1080
    invoke-static {v1, p1, p2, p3}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->copyTileFloatToRow([F[BII)V

    .line 1081
    return-void
.end method
