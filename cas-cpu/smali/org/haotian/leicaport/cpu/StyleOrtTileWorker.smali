.class final Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;
.super Ljava/lang/Object;
.source "StyleOrtTileWorker.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static final TAG:Ljava/lang/String; = "StyleOrtExecutor"


# instance fields
.field private final mBig:[B

.field private final mEnv:Ljava/lang/Object;

.field private final mFailed:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mFb:Ljava/nio/FloatBuffer;

.field private final mMk:Ljava/lang/reflect/Method;

.field private final mNextCol:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final mInputScratch:[F

.field private final mOutputScratch:[F

.field private mPinnedState:[Ljava/lang/Object;

.field private final mNumCols:I

.field private final mRowOut:[B

.field private final mRun:Ljava/lang/reflect/Method;

.field private final mSession:Ljava/lang/Object;

.field private final mShape:[J

.field private final mStyledSmall:[B

.field private final mTop16:[B

.field private final mTy:I

.field private mStageStartNs:J


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;[J[B[B[B[BIILjava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/nio/FloatBuffer;[F[F)V
    .registers 21

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mEnv:Ljava/lang/Object;

    .line 45
    iput-object p2, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mSession:Ljava/lang/Object;

    .line 46
    iput-object p3, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mMk:Ljava/lang/reflect/Method;

    .line 47
    iput-object p4, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mRun:Ljava/lang/reflect/Method;

    .line 48
    iput-object p5, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mShape:[J

    .line 49
    iput-object p6, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mStyledSmall:[B

    .line 50
    iput-object p7, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mBig:[B

    .line 51
    iput-object p8, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mTop16:[B

    .line 52
    iput-object p9, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mRowOut:[B

    .line 53
    iput p10, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mTy:I

    .line 54
    iput p11, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mNumCols:I

    .line 55
    move-object/from16 v0, p12
    iput-object v0, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mNextCol:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 56
    move-object/from16 v0, p13
    iput-object v0, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mFailed:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 57
    if-eqz p14, :cond_0

    .line 58
    move-object/from16 v0, p14
    iput-object v0, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mFb:Ljava/nio/FloatBuffer;

    goto :goto_0

    .line 60
    :cond_0
    const p1, 0x6c6000

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 61
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 62
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object p1

    iput-object p1, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mFb:Ljava/nio/FloatBuffer;

    .line 64
    :goto_0
    move-object/from16 v0, p15
    iput-object v0, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mInputScratch:[F
    move-object/from16 v1, p16
    iput-object v1, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mOutputScratch:[F
    return-void
.end method

.method private startTileTiming()V
    .registers 3
    invoke-static {}, Ljava/lang/System;->nanoTime()J
    move-result-wide v0
    iput-wide v0, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mStageStartNs:J
    return-void
.end method

.method private markTileStage(I)V
    .registers 9
    invoke-static {}, Ljava/lang/System;->nanoTime()J
    move-result-wide v0
    iget-wide v2, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mStageStartNs:J
    sub-long v4, v0, v2
    move v6, p1
    invoke-static {v6, v4, v5}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->recordTileStage(IJ)V
    iput-wide v0, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mStageStartNs:J
    return-void
.end method

.method private runTile(I)Z
    .registers 16

    .line 86
    const-string v0, "StyleOrtExecutor"

    .line 87
    nop

    .line 89
    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_0
    invoke-direct {p0}, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->startTileTiming()V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v10

    iget-object v3, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mStyledSmall:[B

    iget-object v4, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mBig:[B

    iget-object v5, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mTop16:[B

    iget-object v6, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mFb:Ljava/nio/FloatBuffer;

    iget v7, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mTy:I

    move v8, p1

    iget-object v9, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mInputScratch:[F
    invoke-static/range {v3 .. v9}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->fillColorfixTileClean([B[B[BLjava/nio/FloatBuffer;II[F)V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v12

    sub-long/2addr v12, v10

    const/4 v4, 0x0

    invoke-static {v4, v12, v13}, Lorg/haotian/leicaport/CasOrtSupport;->tilePhase(IJ)V

    # Both pinned and original runs contribute to the aggregate fill profile.
    const/4 v9, 0x0
    invoke-direct {p0, v9}, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->markTileStage(I)V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v10

    iget-object v3, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mPinnedState:[Ljava/lang/Object;

    if-eqz v3, :original_tile_run

    iget-object v4, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mSession:Ljava/lang/Object;

    iget v5, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mTy:I

    move v6, p1

    invoke-static {v3, v4, v5, v6}, Lorg/haotian/leicaport/CasOrtSupport;->runPinned([Ljava/lang/Object;Ljava/lang/Object;II)Ljava/nio/FloatBuffer;

    move-result-object v4

    const/4 v3, 0x0

    goto :tile_output_ready

    :original_tile_run

    .line 90
    iget-object v3, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mMk:Ljava/lang/reflect/Method;

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    iget-object v5, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mEnv:Ljava/lang/Object;

    aput-object v5, v4, v1

    iget-object v5, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mFb:Ljava/nio/FloatBuffer;

    const/4 v6, 0x1

    aput-object v5, v4, v6

    iget-object v5, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mShape:[J

    const/4 v7, 0x2

    aput-object v5, v4, v7

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 91
    :try_start_1
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 92
    const-string v5, "x6"

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    iget-object v5, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mRun:Ljava/lang/reflect/Method;

    iget-object v7, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mSession:Ljava/lang/Object;

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v5, v7, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 94
    invoke-static {v2}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->extractOutputFloatBuffer(Ljava/lang/Object;)Ljava/nio/FloatBuffer;

    move-result-object v4

    :tile_output_ready
    # Include output retrieval in model-run timing on either public ORT API.
    const/4 v9, 0x1
    invoke-direct {p0, v9}, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->markTileStage(I)V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v12

    sub-long/2addr v12, v10

    const/4 v5, 0x1

    invoke-static {v5, v12, v13}, Lorg/haotian/leicaport/CasOrtSupport;->tilePhase(IJ)V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v10

    .line 95
    const v5, 0xd8c00

    invoke-static {v4, v5}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->isOutputSane(Ljava/nio/FloatBuffer;I)Z

    move-result v5

    if-nez v5, :cond_0

    .line 96
    const-string v4, "colorfix tile output sanity check failed"

    invoke-static {v0, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 97
    nop

    .line 106
    invoke-static {v2}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 107
    invoke-static {v3}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 97
    return v1

    .line 99
    :cond_0
    :try_start_2
    iget-object v5, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mRowOut:[B
    iget v6, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mTy:I
    move v7, p1
    iget-object v8, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mOutputScratch:[F
    invoke-static/range {v4 .. v8}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->writeTileCenterToRow(Ljava/nio/FloatBuffer;[BII[F)V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v12

    sub-long/2addr v12, v10

    const/4 v5, 0x2

    invoke-static {v5, v12, v13}, Lorg/haotian/leicaport/CasOrtSupport;->tilePhase(IJ)V

    .line 100
    invoke-static {}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->onColorfixTileDone()V
    const/4 v9, 0x2
    invoke-direct {p0, v9}, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->markTileStage(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 101
    nop

    .line 106
    invoke-static {v2}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 107
    invoke-static {v3}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 101
    const/4 v6, 0x1
    return v6

    .line 102
    :catchall_0
    move-exception v4

    move-object v9, v3

    move-object v3, v2

    move-object v2, v9

    goto :goto_0

    :catchall_1
    move-exception v4

    move-object v3, v2

    .line 103
    :goto_0
    :try_start_3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "tileWorker fail y="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mTy:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " x="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v5, " err="

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 104
    nop

    .line 106
    invoke-static {v3}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 107
    invoke-static {v2}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 104
    return v1

    .line 106
    :catchall_2
    move-exception p1

    invoke-static {v3}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 107
    invoke-static {v2}, Lorg/haotian/leicaport/cpu/StyleOrtExecutor;->closeQuietly(Ljava/lang/Object;)V

    .line 108
    throw p1
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 69
    const/4 v0, -0x1

    :try_start_0
    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 71
    goto :goto_0

    .line 70
    :catchall_0
    move-exception v0

    .line 72
    :goto_0
    :pinned_run_start
    iget-object v0, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mEnv:Ljava/lang/Object;

    iget-object v1, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mSession:Ljava/lang/Object;

    iget-object v2, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mFb:Ljava/nio/FloatBuffer;

    invoke-static {v0, v1, v2}, Lorg/haotian/leicaport/CasOrtSupport;->preparePinned(Ljava/lang/Object;Ljava/lang/Object;Ljava/nio/FloatBuffer;)[Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mPinnedState:[Ljava/lang/Object;

    :row_next_tile
    iget-object v0, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mFailed:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_2

    .line 73
    iget-object v0, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mNextCol:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v0

    .line 74
    iget v1, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mNumCols:I

    if-lt v0, v1, :cond_0

    .line 75
    goto :goto_1

    .line 77
    :cond_0
    mul-int/lit16 v0, v0, 0x200

    .line 78
    invoke-direct {p0, v0}, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->runTile(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 79
    iget-object v0, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mFailed:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 80
    goto :goto_1

    .line 82
    :cond_1
    goto :row_next_tile

    .line 83
    :cond_2
    :goto_1
    :pinned_run_end
    .catchall {:pinned_run_start .. :pinned_run_end} :pinned_run_failure

    iget-object v0, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mPinnedState:[Ljava/lang/Object;

    invoke-static {v0}, Lorg/haotian/leicaport/CasOrtSupport;->closePinned([Ljava/lang/Object;)V

    return-void

    :pinned_run_failure
    move-exception v3

    iget-object v0, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mFailed:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p0, Lorg/haotian/leicaport/cpu/StyleOrtTileWorker;->mPinnedState:[Ljava/lang/Object;

    invoke-static {v0}, Lorg/haotian/leicaport/CasOrtSupport;->closePinned([Ljava/lang/Object;)V

    const-string v0, "StyleOrtExecutor"

    const-string v1, "Colorfix row worker failed"

    invoke-static {v0, v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
