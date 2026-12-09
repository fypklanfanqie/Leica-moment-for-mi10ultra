.class public Lorg/haotian/palette/FastMadrid;
.super Ljava/lang/Object;
.source "FastMadrid.java"


# static fields
.field private static lut:[F

.field private static noise:[F

.field private static final pool:Ljava/util/concurrent/ExecutorService;

.field private static workers:I = 0x6


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 17
    new-instance v0, Lorg/haotian/palette/FastMadrid$2;

    invoke-direct {v0}, Lorg/haotian/palette/FastMadrid$2;-><init>()V

    # Shader workers only hold 128 rows each; they do not allocate ORT sessions.
    invoke-static {}, Lorg/haotian/palette/FastMadrid;->resolveWorkers()I

    move-result v1

    sput v1, Lorg/haotian/palette/FastMadrid;->workers:I

    invoke-static {v1, v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lorg/haotian/palette/FastMadrid;->pool:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static resolveWorkers()I
    .registers 3

    invoke-static {}, Lorg/haotian/leicaport/CasCompat;->isCas()Z
    move-result v0
    if-eqz v0, :madrid_original_workers

    :try_start_workers
    new-instance v0, Ljava/io/File;
    const-string v1, "/storage/emulated/0/Android/data/com.starry.leica/files/madrid_serial.flag"
    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    invoke-virtual {v0}, Ljava/io/File;->exists()Z
    move-result v0
    if-nez v0, :madrid_serial_workers
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I
    move-result v0
    :try_end_workers
    .catch Ljava/lang/Exception; {:try_start_workers .. :try_end_workers} :madrid_workers_failed
    .catch Ljava/lang/LinkageError; {:try_start_workers .. :try_end_workers} :madrid_workers_failed
    const/4 v1, 0x2
    if-lt v0, v1, :madrid_serial_workers
    return v1

    :madrid_workers_failed
    move-exception v0
    :madrid_serial_workers
    const/4 v0, 0x1
    return v0

    :madrid_original_workers
    const/4 v0, 0x6
    return v0
.end method

.method public static apply(Landroid/graphics/Bitmap;F)Z
    .registers 9

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v0
    invoke-static {p0, p1}, Lorg/haotian/palette/FastMadrid;->applyInternal(Landroid/graphics/Bitmap;F)Z
    move-result v2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v3
    sub-long/2addr v3, v0

    invoke-static {}, Lorg/haotian/leicaport/CasCompat;->isCas()Z
    move-result v0
    if-eqz v0, :madrid_timed_return
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "FAST_MADRID elapsedMs="
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    const-string v1, " ok="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    const-string v1, " poolWorkers="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    sget v1, Lorg/haotian/palette/FastMadrid;->workers:I
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "HaotianTiming"
    invoke-static {v1, v0}, Lorg/haotian/leicaport/HaotianPort;->logI(Ljava/lang/String;Ljava/lang/String;)I

    :madrid_timed_return
    return v2
.end method

.method private static applyInternal(Landroid/graphics/Bitmap;F)Z
    .registers 15

    const/4 v1, 0x0

    .line 29
    :try_start_0
    invoke-static {}, Lorg/haotian/palette/FastMadrid;->init()V

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    .line 30
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getColorSpace()Landroid/graphics/ColorSpace;

    move-result-object v0

    sget-object v2, Landroid/graphics/ColorSpace$Named;->DISPLAY_P3:Landroid/graphics/ColorSpace$Named;

    invoke-static {v2}, Landroid/graphics/ColorSpace;->get(Landroid/graphics/ColorSpace$Named;)Landroid/graphics/ColorSpace;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/graphics/ColorSpace;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v10, 0x1

    if-nez v0, :cond_4

    .line 31
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move v2, v1

    :goto_0
    const/4 v4, 0x6

    if-ge v2, v4, :cond_0

    mul-int v5, v9, v2

    .line 32
    div-int/2addr v5, v4

    add-int/lit8 v11, v2, 0x1

    mul-int v2, v9, v11

    div-int/2addr v2, v4

    .line 33
    sget-object v12, Lorg/haotian/palette/FastMadrid;->pool:Ljava/util/concurrent/ExecutorService;

    move v4, v5

    move v5, v2

    new-instance v2, Lorg/haotian/palette/FastMadrid$1;

    move-object v6, p0

    move v8, p1

    move v7, v9

    invoke-direct/range {v2 .. v8}, Lorg/haotian/palette/FastMadrid$1;-><init>(IIILandroid/graphics/Bitmap;IF)V

    move-object p1, v2

    move-object v2, v6

    move v9, v7

    move p0, v8

    invoke-interface {v12, p1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move p1, p0

    move-object p0, v2

    move v2, v11

    goto :goto_0

    .line 35
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move p1, v1

    move v0, p1

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/concurrent/Future;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_2

    :goto_2
    :try_start_1
    invoke-interface {v2}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_1

    :catch_0
    move v0, v10

    goto :goto_1

    :catch_1
    move p1, v10

    goto :goto_2

    :cond_1
    if-eqz p1, :cond_2

    :try_start_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    :cond_2
    if-nez v0, :cond_3

    return v10

    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Madrid worker failed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    move-object v2, p0

    move p0, p1

    .line 37
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->hasAlpha()Z

    move-result p1

    if-nez p1, :cond_5

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getColorSpace()Landroid/graphics/ColorSpace;

    move-result-object p1

    sget-object v0, Landroid/graphics/ColorSpace$Named;->DISPLAY_P3:Landroid/graphics/ColorSpace$Named;

    invoke-static {v0}, Landroid/graphics/ColorSpace;->get(Landroid/graphics/ColorSpace$Named;)Landroid/graphics/ColorSpace;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/ColorSpace;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-static {}, Lorg/haotian/palette/FastMadrid;->prepareTable()V

    sget-object p1, Lorg/haotian/palette/FastMadrid;->lut:[F

    sget-object v0, Lorg/haotian/palette/FastMadrid;->noise:[F

    invoke-static {v2, p0, p1, v0}, Lorg/haotian/palette/FastMadrid;->renderP3(Landroid/graphics/Bitmap;F[F[F)Z

    move-result p1

    if-eqz p1, :cond_5

    return v10

    :cond_5
    mul-int p1, v3, v9

    .line 38
    new-array p1, p1, [I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x0

    move v8, v3

    move v5, v3

    move-object v3, p1

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    move-object p1, v2

    move-object v2, v3

    move v3, v5

    sget-object v6, Lorg/haotian/palette/FastMadrid;->lut:[F

    sget-object v7, Lorg/haotian/palette/FastMadrid;->noise:[F

    move v5, p0

    move v4, v9

    invoke-static/range {v2 .. v7}, Lorg/haotian/palette/FastMadrid;->render([IIIF[F[F)V

    move v9, v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x0

    move v8, v3

    move v5, v3

    move-object v3, v2

    move-object v2, p1

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_2} :catch_2

    return v10

    :catch_2
    move-exception v0

    move-object p0, v0

    .line 39
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    return v1
.end method

.method public static native checkTable(Landroid/graphics/Bitmap;[I)J
.end method

.method public static native compare(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)J
.end method

.method public static convert(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 21
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    :goto_0
    const/4 v8, 0x1

    const/4 v2, 0x6

    if-ge v0, v2, :cond_0

    mul-int v3, v6, v0

    .line 22
    :try_start_0
    div-int/2addr v3, v2

    add-int/lit8 v9, v0, 0x1

    mul-int v0, v6, v9

    div-int/2addr v0, v2

    .line 23
    sget-object v10, Lorg/haotian/palette/FastMadrid;->pool:Ljava/util/concurrent/ExecutorService;

    move v2, v3

    move v3, v0

    new-instance v0, Lorg/haotian/palette/FastMadrid$0;

    move-object v4, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lorg/haotian/palette/FastMadrid$0;-><init>(IIILandroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V

    invoke-interface {v10, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object p0

    invoke-virtual {v7, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object p0, v4

    move-object p1, v5

    move v0, v9

    goto :goto_0

    .line 24
    :cond_0
    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/concurrent/Future;

    invoke-interface {p1}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 25
    :cond_1
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result p0

    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :catch_0
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/Future;

    :goto_3
    :try_start_1
    invoke-interface {v0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_1
    move p0, v8

    goto :goto_3

    :cond_2
    if-eqz p0, :cond_3

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    :cond_3
    return-void

    :catchall_0
    move-exception v0

    move-object p0, v0

    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result p1

    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_2
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/concurrent/Future;

    :goto_5
    :try_start_2
    invoke-interface {v1}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_4

    :catch_3
    move p1, v8

    goto :goto_5

    :cond_4
    if-eqz p1, :cond_5

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    :cond_5
    throw p0
.end method

.method private static declared-synchronized init()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Lorg/haotian/palette/FastMadrid;

    monitor-enter v0

    .line 8
    :try_start_0
    sget-object v1, Lorg/haotian/palette/FastMadrid;->lut:[F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 9
    :cond_0
    :try_start_1
    const-string v1, "com.codex.leicaapp.MadridShader"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 10
    const-string v2, "init"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    const-string v2, "P_LUT"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const-string v3, "NOISE"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v2, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v1, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 12
    const-string v3, "leica_motion"

    invoke-static {v3}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    sput-object v1, Lorg/haotian/palette/FastMadrid;->noise:[F

    invoke-virtual {v2, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    sput-object v1, Lorg/haotian/palette/FastMadrid;->lut:[F
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 13
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method static synthetic lambda$apply$0(IIILandroid/graphics/Bitmap;IF)V
    .registers 15

    mul-int/lit16 v0, p0, 0x80

    .line 33
    new-array v2, v0, [I

    move v6, p1

    :goto_0
    if-ge v6, p2, :cond_0

    sub-int p1, p2, v6

    const/16 v0, 0x80

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result v8

    const/4 v3, 0x0

    const/4 v5, 0x0

    move v7, p0

    move v4, p0

    move-object v1, p3

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    move-object p0, v1

    sget-object v7, Lorg/haotian/palette/FastMadrid;->lut:[F

    move v5, v8

    sget-object v8, Lorg/haotian/palette/FastMadrid;->noise:[F

    move v3, p4

    move-object v1, v2

    move v2, v4

    move v4, v6

    move v6, p5

    invoke-static/range {v1 .. v8}, Lorg/haotian/palette/FastMadrid;->renderRange([IIIIIF[F[F)V

    move p1, v3

    move v8, v5

    move p3, v6

    move v6, v4

    move v4, v2

    move-object v2, v1

    const/4 v3, 0x0

    const/4 v5, 0x0

    move v7, v4

    move-object v1, p0

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    add-int/lit16 v6, v6, 0x80

    move p4, p1

    move p5, p3

    move-object p3, v1

    move p0, v4

    goto :goto_0

    :cond_0
    return-void
.end method

.method static synthetic lambda$convert$0(IIILandroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
    .registers 14

    mul-int/lit16 v0, p0, 0x80

    .line 23
    new-array v2, v0, [I

    move v6, p1

    :goto_0
    if-ge v6, p2, :cond_0

    sub-int p1, p2, v6

    const/16 v0, 0x80

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result v8

    const/4 v3, 0x0

    const/4 v5, 0x0

    move v7, p0

    move v4, p0

    move-object v1, p3

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    move-object p0, v1

    move v7, v4

    move-object v1, p4

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    add-int/lit16 v6, v6, 0x80

    move-object p3, p0

    move p0, v4

    goto :goto_0

    :cond_0
    return-void
.end method

.method static synthetic lambda$static$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3

    .line 17
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "MadridRows"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method

.method public static prepareTable()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 27
    invoke-static {}, Lorg/haotian/palette/FastMadrid;->init()V

    const-string v0, "org.haotian.palette.SkinColorTable"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "prepare"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static native render([IIIF[F[F)V
.end method

.method private static native renderP3(Landroid/graphics/Bitmap;F[F[F)Z
.end method

.method private static native renderRange([IIIIIF[F[F)V
.end method
