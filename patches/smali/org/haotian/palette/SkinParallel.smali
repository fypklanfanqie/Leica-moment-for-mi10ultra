.class public final Lorg/haotian/palette/SkinParallel;
.super Ljava/lang/Object;
.source "SkinParallel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/haotian/palette/SkinParallel$Tile;
    }
.end annotation


# static fields
.field private static final pool:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 5
    new-instance v0, Lorg/haotian/palette/SkinParallel$0;

    invoke-direct {v0}, Lorg/haotian/palette/SkinParallel$0;-><init>()V

    const/4 v1, 0x6

    # cas: serialize existing work items; leave all pixel/tile algorithms intact.
    invoke-static {}, Lorg/haotian/leicaport/CasCompat;->isCas()Z

    move-result v2

    if-eqz v2, :cas_pool_size_ready

    const/4 v1, 0x1

    :cas_pool_size_ready

    invoke-static {v1, v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lorg/haotian/palette/SkinParallel;->pool:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;[[FI)V
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v4, p0

    move/from16 v8, p3

    .line 9
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    const/16 v0, 0x80

    invoke-static {v0, v6}, Ljava/lang/Math;->min(II)I

    move-result v9

    new-instance v5, Lorg/haotian/palette/SkinBlendMath;

    move-object/from16 v0, p2

    invoke-direct {v5, v3, v6, v0}, Lorg/haotian/palette/SkinBlendMath;-><init>(II[[F)V

    new-array v10, v8, [Lorg/haotian/palette/SkinParallel$Tile;

    const/4 v11, 0x0

    move v0, v11

    :goto_0
    const/4 v12, 0x1

    if-ge v0, v8, :cond_0

    .line 11
    :try_start_0
    new-instance v1, Lorg/haotian/palette/SkinParallel$Tile;

    invoke-direct {v1, v3, v9, v4}, Lorg/haotian/palette/SkinParallel$Tile;-><init>(IILandroid/graphics/Bitmap;)V

    aput-object v1, v10, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_3

    :cond_0
    move v13, v11

    move v14, v13

    :goto_1
    if-ge v13, v6, :cond_1

    .line 12
    rem-int v0, v14, v8

    aget-object v2, v10, v0

    invoke-static {v4, v2}, Lorg/haotian/palette/SkinParallel;->write(Landroid/graphics/Bitmap;Lorg/haotian/palette/SkinParallel$Tile;)V

    iput v13, v2, Lorg/haotian/palette/SkinParallel$Tile;->y:I

    sub-int v0, v6, v13

    invoke-static {v9, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, v2, Lorg/haotian/palette/SkinParallel$Tile;->rows:I

    sget-object v15, Lorg/haotian/palette/SkinParallel;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lorg/haotian/palette/SkinParallel$1;

    move-object/from16 v7, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v7}, Lorg/haotian/palette/SkinParallel$1;-><init>(Landroid/graphics/Bitmap;Lorg/haotian/palette/SkinParallel$Tile;ILandroid/graphics/Bitmap;Lorg/haotian/palette/SkinBlendMath;ILandroid/graphics/Bitmap;)V

    invoke-interface {v15, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v0

    iput-object v0, v2, Lorg/haotian/palette/SkinParallel$Tile;->ready:Ljava/util/concurrent/Future;

    add-int/2addr v13, v9

    add-int/lit8 v14, v14, 0x1

    goto :goto_1

    :cond_1
    move v0, v11

    :goto_2
    if-ge v0, v8, :cond_5

    .line 13
    aget-object v1, v10, v0

    invoke-static {v4, v1}, Lorg/haotian/palette/SkinParallel;->write(Landroid/graphics/Bitmap;Lorg/haotian/palette/SkinParallel$Tile;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 14
    :goto_3
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v1

    :goto_4
    if-ge v11, v8, :cond_3

    aget-object v2, v10, v11

    if-eqz v2, :cond_2

    iget-object v3, v2, Lorg/haotian/palette/SkinParallel$Tile;->ready:Ljava/util/concurrent/Future;

    if-eqz v3, :cond_2

    :goto_5
    :try_start_1
    iget-object v3, v2, Lorg/haotian/palette/SkinParallel$Tile;->ready:Ljava/util/concurrent/Future;

    invoke-interface {v3}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_6

    :catch_0
    move v1, v12

    goto :goto_5

    :catch_1
    :cond_2
    :goto_6
    add-int/lit8 v11, v11, 0x1

    goto :goto_4

    :cond_3
    if-eqz v1, :cond_4

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    :cond_4
    throw v0

    :cond_5
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v0

    :goto_7
    if-ge v11, v8, :cond_7

    aget-object v1, v10, v11

    if-eqz v1, :cond_6

    iget-object v2, v1, Lorg/haotian/palette/SkinParallel$Tile;->ready:Ljava/util/concurrent/Future;

    if-eqz v2, :cond_6

    :goto_8
    :try_start_2
    iget-object v2, v1, Lorg/haotian/palette/SkinParallel$Tile;->ready:Ljava/util/concurrent/Future;

    invoke-interface {v2}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2 .. :try_end_2} :catch_3

    goto :goto_9

    :catch_2
    move v0, v12

    goto :goto_8

    :catch_3
    :cond_6
    :goto_9
    add-int/lit8 v11, v11, 0x1

    goto :goto_7

    :cond_7
    if-eqz v0, :cond_8

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_8
    return-void
.end method

.method static synthetic lambda$apply$0(Landroid/graphics/Bitmap;Lorg/haotian/palette/SkinParallel$Tile;ILandroid/graphics/Bitmap;Lorg/haotian/palette/SkinBlendMath;ILandroid/graphics/Bitmap;)V
    .registers 24

    move-object/from16 v0, p1

    .line 12
    iget-object v2, v0, Lorg/haotian/palette/SkinParallel$Tile;->original:[I

    iget v6, v0, Lorg/haotian/palette/SkinParallel$Tile;->y:I

    iget v8, v0, Lorg/haotian/palette/SkinParallel$Tile;->rows:I

    const/4 v3, 0x0

    const/4 v5, 0x0

    move/from16 v7, p2

    move-object/from16 v1, p0

    move/from16 v4, p2

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    iget-object v10, v0, Lorg/haotian/palette/SkinParallel$Tile;->colored:[I

    iget v14, v0, Lorg/haotian/palette/SkinParallel$Tile;->y:I

    iget v1, v0, Lorg/haotian/palette/SkinParallel$Tile;->rows:I

    const/4 v11, 0x0

    const/4 v13, 0x0

    move/from16 v15, p2

    move/from16 v12, p2

    move-object/from16 v9, p3

    move/from16 v16, v1

    invoke-virtual/range {v9 .. v16}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    iget-object v9, v0, Lorg/haotian/palette/SkinParallel$Tile;->original:[I

    iget-object v10, v0, Lorg/haotian/palette/SkinParallel$Tile;->colored:[I

    move-object/from16 v1, p4

    iget-object v11, v1, Lorg/haotian/palette/SkinBlendMath;->horizontal:[F

    iget v14, v0, Lorg/haotian/palette/SkinParallel$Tile;->y:I

    iget v15, v0, Lorg/haotian/palette/SkinParallel$Tile;->rows:I

    move/from16 v13, p5

    invoke-static/range {v9 .. v15}, Lorg/haotian/palette/MotionNative;->blend([I[I[FIIII)V

    iget-object v10, v0, Lorg/haotian/palette/SkinParallel$Tile;->colored:[I

    iget v14, v0, Lorg/haotian/palette/SkinParallel$Tile;->y:I

    iget v0, v0, Lorg/haotian/palette/SkinParallel$Tile;->rows:I

    const/4 v11, 0x0

    const/4 v13, 0x0

    move/from16 v15, p2

    move-object/from16 v9, p6

    move/from16 v16, v0

    invoke-virtual/range {v9 .. v16}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    return-void
.end method

.method static synthetic lambda$static$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3

    .line 5
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "LeicaSkinColor"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method

.method private static write(Landroid/graphics/Bitmap;Lorg/haotian/palette/SkinParallel$Tile;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 7
    iget-object p0, p1, Lorg/haotian/palette/SkinParallel$Tile;->ready:Ljava/util/concurrent/Future;

    if-eqz p0, :cond_0

    iget-object p0, p1, Lorg/haotian/palette/SkinParallel$Tile;->ready:Ljava/util/concurrent/Future;

    invoke-interface {p0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    const/4 p0, 0x0

    iput-object p0, p1, Lorg/haotian/palette/SkinParallel$Tile;->ready:Ljava/util/concurrent/Future;

    :cond_0
    return-void
.end method
