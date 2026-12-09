.class final Lorg/haotian/palette/MotionEncoder;
.super Ljava/lang/Object;
.source "MotionEncoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/haotian/palette/MotionEncoder$Sample;
    }
.end annotation


# static fields
.field private static final IDENTITY:[F


# instance fields
.field private final app:Landroid/content/Context;

.field private appliedLook:Lorg/haotian/palette/MotionLook$Look;

.field private volatile audio:Landroid/media/AudioRecord;

.field private audioCodec:Landroid/media/MediaCodec;

.field private volatile audioFormat:Landroid/media/MediaFormat;

.field private final audioPermission:Z

.field private bufferedBytes:J

.field private volatile closed:Z

.field private codec:Landroid/media/MediaCodec;

.field private context:Landroid/opengl/EGLContext;

.field private coordinate:I

.field private display:Landroid/opengl/EGLDisplay;

.field private volatile failure:Ljava/lang/Throwable;

.field private final fbos:[I

.field private volatile format:Landroid/media/MediaFormat;

.field private final frames:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lorg/haotian/palette/MotionEncoder$Sample;",
            ">;"
        }
    .end annotation
.end field

.field private final framesLock:Ljava/lang/Object;

.field private final glLock:Ljava/lang/Object;

.field private final height:I

.field private volatile input:Landroid/view/Surface;

.field private final jobs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/haotian/palette/MotionPhoto$Job;",
            ">;"
        }
    .end annotation
.end field

.field private volatile lastEncodedUs:J

.field private lastFrameUs:J

.field private lookCoordinate:I

.field private lookCube:I

.field private lookCurve:I

.field private lookImage:I

.field private lookMono:I

.field private lookPosition:I

.field private lookProgram:I

.field private microphone:Ljava/lang/Thread;

.field private final palette:Lorg/haotian/palette/PaletteValues;

.field private paletteHandle:J

.field private final paletteKey:Ljava/lang/String;

.field private position:I

.field private program:I

.field private sampler:I

.field private shared:Landroid/opengl/EGLContext;

.field private final sound:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lorg/haotian/palette/MotionEncoder$Sample;",
            ">;"
        }
    .end annotation
.end field

.field private final sourceHeight:I

.field private final sourceWidth:I

.field private final style:I

.field private surface:Landroid/opengl/EGLSurface;

.field private final textures:[I

.field private final thread:Landroid/os/HandlerThread;

.field private uv:Ljava/nio/FloatBuffer;

.field private vertices:Ljava/nio/FloatBuffer;

.field private final width:I

.field private final worker:Landroid/os/Handler;


# direct methods
.method public static synthetic $r8$lambda$9DDUf_Rmwnd_VG_xQcUmUZOkPLc(Lorg/haotian/palette/MotionEncoder;)V
    .registers 1

    invoke-direct {p0}, Lorg/haotian/palette/MotionEncoder;->recordAudio()V

    return-void
.end method

.method public static synthetic $r8$lambda$buZ1SjYWhR2OteGDsmqDxLdaoe8(Lorg/haotian/palette/MotionEncoder;)V
    .registers 1

    invoke-direct {p0}, Lorg/haotian/palette/MotionEncoder;->prepare()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x10

    .line 25
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Lorg/haotian/palette/MotionEncoder;->IDENTITY:[F

    return-void

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;II)V
    .registers 7

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "MotionPhotoCodec"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/haotian/palette/MotionEncoder;->thread:Landroid/os/HandlerThread;

    .line 19
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lorg/haotian/palette/MotionEncoder;->framesLock:Ljava/lang/Object;

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lorg/haotian/palette/MotionEncoder;->glLock:Ljava/lang/Object;

    .line 20
    new-instance v1, Ljava/util/ArrayDeque;

    invoke-direct {v1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v1, p0, Lorg/haotian/palette/MotionEncoder;->frames:Ljava/util/ArrayDeque;

    new-instance v1, Ljava/util/ArrayDeque;

    invoke-direct {v1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v1, p0, Lorg/haotian/palette/MotionEncoder;->sound:Ljava/util/ArrayDeque;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lorg/haotian/palette/MotionEncoder;->jobs:Ljava/util/ArrayList;

    .line 23
    invoke-static {}, Lorg/haotian/palette/MotionLook;->style()I

    move-result v1

    iput v1, p0, Lorg/haotian/palette/MotionEncoder;->style:I

    invoke-static {}, Lorg/haotian/palette/PaletteEngine;->values()Lorg/haotian/palette/PaletteValues;

    move-result-object v1

    iput-object v1, p0, Lorg/haotian/palette/MotionEncoder;->palette:Lorg/haotian/palette/PaletteValues;

    invoke-virtual {v1}, Lorg/haotian/palette/PaletteValues;->pipeline()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/haotian/palette/MotionEncoder;->paletteKey:Ljava/lang/String;

    const/4 v1, 0x4

    .line 24
    new-array v1, v1, [I

    iput-object v1, p0, Lorg/haotian/palette/MotionEncoder;->textures:[I

    const/4 v1, 0x2

    new-array v2, v1, [I

    iput-object v2, p0, Lorg/haotian/palette/MotionEncoder;->fbos:[I

    .line 29
    iput-object p1, p0, Lorg/haotian/palette/MotionEncoder;->app:Landroid/content/Context;

    iput p2, p0, Lorg/haotian/palette/MotionEncoder;->sourceWidth:I

    iput p3, p0, Lorg/haotian/palette/MotionEncoder;->sourceHeight:I

    const-string v2, "android.permission.RECORD_AUDIO"

    invoke-virtual {p1, v2}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lorg/haotian/palette/MotionEncoder;->audioPermission:Z

    invoke-static {p2, p3}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    const/high16 v2, 0x44b40000    # 1440.0f

    div-float/2addr v2, p1

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p1, v2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    int-to-float p2, p2

    mul-float/2addr p2, p1

    float-to-int p2, p2

    and-int/lit8 p2, p2, -0x2

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p0, Lorg/haotian/palette/MotionEncoder;->width:I

    int-to-float p2, p3

    mul-float/2addr p2, p1

    float-to-int p1, p2

    and-int/lit8 p1, p1, -0x2

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lorg/haotian/palette/MotionEncoder;->height:I

    .line 30
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    new-instance p1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lorg/haotian/palette/MotionEncoder;->worker:Landroid/os/Handler;

    new-instance p2, Lorg/haotian/palette/MotionEncoder$3;

    invoke-direct {p2, p0}, Lorg/haotian/palette/MotionEncoder$3;-><init>(Lorg/haotian/palette/MotionEncoder;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic access$002(Lorg/haotian/palette/MotionEncoder;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;
    .registers 2

    .line 14
    iput-object p1, p0, Lorg/haotian/palette/MotionEncoder;->format:Landroid/media/MediaFormat;

    return-object p1
.end method

.method static synthetic access$102(Lorg/haotian/palette/MotionEncoder;Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .registers 2

    .line 14
    iput-object p1, p0, Lorg/haotian/palette/MotionEncoder;->failure:Ljava/lang/Throwable;

    return-object p1
.end method

.method static synthetic access$200(Lorg/haotian/palette/MotionEncoder;Z)V
    .registers 2

    .line 14
    invoke-direct {p0, p1}, Lorg/haotian/palette/MotionEncoder;->complete(Z)V

    return-void
.end method

.method static synthetic access$300(Lorg/haotian/palette/MotionEncoder;Lorg/haotian/palette/MotionEncoder$Sample;Z)V
    .registers 3

    .line 14
    invoke-direct {p0, p1, p2}, Lorg/haotian/palette/MotionEncoder;->add(Lorg/haotian/palette/MotionEncoder$Sample;Z)V

    return-void
.end method

.method static synthetic access$402(Lorg/haotian/palette/MotionEncoder;J)J
    .registers 3

    .line 14
    iput-wide p1, p0, Lorg/haotian/palette/MotionEncoder;->lastEncodedUs:J

    return-wide p1
.end method

.method private add(Lorg/haotian/palette/MotionEncoder$Sample;Z)V
    .registers 10

    .line 57
    iget-object v0, p0, Lorg/haotian/palette/MotionEncoder;->framesLock:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p2, :cond_0

    :try_start_0
    iget-object p2, p0, Lorg/haotian/palette/MotionEncoder;->sound:Ljava/util/ArrayDeque;

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lorg/haotian/palette/MotionEncoder;->frames:Ljava/util/ArrayDeque;

    :goto_0
    invoke-virtual {p2, p1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    iget-wide v1, p0, Lorg/haotian/palette/MotionEncoder;->bufferedBytes:J

    iget-object v3, p1, Lorg/haotian/palette/MotionEncoder$Sample;->bytes:[B

    array-length v3, v3

    int-to-long v3, v3

    add-long/2addr v1, v3

    iput-wide v1, p0, Lorg/haotian/palette/MotionEncoder;->bufferedBytes:J

    iget-wide v1, p1, Lorg/haotian/palette/MotionEncoder$Sample;->time:J

    const-wide/32 v3, 0x53ec60

    sub-long/2addr v1, v3

    .line 58
    :goto_1
    invoke-virtual {p2}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {p2}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/haotian/palette/MotionEncoder$Sample;

    iget-wide v3, p1, Lorg/haotian/palette/MotionEncoder$Sample;->time:J

    cmp-long p1, v3, v1

    if-ltz p1, :cond_1

    iget-wide v3, p0, Lorg/haotian/palette/MotionEncoder;->bufferedBytes:J

    const-wide/32 v5, 0x1400000

    cmp-long p1, v3, v5

    if-lez p1, :cond_2

    :cond_1
    iget-wide v3, p0, Lorg/haotian/palette/MotionEncoder;->bufferedBytes:J

    invoke-virtual {p2}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/haotian/palette/MotionEncoder$Sample;

    iget-object p1, p1, Lorg/haotian/palette/MotionEncoder$Sample;->bytes:[B

    array-length p1, p1

    int-to-long v5, p1

    sub-long/2addr v3, v5

    iput-wide v3, p0, Lorg/haotian/palette/MotionEncoder;->bufferedBytes:J

    goto :goto_1

    .line 59
    :cond_2
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private complete(Z)V
    .registers 12

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 64
    iget-object v1, p0, Lorg/haotian/palette/MotionEncoder;->framesLock:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v2, p0, Lorg/haotian/palette/MotionEncoder;->jobs:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/haotian/palette/MotionPhoto$Job;

    if-nez p1, :cond_1

    iget-wide v4, p0, Lorg/haotian/palette/MotionEncoder;->lastEncodedUs:J

    iget-wide v6, v3, Lorg/haotian/palette/MotionPhoto$Job;->at:J

    const-wide/32 v8, 0xf4240

    add-long/2addr v6, v8

    cmp-long v4, v4, v6

    if-ltz v4, :cond_0

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    monitor-exit v1

    return-void

    :cond_3
    new-instance v5, Ljava/util/ArrayList;

    iget-object p1, p0, Lorg/haotian/palette/MotionEncoder;->frames:Ljava/util/ArrayDeque;

    invoke-direct {v5, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v6, Ljava/util/ArrayList;

    iget-object p1, p0, Lorg/haotian/palette/MotionEncoder;->sound:Ljava/util/ArrayDeque;

    invoke-direct {v6, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 65
    iget-object v7, p0, Lorg/haotian/palette/MotionEncoder;->format:Landroid/media/MediaFormat;

    iget-object v8, p0, Lorg/haotian/palette/MotionEncoder;->audioFormat:Landroid/media/MediaFormat;

    .line 66
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lorg/haotian/palette/MotionPhoto$Job;

    sget-object v0, Lorg/haotian/palette/MotionPhoto;->FILES:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lorg/haotian/palette/MotionEncoder$2;

    move-object v3, p0

    invoke-direct/range {v2 .. v8}, Lorg/haotian/palette/MotionEncoder$2;-><init>(Lorg/haotian/palette/MotionEncoder;Lorg/haotian/palette/MotionPhoto$Job;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/media/MediaFormat;Landroid/media/MediaFormat;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_1

    :cond_4
    return-void

    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 64
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private expire(Lorg/haotian/palette/MotionPhoto$Job;)V
    .registers 4

    .line 61
    iget-object v0, p0, Lorg/haotian/palette/MotionEncoder;->framesLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object p0, p0, Lorg/haotian/palette/MotionEncoder;->jobs:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    new-instance p0, Ljava/io/IOException;

    const-string v1, "No video frames after shutter"

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {p1, v1, p0}, Lorg/haotian/palette/MotionPhoto$Job;->finish(Lorg/haotian/palette/MotionPhoto$Clip;Ljava/lang/Throwable;)V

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

.method private static floats([F)Ljava/nio/FloatBuffer;
    .registers 3

    .line 151
    array-length v0, p0

    mul-int/lit8 v0, v0, 0x4

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    return-object v0
.end method

.method private initProgram()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const v0, 0x8b31

    .line 135
    const-string v1, "attribute vec2 p;attribute vec2 t;varying vec2 uv;void main(){gl_Position=vec4(p,0.,1.);uv=t;}"

    invoke-direct {p0, v0, v1}, Lorg/haotian/palette/MotionEncoder;->shader(ILjava/lang/String;)I

    move-result v0

    const v1, 0x8b30

    .line 136
    const-string v2, "precision mediump float;varying vec2 uv;uniform sampler2D image;void main(){gl_FragColor=texture2D(image,uv);}"

    invoke-direct {p0, v1, v2}, Lorg/haotian/palette/MotionEncoder;->shader(ILjava/lang/String;)I

    move-result v1

    .line 137
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v2

    iput v2, p0, Lorg/haotian/palette/MotionEncoder;->program:I

    invoke-static {v2, v0}, Landroid/opengl/GLES20;->glAttachShader(II)V

    iget v2, p0, Lorg/haotian/palette/MotionEncoder;->program:I

    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    iget v2, p0, Lorg/haotian/palette/MotionEncoder;->program:I

    invoke-static {v2}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    const/4 v0, 0x1

    new-array v0, v0, [I

    iget v1, p0, Lorg/haotian/palette/MotionEncoder;->program:I

    const v2, 0x8b82

    const/4 v3, 0x0

    invoke-static {v1, v2, v0, v3}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    aget v0, v0, v3

    iget v1, p0, Lorg/haotian/palette/MotionEncoder;->program:I

    if-eqz v0, :cond_0

    .line 138
    const-string v0, "p"

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lorg/haotian/palette/MotionEncoder;->position:I

    iget v0, p0, Lorg/haotian/palette/MotionEncoder;->program:I

    const-string v1, "t"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lorg/haotian/palette/MotionEncoder;->coordinate:I

    iget v0, p0, Lorg/haotian/palette/MotionEncoder;->program:I

    const-string v1, "image"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lorg/haotian/palette/MotionEncoder;->sampler:I

    const/16 v0, 0x8

    new-array v1, v0, [F

    fill-array-data v1, :array_0

    invoke-static {v1}, Lorg/haotian/palette/MotionEncoder;->floats([F)Ljava/nio/FloatBuffer;

    move-result-object v1

    iput-object v1, p0, Lorg/haotian/palette/MotionEncoder;->vertices:Ljava/nio/FloatBuffer;

    new-array v0, v0, [F

    fill-array-data v0, :array_1

    invoke-static {v0}, Lorg/haotian/palette/MotionEncoder;->floats([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    iput-object v0, p0, Lorg/haotian/palette/MotionEncoder;->uv:Ljava/nio/FloatBuffer;

    return-void

    .line 137
    :cond_0
    new-instance p0, Ljava/io/IOException;

    invoke-static {v1}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :array_0
    .array-data 4
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method private mux(Lorg/haotian/palette/MotionPhoto$Job;Ljava/util/List;Ljava/util/List;Landroid/media/MediaFormat;Landroid/media/MediaFormat;)V
    .registers 35
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/haotian/palette/MotionPhoto$Job;",
            "Ljava/util/List<",
            "Lorg/haotian/palette/MotionEncoder$Sample;",
            ">;",
            "Ljava/util/List<",
            "Lorg/haotian/palette/MotionEncoder$Sample;",
            ">;",
            "Landroid/media/MediaFormat;",
            "Landroid/media/MediaFormat;",
            ")V"
        }
    .end annotation

    move-object/from16 v1, p1

    move-object/from16 v0, p2

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    .line 71
    const-string v4, "Motion cache cleanup: "

    const-string v5, "HaotianMotion"

    if-eqz v2, :cond_11

    :try_start_0
    iget-wide v8, v1, Lorg/haotian/palette/MotionPhoto$Job;->at:J

    const-wide/32 v10, 0x16e360

    sub-long/2addr v8, v10

    const/4 v11, 0x0

    const/4 v12, -0x1

    .line 72
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v13

    if-ge v11, v13, :cond_1

    invoke-interface {v0, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lorg/haotian/palette/MotionEncoder$Sample;

    invoke-virtual {v13}, Lorg/haotian/palette/MotionEncoder$Sample;->key()Z

    move-result v14

    if-eqz v14, :cond_0

    iget-wide v13, v13, Lorg/haotian/palette/MotionEncoder$Sample;->time:J

    cmp-long v13, v13, v8

    if-gtz v13, :cond_0

    move v12, v11

    :cond_0
    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    :cond_1
    if-gez v12, :cond_3

    const/4 v8, 0x0

    .line 73
    :goto_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v9

    if-ge v8, v9, :cond_3

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/haotian/palette/MotionEncoder$Sample;

    invoke-virtual {v9}, Lorg/haotian/palette/MotionEncoder$Sample;->key()Z

    move-result v9

    if-eqz v9, :cond_2

    move v12, v8

    goto :goto_2

    :cond_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_3
    :goto_2
    if-ltz v12, :cond_10

    .line 75
    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/haotian/palette/MotionEncoder$Sample;

    iget-wide v8, v8, Lorg/haotian/palette/MotionEncoder$Sample;->time:J

    move v11, v12

    const/4 v15, 0x0

    const-wide/16 v16, 0x0

    :goto_3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v10

    if-ge v11, v10, :cond_5

    invoke-interface {v0, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/haotian/palette/MotionEncoder$Sample;

    iget-wide v13, v10, Lorg/haotian/palette/MotionEncoder$Sample;->time:J

    iget-wide v6, v1, Lorg/haotian/palette/MotionPhoto$Job;->at:J

    const-wide/32 v19, 0xf4240

    add-long v6, v6, v19

    cmp-long v6, v13, v6

    if-lez v6, :cond_4

    goto :goto_4

    :cond_4
    iget-wide v6, v10, Lorg/haotian/palette/MotionEncoder$Sample;->time:J

    add-int/lit8 v15, v15, 0x1

    add-int/lit8 v11, v11, 0x1

    move-wide/from16 v16, v6

    goto :goto_3

    :cond_5
    :goto_4
    const/4 v6, 0x6

    if-lt v15, v6, :cond_f

    sub-long v6, v16, v8

    const-wide/32 v10, 0x30d40

    cmp-long v10, v6, v10

    if-ltz v10, :cond_f

    .line 77
    new-instance v10, Ljava/io/File;

    move-object/from16 v11, p0

    iget-object v11, v11, Lorg/haotian/palette/MotionEncoder;->app:Landroid/content/Context;

    invoke-virtual {v11}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v11

    const-string v13, "motion-photo"

    invoke-direct {v10, v11, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/io/File;->isDirectory()Z

    move-result v11

    if-nez v11, :cond_7

    invoke-virtual {v10}, Ljava/io/File;->mkdirs()Z

    move-result v11

    if-eqz v11, :cond_6

    goto :goto_5

    :cond_6
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Motion cache directory"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_7
    :goto_5
    const-string v11, "clip-"

    const-string v13, ".mp4"

    invoke-static {v11, v13, v10}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v10
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 78
    :try_start_1
    new-instance v11, Landroid/media/MediaMuxer;

    invoke-virtual {v10}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x0

    invoke-direct {v11, v13, v14}, Landroid/media/MediaMuxer;-><init>(Ljava/lang/String;I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    :try_start_2
    iget v13, v1, Lorg/haotian/palette/MotionPhoto$Job;->rotation:I

    rem-int/lit16 v13, v13, 0x168

    add-int/lit16 v13, v13, 0x168

    rem-int/lit16 v13, v13, 0x168

    invoke-virtual {v11, v13}, Landroid/media/MediaMuxer;->setOrientationHint(I)V

    .line 79
    invoke-virtual {v11, v2}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v2

    if-eqz v3, :cond_9

    invoke-interface/range {p3 .. p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_6
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_9

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v14, v18

    check-cast v14, Lorg/haotian/palette/MotionEncoder$Sample;

    move-wide/from16 v21, v8

    iget-wide v8, v14, Lorg/haotian/palette/MotionEncoder$Sample;->time:J

    cmp-long v8, v8, v21

    if-ltz v8, :cond_8

    iget-wide v8, v14, Lorg/haotian/palette/MotionEncoder$Sample;->time:J

    cmp-long v8, v8, v16

    if-gtz v8, :cond_8

    invoke-virtual {v11, v3}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v3

    goto :goto_7

    :cond_8
    move-wide/from16 v8, v21

    const/4 v14, 0x0

    goto :goto_6

    :cond_9
    move-wide/from16 v21, v8

    const/4 v3, -0x1

    .line 80
    :goto_7
    invoke-virtual {v11}, Landroid/media/MediaMuxer;->start()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    const/4 v8, 0x1

    :try_start_3
    new-instance v23, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct/range {v23 .. v23}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 81
    :goto_8
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v9

    if-ge v12, v9, :cond_b

    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/haotian/palette/MotionEncoder$Sample;

    iget-wide v13, v9, Lorg/haotian/palette/MotionEncoder$Sample;->time:J

    cmp-long v13, v13, v16

    if-lez v13, :cond_a

    goto :goto_9

    :cond_a
    iget-object v13, v9, Lorg/haotian/palette/MotionEncoder$Sample;->bytes:[B

    array-length v13, v13

    move v14, v12

    move/from16 v25, v13

    iget-wide v12, v9, Lorg/haotian/palette/MotionEncoder$Sample;->time:J

    sub-long v26, v12, v21

    iget v12, v9, Lorg/haotian/palette/MotionEncoder$Sample;->flags:I

    const/16 v24, 0x0

    move/from16 v28, v12

    invoke-virtual/range {v23 .. v28}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    move-object/from16 v12, v23

    iget-object v9, v9, Lorg/haotian/palette/MotionEncoder$Sample;->bytes:[B

    invoke-static {v9}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v9

    invoke-virtual {v11, v2, v9, v12}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    add-int/lit8 v9, v14, 0x1

    move-object/from16 v23, v12

    move v12, v9

    goto :goto_8

    :cond_b
    :goto_9
    move-object/from16 v12, v23

    if-ltz v3, :cond_d

    .line 82
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_c
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/haotian/palette/MotionEncoder$Sample;

    iget-wide v13, v2, Lorg/haotian/palette/MotionEncoder$Sample;->time:J

    cmp-long v9, v13, v21

    if-ltz v9, :cond_c

    iget-wide v13, v2, Lorg/haotian/palette/MotionEncoder$Sample;->time:J

    cmp-long v9, v13, v16

    if-gtz v9, :cond_c

    iget-object v9, v2, Lorg/haotian/palette/MotionEncoder$Sample;->bytes:[B

    array-length v9, v9

    iget-wide v13, v2, Lorg/haotian/palette/MotionEncoder$Sample;->time:J

    sub-long v26, v13, v21

    iget v13, v2, Lorg/haotian/palette/MotionEncoder$Sample;->flags:I

    const/16 v24, 0x0

    move/from16 v25, v9

    move-object/from16 v23, v12

    move/from16 v28, v13

    invoke-virtual/range {v23 .. v28}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    iget-object v2, v2, Lorg/haotian/palette/MotionEncoder$Sample;->bytes:[B

    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v11, v3, v2, v12}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    goto :goto_a

    .line 83
    :cond_d
    invoke-virtual {v11}, Landroid/media/MediaMuxer;->stop()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    invoke-virtual {v11}, Landroid/media/MediaMuxer;->release()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 84
    :try_start_5
    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v11

    long-to-int v0, v11

    new-array v0, v0, [B

    new-instance v2, Ljava/io/DataInputStream;

    new-instance v9, Ljava/io/FileInputStream;

    invoke-direct {v9, v10}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v9}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    :try_start_6
    invoke-virtual {v2, v0}, Ljava/io/DataInputStream;->readFully([B)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :try_start_7
    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V

    .line 85
    new-instance v2, Lorg/haotian/palette/MotionPhoto$Clip;

    iget-wide v11, v1, Lorg/haotian/palette/MotionPhoto$Job;->at:J

    sub-long v11, v11, v21

    invoke-static {v6, v7, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v11

    const-wide/16 v13, 0x0

    invoke-static {v13, v14, v11, v12}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v11

    invoke-direct {v2, v0, v11, v12}, Lorg/haotian/palette/MotionPhoto$Clip;-><init>([BJ)V

    const/4 v9, 0x0

    invoke-virtual {v1, v2, v9}, Lorg/haotian/palette/MotionPhoto$Job;->finish(Lorg/haotian/palette/MotionPhoto$Clip;Ljava/lang/Throwable;)V

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CLIP frames="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " durationUs="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " audio="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-ltz v3, :cond_e

    goto :goto_b

    :cond_e
    const/4 v8, 0x0

    :goto_b
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " rotation="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v1, Lorg/haotian/palette/MotionPhoto$Job;->rotation:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    if-eqz v10, :cond_14

    .line 88
    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    move-result v0

    if-nez v0, :cond_14

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :catchall_0
    move-exception v0

    move-object v3, v0

    .line 84
    :try_start_8
    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto :goto_c

    :catchall_1
    move-exception v0

    :try_start_9
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_c
    throw v3
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_9 .. :try_end_9} :catch_2
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    :catchall_2
    move-exception v0

    move v7, v8

    goto :goto_11

    :catch_0
    move-exception v0

    move v7, v8

    goto :goto_d

    :catchall_3
    move-exception v0

    move-object v6, v11

    goto :goto_e

    :catch_1
    move-exception v0

    const/4 v7, 0x0

    :goto_d
    const/4 v9, 0x0

    goto :goto_10

    :catchall_4
    move-exception v0

    const/4 v6, 0x0

    :goto_e
    const/4 v7, 0x0

    goto :goto_12

    :catch_2
    move-exception v0

    const/4 v7, 0x0

    const/4 v9, 0x0

    goto :goto_f

    .line 76
    :cond_f
    :try_start_a
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Live clip too short"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 74
    :cond_10
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Missing decodable key frame"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_5
    move-exception v0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v10, 0x0

    goto :goto_12

    :catch_3
    move-exception v0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_f
    const/4 v11, 0x0

    goto :goto_10

    .line 71
    :cond_11
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Missing video format"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_3
    .catch Ljava/lang/OutOfMemoryError; {:try_start_a .. :try_end_a} :catch_3
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 87
    :goto_10
    :try_start_b
    invoke-virtual {v1, v9, v0}, Lorg/haotian/palette/MotionPhoto$Job;->finish(Lorg/haotian/palette/MotionPhoto$Clip;Ljava/lang/Throwable;)V

    const-string v1, "Mux live photo"

    invoke-static {v5, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    if-eqz v11, :cond_13

    if-eqz v7, :cond_12

    .line 88
    :try_start_c
    invoke-virtual {v11}, Landroid/media/MediaMuxer;->stop()V
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_c} :catch_4

    :catch_4
    :cond_12
    :try_start_d
    invoke-virtual {v11}, Landroid/media/MediaMuxer;->release()V
    :try_end_d
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_d} :catch_5

    :catch_5
    :cond_13
    if-eqz v10, :cond_14

    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    move-result v0

    if-nez v0, :cond_14

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_14
    return-void

    :catchall_6
    move-exception v0

    :goto_11
    move-object v6, v11

    :goto_12
    if-eqz v6, :cond_16

    if-eqz v7, :cond_15

    :try_start_e
    invoke-virtual {v6}, Landroid/media/MediaMuxer;->stop()V
    :try_end_e
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_e} :catch_6

    :catch_6
    :cond_15
    :try_start_f
    invoke-virtual {v6}, Landroid/media/MediaMuxer;->release()V
    :try_end_f
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_f} :catch_7

    :catch_7
    :cond_16
    if-eqz v10, :cond_17

    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    move-result v1

    if-nez v1, :cond_17

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_17
    throw v0
.end method

.method private static params(I)V
    .registers 3

    const/16 v0, 0x2801

    const/16 v1, 0x2601

    .line 150
    invoke-static {p0, v0, v1}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v0, 0x2800

    invoke-static {p0, v0, v1}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v0, 0x2802

    const v1, 0x812f

    invoke-static {p0, v0, v1}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v0, 0x2803

    invoke-static {p0, v0, v1}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const v0, 0x806f

    if-ne p0, v0, :cond_0

    const v0, 0x8072

    invoke-static {p0, v0, v1}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    :cond_0
    return-void
.end method

.method private prepare()V
    .registers 9

    .line 34
    const-string v0, "HaotianMotion"

    .line 0
    const-string v1, "ENCODER "

    .line 34
    :try_start_0
    const-string v2, "video/avc"

    iget v3, p0, Lorg/haotian/palette/MotionEncoder;->width:I

    iget v4, p0, Lorg/haotian/palette/MotionEncoder;->height:I

    invoke-static {v2, v3, v4}, Landroid/media/MediaFormat;->createVideoFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v2

    .line 35
    const-string v3, "color-format"

    const v4, 0x7f000789

    invoke-virtual {v2, v3, v4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v3, "bitrate"

    iget v4, p0, Lorg/haotian/palette/MotionEncoder;->width:I

    iget v5, p0, Lorg/haotian/palette/MotionEncoder;->height:I

    mul-int/2addr v4, v5

    mul-int/lit8 v4, v4, 0x5

    const v5, 0x3d0900

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v3, "frame-rate"

    const/16 v4, 0x1e

    invoke-virtual {v2, v3, v4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v3, "i-frame-interval"

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 36
    const-string v3, "color-standard"

    invoke-virtual {v2, v3, v4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v3, "color-transfer"

    const/4 v5, 0x3

    invoke-virtual {v2, v3, v5}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v3, "color-range"

    const/4 v5, 0x2

    invoke-virtual {v2, v3, v5}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 37
    # cas OMX advertises AVC profiles but rejects an explicit profile in this Surface format.
    # Keep size, rate, bitrate and color metadata; let the codec negotiate its profile.
    invoke-static {}, Lorg/haotian/leicaport/CasCompat;->isCas()Z

    move-result v3

    if-nez v3, :profile_negotiated

    const-string v3, "profile"

    invoke-virtual {v2, v3, v4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    :profile_negotiated
    const-string v3, "max-bframes"

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 38
    new-instance v3, Landroid/media/MediaCodecList;

    invoke-direct {v3, v5}, Landroid/media/MediaCodecList;-><init>(I)V

    invoke-virtual {v3, v2}, Landroid/media/MediaCodecList;->findEncoderForFormat(Landroid/media/MediaFormat;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 39
    invoke-static {v3}, Landroid/media/MediaCodec;->createByCodecName(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v5

    iput-object v5, p0, Lorg/haotian/palette/MotionEncoder;->codec:Landroid/media/MediaCodec;

    .line 40
    new-instance v6, Lorg/haotian/palette/MotionEncoder$1;

    invoke-direct {v6, p0}, Lorg/haotian/palette/MotionEncoder$1;-><init>(Lorg/haotian/palette/MotionEncoder;)V

    iget-object v7, p0, Lorg/haotian/palette/MotionEncoder;->worker:Landroid/os/Handler;

    invoke-virtual {v5, v6, v7}, Landroid/media/MediaCodec;->setCallback(Landroid/media/MediaCodec$Callback;Landroid/os/Handler;)V

    .line 50
    iget-object v5, p0, Lorg/haotian/palette/MotionEncoder;->codec:Landroid/media/MediaCodec;

    const/4 v6, 0x0

    invoke-virtual {v5, v2, v6, v6, v4}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    iget-object v2, p0, Lorg/haotian/palette/MotionEncoder;->codec:Landroid/media/MediaCodec;

    invoke-virtual {v2}, Landroid/media/MediaCodec;->createInputSurface()Landroid/view/Surface;

    move-result-object v2

    iget-object v4, p0, Lorg/haotian/palette/MotionEncoder;->codec:Landroid/media/MediaCodec;

    invoke-virtual {v4}, Landroid/media/MediaCodec;->start()V

    iput-object v2, p0, Lorg/haotian/palette/MotionEncoder;->input:Landroid/view/Surface;

    .line 51
    iget-object v2, p0, Lorg/haotian/palette/MotionEncoder;->app:Landroid/content/Context;

    const-string v4, "android.permission.RECORD_AUDIO"

    invoke-virtual {v2, v4}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_0

    new-instance v2, Ljava/lang/Thread;

    new-instance v4, Lorg/haotian/palette/MotionEncoder$4;

    invoke-direct {v4, p0}, Lorg/haotian/palette/MotionEncoder$4;-><init>(Lorg/haotian/palette/MotionEncoder;)V

    const-string v5, "MotionPhotoAudio"

    invoke-direct {v2, v4, v5}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v2, p0, Lorg/haotian/palette/MotionEncoder;->microphone:Ljava/lang/Thread;

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 52
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lorg/haotian/palette/MotionEncoder;->width:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "x"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lorg/haotian/palette/MotionEncoder;->height:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " 30fps"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 38
    :cond_1
    new-instance v1, Ljava/io/IOException;

    const-string v2, "No supported AVC Surface encoder"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v1

    .line 53
    iput-object v1, p0, Lorg/haotian/palette/MotionEncoder;->failure:Ljava/lang/Throwable;

    const-string v2, "Encoder initialization"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-virtual {p0}, Lorg/haotian/palette/MotionEncoder;->close()V

    return-void
.end method

.method private recordAudio()V
    .registers 22

    move-object/from16 v1, p0

    .line 91
    const-string v0, "audio/mp4a-latm"

    const/16 v2, 0x10

    const/4 v3, 0x2

    const/4 v4, 0x0

    const v7, 0xbb80

    .line 93
    :try_start_0
    invoke-static {v7, v2, v3}, Landroid/media/AudioRecord;->getMinBufferSize(III)I

    move-result v2

    .line 94
    new-instance v5, Landroid/media/AudioRecord;

    mul-int/2addr v2, v3

    const/16 v6, 0x2000

    invoke-static {v2, v6}, Ljava/lang/Math;->max(II)I

    move-result v10

    const/4 v6, 0x5

    const/16 v8, 0x10

    const/4 v9, 0x2

    invoke-direct/range {v5 .. v10}, Landroid/media/AudioRecord;-><init>(IIIII)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    :try_start_1
    invoke-virtual {v5}, Landroid/media/AudioRecord;->getState()I

    move-result v2

    const/4 v6, 0x1

    if-ne v2, v6, :cond_7

    iput-object v5, v1, Lorg/haotian/palette/MotionEncoder;->audio:Landroid/media/AudioRecord;

    .line 95
    invoke-static {v0, v7, v6}, Landroid/media/MediaFormat;->createAudioFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v2

    const-string v7, "aac-profile"

    invoke-virtual {v2, v7, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v7, "bitrate"

    const v8, 0x17700

    invoke-virtual {v2, v7, v8}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v7, "max-input-size"

    const/16 v8, 0x1000

    invoke-virtual {v2, v7, v8}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 96
    invoke-static {v0}, Landroid/media/MediaCodec;->createEncoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v9
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    iput-object v9, v1, Lorg/haotian/palette/MotionEncoder;->audioCodec:Landroid/media/MediaCodec;

    invoke-virtual {v9, v2, v4, v4, v6}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    invoke-virtual {v9}, Landroid/media/MediaCodec;->start()V

    invoke-virtual {v5}, Landroid/media/AudioRecord;->startRecording()V

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    const-wide/16 v10, 0x3e8

    div-long/2addr v7, v10

    const/16 v0, 0x800

    .line 97
    new-array v2, v0, [B

    new-instance v10, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v10}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    const-wide/16 v11, 0x0

    move-wide/from16 v16, v11

    .line 98
    :goto_0
    iget-boolean v13, v1, Lorg/haotian/palette/MotionEncoder;->closed:Z

    if-nez v13, :cond_6

    const/4 v13, 0x0

    move-wide v14, v11

    invoke-virtual {v5, v2, v13, v0, v13}, Landroid/media/AudioRecord;->read([BIII)I

    move-result v12
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    if-gtz v12, :cond_1

    :try_start_3
    iget-boolean v0, v1, Lorg/haotian/palette/MotionEncoder;->closed:Z

    if-eqz v0, :cond_0

    goto/16 :goto_3

    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Microphone read "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    move-exception v0

    move-object v2, v4

    goto/16 :goto_8

    :cond_1
    const-wide/16 v14, 0x2710

    .line 99
    :try_start_4
    invoke-virtual {v9, v14, v15}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v11

    if-ltz v11, :cond_2

    invoke-virtual {v9, v11}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v14

    invoke-virtual {v14}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    invoke-virtual {v14, v2, v13, v12}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    const-wide/32 v14, 0xf4240

    mul-long v14, v14, v16

    const-wide/32 v19, 0xbb80

    div-long v14, v14, v19

    add-long/2addr v14, v7

    move/from16 v19, v13

    move-wide v13, v14

    const/4 v15, 0x0

    move-object/from16 v20, v10

    move v10, v11

    const/4 v11, 0x0

    move/from16 v18, v3

    move-object/from16 v0, v20

    const-wide/16 v3, 0x0

    invoke-virtual/range {v9 .. v15}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    goto :goto_1

    :cond_2
    move/from16 v18, v3

    move-object v0, v10

    const-wide/16 v3, 0x0

    :goto_1
    div-int/lit8 v12, v12, 0x2

    int-to-long v10, v12

    add-long v16, v16, v10

    .line 100
    :goto_2
    invoke-virtual {v9, v0, v3, v4}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v10

    const/4 v11, -0x2

    if-ne v10, v11, :cond_3

    invoke-virtual {v9}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v10

    iput-object v10, v1, Lorg/haotian/palette/MotionEncoder;->audioFormat:Landroid/media/MediaFormat;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_2

    :cond_3
    if-gez v10, :cond_4

    move-object v10, v0

    move-wide v11, v3

    move/from16 v3, v18

    const/16 v0, 0x800

    const/4 v4, 0x0

    goto :goto_0

    :cond_4
    :try_start_5
    iget v11, v0, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-lez v11, :cond_5

    iget v11, v0, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v11, v11, 0x2

    if-nez v11, :cond_5

    invoke-virtual {v9, v10}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v11

    iget v12, v0, Landroid/media/MediaCodec$BufferInfo;->offset:I

    invoke-virtual {v11, v12}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget v12, v0, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget v13, v0, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/2addr v12, v13

    invoke-virtual {v11, v12}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    iget v12, v0, Landroid/media/MediaCodec$BufferInfo;->size:I

    new-array v12, v12, [B

    invoke-virtual {v11, v12}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    new-instance v11, Lorg/haotian/palette/MotionEncoder$Sample;

    iget-wide v13, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iget v15, v0, Landroid/media/MediaCodec$BufferInfo;->flags:I

    invoke-direct {v11, v12, v13, v14, v15}, Lorg/haotian/palette/MotionEncoder$Sample;-><init>([BJI)V

    invoke-direct {v1, v11, v6}, Lorg/haotian/palette/MotionEncoder;->add(Lorg/haotian/palette/MotionEncoder$Sample;Z)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :cond_5
    const/4 v11, 0x0

    :try_start_6
    invoke-virtual {v9, v10, v11}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    goto :goto_2

    :catchall_1
    move-exception v0

    const/4 v11, 0x0

    invoke-virtual {v9, v10, v11}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    throw v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    :cond_6
    :goto_3
    move-object v2, v4

    .line 103
    iput-object v2, v1, Lorg/haotian/palette/MotionEncoder;->audio:Landroid/media/AudioRecord;

    :try_start_7
    invoke-virtual {v5}, Landroid/media/AudioRecord;->stop()V
    :try_end_7
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_0

    :catch_0
    invoke-virtual {v5}, Landroid/media/AudioRecord;->release()V

    if-eqz v9, :cond_a

    :try_start_8
    invoke-virtual {v9}, Landroid/media/MediaCodec;->stop()V
    :try_end_8
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_8} :catch_1

    :catch_1
    :try_start_9
    invoke-virtual {v9}, Landroid/media/MediaCodec;->release()V
    :try_end_9
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_9} :catch_7

    goto :goto_7

    :catch_2
    move-exception v0

    goto :goto_6

    .line 94
    :cond_7
    :try_start_a
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Microphone unavailable"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_3
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    :catchall_2
    move-exception v0

    const/4 v2, 0x0

    goto :goto_4

    :catch_3
    move-exception v0

    goto :goto_5

    :catchall_3
    move-exception v0

    const/4 v2, 0x0

    const/4 v5, 0x0

    :goto_4
    const/4 v9, 0x0

    goto :goto_8

    :catch_4
    move-exception v0

    const/4 v5, 0x0

    :goto_5
    const/4 v9, 0x0

    .line 102
    :goto_6
    :try_start_b
    iget-boolean v2, v1, Lorg/haotian/palette/MotionEncoder;->closed:Z

    if-nez v2, :cond_8

    const-string v2, "HaotianMotion"

    const-string v3, "Audio unavailable; retaining live image"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string v0, "\u9ea6\u514b\u98ce\u4e0d\u53ef\u7528\uff0c\u672c\u6b21\u5b9e\u51b5\u7167\u7247\u5c06\u4e0d\u5f55\u97f3"

    invoke-static {v0}, Lorg/haotian/palette/PaletteEngine;->notice(Ljava/lang/String;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    :cond_8
    const/4 v2, 0x0

    .line 103
    iput-object v2, v1, Lorg/haotian/palette/MotionEncoder;->audio:Landroid/media/AudioRecord;

    if-eqz v5, :cond_9

    :try_start_c
    invoke-virtual {v5}, Landroid/media/AudioRecord;->stop()V
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_c} :catch_5

    :catch_5
    invoke-virtual {v5}, Landroid/media/AudioRecord;->release()V

    :cond_9
    if-eqz v9, :cond_a

    :try_start_d
    invoke-virtual {v9}, Landroid/media/MediaCodec;->stop()V
    :try_end_d
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_d} :catch_6

    :catch_6
    :try_start_e
    invoke-virtual {v9}, Landroid/media/MediaCodec;->release()V
    :try_end_e
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_e} :catch_7

    :catch_7
    :cond_a
    :goto_7
    const/4 v2, 0x0

    iput-object v2, v1, Lorg/haotian/palette/MotionEncoder;->audioCodec:Landroid/media/MediaCodec;

    return-void

    :catchall_4
    move-exception v0

    const/4 v2, 0x0

    :goto_8
    iput-object v2, v1, Lorg/haotian/palette/MotionEncoder;->audio:Landroid/media/AudioRecord;

    if-eqz v5, :cond_b

    :try_start_f
    invoke-virtual {v5}, Landroid/media/AudioRecord;->stop()V
    :try_end_f
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_f} :catch_8

    :catch_8
    invoke-virtual {v5}, Landroid/media/AudioRecord;->release()V

    :cond_b
    if-eqz v9, :cond_c

    :try_start_10
    invoke-virtual {v9}, Landroid/media/MediaCodec;->stop()V
    :try_end_10
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_10} :catch_9

    :catch_9
    :try_start_11
    invoke-virtual {v9}, Landroid/media/MediaCodec;->release()V
    :try_end_11
    .catch Ljava/lang/RuntimeException; {:try_start_11 .. :try_end_11} :catch_a

    :catch_a
    :cond_c
    const/4 v2, 0x0

    iput-object v2, v1, Lorg/haotian/palette/MotionEncoder;->audioCodec:Landroid/media/MediaCodec;

    throw v0
.end method

.method private releaseGl()V
    .registers 7

    .line 152
    iget-object v0, p0, Lorg/haotian/palette/MotionEncoder;->context:Landroid/opengl/EGLContext;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lorg/haotian/palette/MotionEncoder;->display:Landroid/opengl/EGLDisplay;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lorg/haotian/palette/MotionEncoder;->surface:Landroid/opengl/EGLSurface;

    if-eqz v0, :cond_3

    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    invoke-virtual {v0, v2}, Landroid/opengl/EGLSurface;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lorg/haotian/palette/MotionEncoder;->display:Landroid/opengl/EGLDisplay;

    iget-object v2, p0, Lorg/haotian/palette/MotionEncoder;->surface:Landroid/opengl/EGLSurface;

    iget-object v3, p0, Lorg/haotian/palette/MotionEncoder;->context:Landroid/opengl/EGLContext;

    invoke-static {v0, v2, v2, v3}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    iget-wide v2, p0, Lorg/haotian/palette/MotionEncoder;->paletteHandle:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-eqz v0, :cond_0

    invoke-static {v2, v3}, Lorg/haotian/palette/PalettePreview;->nativeRelease(J)V

    iput-wide v4, p0, Lorg/haotian/palette/MotionEncoder;->paletteHandle:J

    :cond_0
    iget v0, p0, Lorg/haotian/palette/MotionEncoder;->program:I

    if-eqz v0, :cond_1

    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    :cond_1
    iget v0, p0, Lorg/haotian/palette/MotionEncoder;->lookProgram:I

    if-eqz v0, :cond_2

    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    :cond_2
    const/4 v0, 0x4

    iget-object v2, p0, Lorg/haotian/palette/MotionEncoder;->textures:[I

    invoke-static {v0, v2, v1}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    const/4 v0, 0x2

    iget-object v2, p0, Lorg/haotian/palette/MotionEncoder;->fbos:[I

    invoke-static {v0, v2, v1}, Landroid/opengl/GLES20;->glDeleteFramebuffers(I[II)V

    iget-object v0, p0, Lorg/haotian/palette/MotionEncoder;->display:Landroid/opengl/EGLDisplay;

    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v4, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v0, v2, v3, v4}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    iget-object v0, p0, Lorg/haotian/palette/MotionEncoder;->display:Landroid/opengl/EGLDisplay;

    iget-object v2, p0, Lorg/haotian/palette/MotionEncoder;->surface:Landroid/opengl/EGLSurface;

    invoke-static {v0, v2}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    :cond_3
    iget-object v0, p0, Lorg/haotian/palette/MotionEncoder;->display:Landroid/opengl/EGLDisplay;

    iget-object v2, p0, Lorg/haotian/palette/MotionEncoder;->context:Landroid/opengl/EGLContext;

    invoke-static {v0, v2}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z

    :cond_4
    iput v1, p0, Lorg/haotian/palette/MotionEncoder;->program:I

    iput v1, p0, Lorg/haotian/palette/MotionEncoder;->lookProgram:I

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/haotian/palette/MotionEncoder;->appliedLook:Lorg/haotian/palette/MotionLook$Look;

    iput-object v0, p0, Lorg/haotian/palette/MotionEncoder;->context:Landroid/opengl/EGLContext;

    iput-object v0, p0, Lorg/haotian/palette/MotionEncoder;->surface:Landroid/opengl/EGLSurface;

    iput-object v0, p0, Lorg/haotian/palette/MotionEncoder;->shared:Landroid/opengl/EGLContext;

    return-void
.end method

.method private renderLook(ILorg/haotian/palette/MotionLook$Look;)I
    .registers 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    .line 141
    iget v2, v0, Lorg/haotian/palette/MotionEncoder;->lookProgram:I

    const/4 v3, 0x4

    const/4 v4, 0x2

    const v5, 0x8d40

    const/16 v6, 0xde1

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-nez v2, :cond_2

    const v2, 0x8b31

    const-string v9, "#version 300 es\nin vec2 p;in vec2 t;out vec2 uv;void main(){gl_Position=vec4(p,0.,1.);uv=vec2(t.x,1.-t.y);}"

    invoke-direct {v0, v2, v9}, Lorg/haotian/palette/MotionEncoder;->shader(ILjava/lang/String;)I

    move-result v2

    const v9, 0x8b30

    const-string v10, "#version 300 es\nprecision highp float;precision highp sampler3D;in vec2 uv;uniform sampler2D image;uniform sampler3D cube;uniform sampler2D curve;uniform int mono;out vec4 color;void main(){vec3 c=texture(image,uv).rgb;c=texture(cube,(clamp(c,0.,1.)*16.+.5)/17.).rgb;if(mono!=0){float y=dot(c,vec3(.299,.587,.114));c=vec3(texture(curve,vec2((y*255.+.5)/256.,.5)).r);}color=vec4(c,1.);}"

    invoke-direct {v0, v9, v10}, Lorg/haotian/palette/MotionEncoder;->shader(ILjava/lang/String;)I

    move-result v9

    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v10

    iput v10, v0, Lorg/haotian/palette/MotionEncoder;->lookProgram:I

    invoke-static {v10, v2}, Landroid/opengl/GLES20;->glAttachShader(II)V

    iget v10, v0, Lorg/haotian/palette/MotionEncoder;->lookProgram:I

    invoke-static {v10, v9}, Landroid/opengl/GLES20;->glAttachShader(II)V

    iget v10, v0, Lorg/haotian/palette/MotionEncoder;->lookProgram:I

    invoke-static {v10}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    invoke-static {v2}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    invoke-static {v9}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    new-array v2, v7, [I

    iget v9, v0, Lorg/haotian/palette/MotionEncoder;->lookProgram:I

    const v10, 0x8b82

    invoke-static {v9, v10, v2, v8}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    aget v2, v2, v8

    iget v9, v0, Lorg/haotian/palette/MotionEncoder;->lookProgram:I

    if-eqz v2, :cond_1

    const-string v2, "p"

    invoke-static {v9, v2}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v2

    iput v2, v0, Lorg/haotian/palette/MotionEncoder;->lookPosition:I

    iget v2, v0, Lorg/haotian/palette/MotionEncoder;->lookProgram:I

    const-string v9, "t"

    invoke-static {v2, v9}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v2

    iput v2, v0, Lorg/haotian/palette/MotionEncoder;->lookCoordinate:I

    iget v2, v0, Lorg/haotian/palette/MotionEncoder;->lookProgram:I

    const-string v9, "image"

    invoke-static {v2, v9}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v2

    iput v2, v0, Lorg/haotian/palette/MotionEncoder;->lookImage:I

    iget v2, v0, Lorg/haotian/palette/MotionEncoder;->lookProgram:I

    const-string v9, "cube"

    invoke-static {v2, v9}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v2

    iput v2, v0, Lorg/haotian/palette/MotionEncoder;->lookCube:I

    iget v2, v0, Lorg/haotian/palette/MotionEncoder;->lookProgram:I

    const-string v9, "curve"

    invoke-static {v2, v9}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v2

    iput v2, v0, Lorg/haotian/palette/MotionEncoder;->lookCurve:I

    iget v2, v0, Lorg/haotian/palette/MotionEncoder;->lookProgram:I

    const-string v9, "mono"

    invoke-static {v2, v9}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v2

    iput v2, v0, Lorg/haotian/palette/MotionEncoder;->lookMono:I

    iget-object v2, v0, Lorg/haotian/palette/MotionEncoder;->textures:[I

    invoke-static {v3, v2, v8}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    iget-object v2, v0, Lorg/haotian/palette/MotionEncoder;->fbos:[I

    invoke-static {v4, v2, v8}, Landroid/opengl/GLES20;->glGenFramebuffers(I[II)V

    move v2, v8

    :goto_0
    if-ge v2, v4, :cond_2

    .line 142
    iget-object v9, v0, Lorg/haotian/palette/MotionEncoder;->textures:[I

    aget v9, v9, v2

    invoke-static {v6, v9}, Landroid/opengl/GLES20;->glBindTexture(II)V

    invoke-static {v6}, Lorg/haotian/palette/MotionEncoder;->params(I)V

    iget v13, v0, Lorg/haotian/palette/MotionEncoder;->width:I

    iget v14, v0, Lorg/haotian/palette/MotionEncoder;->height:I

    const/16 v17, 0x1401

    const/16 v18, 0x0

    const/16 v10, 0xde1

    const/4 v11, 0x0

    const/16 v12, 0x1908

    const/4 v15, 0x0

    const/16 v16, 0x1908

    invoke-static/range {v10 .. v18}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    iget-object v9, v0, Lorg/haotian/palette/MotionEncoder;->fbos:[I

    aget v9, v9, v2

    invoke-static {v5, v9}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    iget-object v9, v0, Lorg/haotian/palette/MotionEncoder;->textures:[I

    aget v9, v9, v2

    const v10, 0x8ce0

    invoke-static {v5, v10, v6, v9, v8}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    invoke-static {v5}, Landroid/opengl/GLES20;->glCheckFramebufferStatus(I)I

    move-result v9

    const v10, 0x8cd5

    if-ne v9, v10, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Live filter framebuffer"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 141
    :cond_1
    new-instance v0, Ljava/io/IOException;

    invoke-static {v9}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 144
    :cond_2
    iget v2, v0, Lorg/haotian/palette/MotionEncoder;->width:I

    iget v9, v0, Lorg/haotian/palette/MotionEncoder;->height:I

    invoke-static {v8, v8, v2, v9}, Landroid/opengl/GLES20;->glViewport(IIII)V

    const/16 v2, 0xb71

    invoke-static {v2}, Landroid/opengl/GLES20;->glDisable(I)V

    const/16 v2, 0xbe2

    invoke-static {v2}, Landroid/opengl/GLES20;->glDisable(I)V

    const/16 v2, 0xc11

    invoke-static {v2}, Landroid/opengl/GLES20;->glDisable(I)V

    iget v2, v0, Lorg/haotian/palette/MotionEncoder;->lookProgram:I

    invoke-static {v2}, Landroid/opengl/GLES20;->glUseProgram(I)V

    iget-object v2, v0, Lorg/haotian/palette/MotionEncoder;->fbos:[I

    aget v2, v2, v8

    invoke-static {v5, v2}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    const v2, 0x84c0

    invoke-static {v2}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    move/from16 v2, p1

    invoke-static {v6, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    iget v2, v0, Lorg/haotian/palette/MotionEncoder;->lookImage:I

    invoke-static {v2, v8}, Landroid/opengl/GLES20;->glUniform1i(II)V

    const v2, 0x84c1

    invoke-static {v2}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    iget-object v2, v0, Lorg/haotian/palette/MotionEncoder;->textures:[I

    aget v2, v2, v4

    const v5, 0x806f

    invoke-static {v5, v2}, Landroid/opengl/GLES30;->glBindTexture(II)V

    iget v2, v0, Lorg/haotian/palette/MotionEncoder;->lookCube:I

    invoke-static {v2, v7}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 145
    iget-object v2, v0, Lorg/haotian/palette/MotionEncoder;->appliedLook:Lorg/haotian/palette/MotionLook$Look;

    const/16 v9, 0xcf5

    if-eq v2, v1, :cond_3

    invoke-static {v5}, Lorg/haotian/palette/MotionEncoder;->params(I)V

    invoke-static {v9, v7}, Landroid/opengl/GLES20;->glPixelStorei(II)V

    iget-object v2, v1, Lorg/haotian/palette/MotionLook$Look;->lut:[B

    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v19

    const v10, 0x806f

    const/4 v11, 0x0

    const v12, 0x8051

    const/16 v13, 0x11

    const/16 v14, 0x11

    const/16 v15, 0x11

    const/16 v16, 0x0

    const/16 v17, 0x1907

    const/16 v18, 0x1401

    invoke-static/range {v10 .. v19}, Landroid/opengl/GLES30;->glTexImage3D(IIIIIIIIILjava/nio/Buffer;)V

    :cond_3
    const v2, 0x84c2

    .line 146
    invoke-static {v2}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    iget-object v2, v0, Lorg/haotian/palette/MotionEncoder;->textures:[I

    const/4 v5, 0x3

    aget v2, v2, v5

    invoke-static {v6, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    iget v2, v0, Lorg/haotian/palette/MotionEncoder;->lookCurve:I

    invoke-static {v2, v4}, Landroid/opengl/GLES20;->glUniform1i(II)V

    iget-object v2, v0, Lorg/haotian/palette/MotionEncoder;->appliedLook:Lorg/haotian/palette/MotionLook$Look;

    if-eq v2, v1, :cond_6

    invoke-static {v6}, Lorg/haotian/palette/MotionEncoder;->params(I)V

    iget-object v2, v1, Lorg/haotian/palette/MotionLook$Look;->mono:[B

    if-nez v2, :cond_5

    const/16 v2, 0x100

    new-array v4, v2, [B

    move v5, v8

    :goto_1
    if-ge v5, v2, :cond_4

    int-to-byte v6, v5

    aput-byte v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_4
    move-object v2, v4

    :cond_5
    invoke-static {v9, v7}, Landroid/opengl/GLES20;->glPixelStorei(II)V

    const/16 v17, 0x1401

    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v18

    const/16 v10, 0xde1

    const/4 v11, 0x0

    const v12, 0x8229

    const/16 v13, 0x100

    const/4 v14, 0x1

    const/4 v15, 0x0

    const/16 v16, 0x1903

    invoke-static/range {v10 .. v18}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    iput-object v1, v0, Lorg/haotian/palette/MotionEncoder;->appliedLook:Lorg/haotian/palette/MotionLook$Look;

    .line 147
    :cond_6
    iget v2, v0, Lorg/haotian/palette/MotionEncoder;->lookMono:I

    iget-object v1, v1, Lorg/haotian/palette/MotionLook$Look;->mono:[B

    if-nez v1, :cond_7

    move v1, v8

    goto :goto_2

    :cond_7
    move v1, v7

    :goto_2
    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glUniform1i(II)V

    iget-object v1, v0, Lorg/haotian/palette/MotionEncoder;->vertices:Ljava/nio/FloatBuffer;

    invoke-virtual {v1, v8}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v1, v0, Lorg/haotian/palette/MotionEncoder;->uv:Ljava/nio/FloatBuffer;

    invoke-virtual {v1, v8}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    iget v1, v0, Lorg/haotian/palette/MotionEncoder;->lookPosition:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    iget v1, v0, Lorg/haotian/palette/MotionEncoder;->lookCoordinate:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    iget v9, v0, Lorg/haotian/palette/MotionEncoder;->lookPosition:I

    const/4 v13, 0x0

    iget-object v14, v0, Lorg/haotian/palette/MotionEncoder;->vertices:Ljava/nio/FloatBuffer;

    const/4 v10, 0x2

    const/16 v11, 0x1406

    const/4 v12, 0x0

    invoke-static/range {v9 .. v14}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    iget v15, v0, Lorg/haotian/palette/MotionEncoder;->lookCoordinate:I

    const/16 v19, 0x0

    iget-object v1, v0, Lorg/haotian/palette/MotionEncoder;->uv:Ljava/nio/FloatBuffer;

    const/16 v16, 0x2

    const/16 v17, 0x1406

    const/16 v18, 0x0

    move-object/from16 v20, v1

    invoke-static/range {v15 .. v20}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    const/4 v1, 0x5

    invoke-static {v1, v8, v3}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 148
    iget-object v1, v0, Lorg/haotian/palette/MotionEncoder;->palette:Lorg/haotian/palette/PaletteValues;

    invoke-virtual {v1}, Lorg/haotian/palette/PaletteValues;->active()Z

    move-result v1

    if-nez v1, :cond_8

    iget-object v0, v0, Lorg/haotian/palette/MotionEncoder;->textures:[I

    aget v0, v0, v8

    return v0

    :cond_8
    invoke-static {}, Lorg/haotian/palette/PaletteEngine;->load()V

    iget-wide v1, v0, Lorg/haotian/palette/MotionEncoder;->paletteHandle:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_9

    invoke-static {}, Lorg/haotian/palette/PaletteEngine;->library()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/haotian/palette/PalettePreview;->nativeCreate(Ljava/lang/String;)J

    move-result-wide v1

    iput-wide v1, v0, Lorg/haotian/palette/MotionEncoder;->paletteHandle:J

    :cond_9
    iget-wide v1, v0, Lorg/haotian/palette/MotionEncoder;->paletteHandle:J

    cmp-long v1, v1, v3

    if-eqz v1, :cond_b

    iget-object v1, v0, Lorg/haotian/palette/MotionEncoder;->palette:Lorg/haotian/palette/PaletteValues;

    invoke-static {v1}, Lorg/haotian/palette/PaletteEngine;->filter(Lorg/haotian/palette/PaletteValues;)Lorg/haotian/palette/NativeFilters$Spec;

    move-result-object v1

    iget-wide v9, v0, Lorg/haotian/palette/MotionEncoder;->paletteHandle:J

    iget-object v2, v0, Lorg/haotian/palette/MotionEncoder;->textures:[I

    aget v11, v2, v8

    iget-object v2, v0, Lorg/haotian/palette/MotionEncoder;->fbos:[I

    aget v12, v2, v7

    iget v13, v0, Lorg/haotian/palette/MotionEncoder;->width:I

    iget v14, v0, Lorg/haotian/palette/MotionEncoder;->height:I

    sget-object v15, Lorg/haotian/palette/MotionEncoder;->IDENTITY:[F

    iget-object v2, v0, Lorg/haotian/palette/MotionEncoder;->paletteKey:Ljava/lang/String;

    if-nez v1, :cond_a

    const/4 v1, 0x0

    goto :goto_3

    :cond_a
    iget-object v1, v1, Lorg/haotian/palette/NativeFilters$Spec;->lut:Landroid/graphics/Bitmap;

    :goto_3
    move-object/from16 v17, v1

    iget-object v1, v0, Lorg/haotian/palette/MotionEncoder;->palette:Lorg/haotian/palette/PaletteValues;

    iget v1, v1, Lorg/haotian/palette/PaletteValues;->filterId:I

    move/from16 v18, v1

    move-object/from16 v16, v2

    invoke-static/range {v9 .. v18}, Lorg/haotian/palette/PalettePreview;->nativeDraw(JIIII[FLjava/lang/String;Landroid/graphics/Bitmap;I)V

    iget-object v0, v0, Lorg/haotian/palette/MotionEncoder;->textures:[I

    aget v0, v0, v7

    return v0

    :cond_b
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Live palette initialization"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private shader(ILjava/lang/String;)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 133
    invoke-static {p1}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result p0

    invoke-static {p0, p2}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    invoke-static {p0}, Landroid/opengl/GLES20;->glCompileShader(I)V

    const/4 p1, 0x1

    new-array p1, p1, [I

    const p2, 0x8b81

    const/4 v0, 0x0

    invoke-static {p0, p2, p1, v0}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    aget p1, p1, v0

    if-eqz p1, :cond_0

    return p0

    :cond_0
    new-instance p1, Ljava/io/IOException;

    invoke-static {p0}, Landroid/opengl/GLES20;->glGetShaderInfoLog(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method capture(Lorg/haotian/palette/MotionPhoto$Job;)V
    .registers 6

    .line 60
    iget-object v0, p0, Lorg/haotian/palette/MotionEncoder;->framesLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Lorg/haotian/palette/MotionEncoder;->closed:Z

    const/4 v2, 0x0

    if-nez v1, :cond_2

    iget-object v1, p0, Lorg/haotian/palette/MotionEncoder;->failure:Ljava/lang/Throwable;

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lorg/haotian/palette/MotionEncoder;->jobs:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x4

    if-lt v1, v3, :cond_1

    new-instance p0, Ljava/io/IOException;

    const-string v1, "Motion queue full"

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lorg/haotian/palette/MotionEncoder;->jobs:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lorg/haotian/palette/MotionEncoder;->worker:Landroid/os/Handler;

    new-instance v1, Lorg/haotian/palette/MotionEncoder$5;

    invoke-direct {v1, p0}, Lorg/haotian/palette/MotionEncoder$5;-><init>(Lorg/haotian/palette/MotionEncoder;)V

    const-wide/16 v2, 0x47e

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    iget-object v0, p0, Lorg/haotian/palette/MotionEncoder;->worker:Landroid/os/Handler;

    new-instance v1, Lorg/haotian/palette/MotionEncoder$6;

    invoke-direct {v1, p0, p1}, Lorg/haotian/palette/MotionEncoder$6;-><init>(Lorg/haotian/palette/MotionEncoder;Lorg/haotian/palette/MotionPhoto$Job;)V

    const-wide/16 p0, 0xbb8

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_2
    :goto_0
    :try_start_1
    new-instance p0, Ljava/io/IOException;

    const-string v1, "Encoder unavailable"

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_1
    invoke-virtual {p1, v2, p0}, Lorg/haotian/palette/MotionPhoto$Job;->finish(Lorg/haotian/palette/MotionPhoto$Clip;Ljava/lang/Throwable;)V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method close()V
    .registers 3

    .line 153
    iget-boolean v0, p0, Lorg/haotian/palette/MotionEncoder;->closed:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/haotian/palette/MotionEncoder;->closed:Z

    iget-object v0, p0, Lorg/haotian/palette/MotionEncoder;->audio:Landroid/media/AudioRecord;

    if-eqz v0, :cond_1

    :try_start_0
    invoke-virtual {v0}, Landroid/media/AudioRecord;->stop()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    iget-object v0, p0, Lorg/haotian/palette/MotionEncoder;->worker:Landroid/os/Handler;

    new-instance v1, Lorg/haotian/palette/MotionEncoder$0;

    invoke-direct {v1, p0}, Lorg/haotian/palette/MotionEncoder$0;-><init>(Lorg/haotian/palette/MotionEncoder;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method frame(III)V
    .registers 41
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    const-string v1, "Encoder swap "

    const-string v2, "Encoder EGL allocation "

    .line 106
    iget-object v3, v0, Lorg/haotian/palette/MotionEncoder;->failure:Ljava/lang/Throwable;

    if-nez v3, :cond_12

    iget-object v3, v0, Lorg/haotian/palette/MotionEncoder;->input:Landroid/view/Surface;

    iget-boolean v4, v0, Lorg/haotian/palette/MotionEncoder;->closed:Z

    if-nez v4, :cond_11

    if-nez v3, :cond_0

    goto/16 :goto_4

    .line 107
    :cond_0
    invoke-static {}, Lorg/haotian/palette/MotionLook;->get()Lorg/haotian/palette/MotionLook$Look;

    move-result-object v4

    if-nez v4, :cond_1

    goto/16 :goto_4

    .line 110
    :cond_1
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    const-wide/16 v7, 0x3e8

    div-long/2addr v5, v7

    iget-wide v9, v0, Lorg/haotian/palette/MotionEncoder;->lastFrameUs:J

    const-wide/16 v11, 0x0

    cmp-long v13, v9, v11

    if-eqz v13, :cond_2

    cmp-long v13, v5, v9

    if-gez v13, :cond_2

    goto/16 :goto_4

    :cond_2
    cmp-long v13, v9, v11

    const-wide/32 v14, 0x8235

    if-eqz v13, :cond_4

    sub-long v16, v5, v9

    const-wide/32 v18, 0x186a0

    cmp-long v13, v16, v18

    if-lez v13, :cond_3

    goto :goto_0

    :cond_3
    add-long/2addr v9, v14

    goto :goto_1

    :cond_4
    :goto_0
    add-long v9, v5, v14

    :goto_1
    iput-wide v9, v0, Lorg/haotian/palette/MotionEncoder;->lastFrameUs:J

    .line 111
    iget-object v9, v0, Lorg/haotian/palette/MotionEncoder;->glLock:Ljava/lang/Object;

    monitor-enter v9

    :try_start_0
    iget-boolean v10, v0, Lorg/haotian/palette/MotionEncoder;->closed:Z

    if-eqz v10, :cond_5

    monitor-exit v9

    return-void

    .line 112
    :cond_5
    invoke-static {}, Landroid/opengl/EGL14;->eglGetCurrentDisplay()Landroid/opengl/EGLDisplay;

    move-result-object v13

    invoke-static {}, Landroid/opengl/EGL14;->eglGetCurrentContext()Landroid/opengl/EGLContext;

    move-result-object v10

    sget-object v14, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-virtual {v10, v14}, Landroid/opengl/EGLContext;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_6

    monitor-exit v9

    return-void

    :cond_6
    const/16 v14, 0x3059

    .line 113
    invoke-static {v14}, Landroid/opengl/EGL14;->eglGetCurrentSurface(I)Landroid/opengl/EGLSurface;

    move-result-object v14

    const/16 v15, 0x305a

    invoke-static {v15}, Landroid/opengl/EGL14;->eglGetCurrentSurface(I)Landroid/opengl/EGLSurface;

    move-result-object v15

    move-wide/from16 p2, v7

    const v7, 0x9117

    const/4 v8, 0x0

    move-wide/from16 v21, v11

    .line 114
    invoke-static {v7, v8}, Landroid/opengl/GLES30;->glFenceSync(II)J

    move-result-wide v11

    invoke-static {}, Landroid/opengl/GLES20;->glFlush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 116
    :try_start_1
    iget-object v7, v0, Lorg/haotian/palette/MotionEncoder;->context:Landroid/opengl/EGLContext;

    if-eqz v7, :cond_7

    iget-object v7, v0, Lorg/haotian/palette/MotionEncoder;->shared:Landroid/opengl/EGLContext;

    invoke-virtual {v10, v7}, Landroid/opengl/EGLContext;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7

    invoke-direct {v0}, Lorg/haotian/palette/MotionEncoder;->releaseGl()V

    .line 117
    :cond_7
    iget-object v7, v0, Lorg/haotian/palette/MotionEncoder;->context:Landroid/opengl/EGLContext;

    if-nez v7, :cond_a

    iput-object v13, v0, Lorg/haotian/palette/MotionEncoder;->display:Landroid/opengl/EGLDisplay;

    iput-object v10, v0, Lorg/haotian/palette/MotionEncoder;->shared:Landroid/opengl/EGLContext;

    const/4 v7, 0x1

    move/from16 v23, v8

    new-array v8, v7, [Landroid/opengl/EGLConfig;

    new-array v7, v7, [I

    move-wide/from16 v24, v5

    const/16 v5, 0xd

    new-array v5, v5, [I

    fill-array-data v5, :array_0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/16 v18, 0x1

    const/16 v20, 0x0

    move-object v6, v15

    const/4 v15, 0x0

    const/16 v17, 0x0

    move-object/from16 v16, v14

    move-object v14, v5

    move-object/from16 v5, v16

    move-object/from16 v19, v7

    move-object/from16 v16, v8

    .line 118
    :try_start_2
    invoke-static/range {v13 .. v20}, Landroid/opengl/EGL14;->eglChooseConfig(Landroid/opengl/EGLDisplay;[II[Landroid/opengl/EGLConfig;II[II)Z

    move-result v7

    if-eqz v7, :cond_9

    aget v7, v19, v23

    if-eqz v7, :cond_9

    .line 119
    iget-object v7, v0, Lorg/haotian/palette/MotionEncoder;->display:Landroid/opengl/EGLDisplay;

    aget-object v8, v16, v23

    const/16 v14, 0x3098

    const/4 v15, 0x3

    move-object/from16 v17, v1

    const/16 v1, 0x3038

    filled-new-array {v14, v15, v1}, [I

    move-result-object v14

    move/from16 v15, v23

    invoke-static {v7, v8, v10, v14, v15}, Landroid/opengl/EGL14;->eglCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;[II)Landroid/opengl/EGLContext;

    move-result-object v7

    iput-object v7, v0, Lorg/haotian/palette/MotionEncoder;->context:Landroid/opengl/EGLContext;

    iget-object v7, v0, Lorg/haotian/palette/MotionEncoder;->display:Landroid/opengl/EGLDisplay;

    aget-object v8, v16, v15

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-static {v7, v8, v3, v1, v15}, Landroid/opengl/EGL14;->eglCreateWindowSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Ljava/lang/Object;[II)Landroid/opengl/EGLSurface;

    move-result-object v1

    iput-object v1, v0, Lorg/haotian/palette/MotionEncoder;->surface:Landroid/opengl/EGLSurface;

    .line 120
    iget-object v1, v0, Lorg/haotian/palette/MotionEncoder;->context:Landroid/opengl/EGLContext;

    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-virtual {v1, v3}, Landroid/opengl/EGLContext;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    iget-object v1, v0, Lorg/haotian/palette/MotionEncoder;->surface:Landroid/opengl/EGLSurface;

    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    invoke-virtual {v1, v3}, Landroid/opengl/EGLSurface;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    goto :goto_2

    :cond_8
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Landroid/opengl/EGL14;->eglGetError()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 118
    :cond_9
    new-instance v0, Ljava/io/IOException;

    const-string v1, "No recordable EGL config"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a
    move-object/from16 v17, v1

    move-wide/from16 v24, v5

    move-object v5, v14

    move-object v6, v15

    .line 122
    :goto_2
    iget-object v1, v0, Lorg/haotian/palette/MotionEncoder;->display:Landroid/opengl/EGLDisplay;

    iget-object v2, v0, Lorg/haotian/palette/MotionEncoder;->surface:Landroid/opengl/EGLSurface;

    iget-object v3, v0, Lorg/haotian/palette/MotionEncoder;->context:Landroid/opengl/EGLContext;

    invoke-static {v1, v2, v2, v3}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    move-result v1

    if-eqz v1, :cond_f

    cmp-long v1, v11, v21

    if-eqz v1, :cond_b

    const-wide/16 v2, -0x1

    const/4 v15, 0x0

    .line 123
    invoke-static {v11, v12, v15, v2, v3}, Landroid/opengl/GLES30;->glWaitSync(JIJ)V

    .line 124
    :cond_b
    iget v2, v0, Lorg/haotian/palette/MotionEncoder;->program:I

    if-nez v2, :cond_c

    invoke-direct {v0}, Lorg/haotian/palette/MotionEncoder;->initProgram()V

    :cond_c
    move/from16 v2, p1

    .line 125
    invoke-direct {v0, v2, v4}, Lorg/haotian/palette/MotionEncoder;->renderLook(ILorg/haotian/palette/MotionLook$Look;)I

    move-result v2

    const v3, 0x8d40

    const/4 v15, 0x0

    .line 126
    invoke-static {v3, v15}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 127
    iget v3, v0, Lorg/haotian/palette/MotionEncoder;->width:I

    iget v4, v0, Lorg/haotian/palette/MotionEncoder;->height:I

    invoke-static {v15, v15, v3, v4}, Landroid/opengl/GLES20;->glViewport(IIII)V

    const/16 v3, 0xb71

    invoke-static {v3}, Landroid/opengl/GLES20;->glDisable(I)V

    const/16 v3, 0xbe2

    invoke-static {v3}, Landroid/opengl/GLES20;->glDisable(I)V

    const/16 v3, 0xc11

    invoke-static {v3}, Landroid/opengl/GLES20;->glDisable(I)V

    iget v3, v0, Lorg/haotian/palette/MotionEncoder;->program:I

    invoke-static {v3}, Landroid/opengl/GLES20;->glUseProgram(I)V

    const v3, 0x84c0

    invoke-static {v3}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    const/16 v3, 0xde1

    invoke-static {v3, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    iget v2, v0, Lorg/haotian/palette/MotionEncoder;->sampler:I

    const/4 v15, 0x0

    invoke-static {v2, v15}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 128
    iget-object v2, v0, Lorg/haotian/palette/MotionEncoder;->vertices:Ljava/nio/FloatBuffer;

    invoke-virtual {v2, v15}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v2, v0, Lorg/haotian/palette/MotionEncoder;->uv:Ljava/nio/FloatBuffer;

    invoke-virtual {v2, v15}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    iget v2, v0, Lorg/haotian/palette/MotionEncoder;->position:I

    invoke-static {v2}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    iget v2, v0, Lorg/haotian/palette/MotionEncoder;->coordinate:I

    invoke-static {v2}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    iget v2, v0, Lorg/haotian/palette/MotionEncoder;->position:I

    iget-object v3, v0, Lorg/haotian/palette/MotionEncoder;->vertices:Ljava/nio/FloatBuffer;

    const/16 v27, 0x2

    const/16 v28, 0x1406

    const/16 v29, 0x0

    const/16 v30, 0x0

    move/from16 v26, v2

    move-object/from16 v31, v3

    invoke-static/range {v26 .. v31}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    iget v2, v0, Lorg/haotian/palette/MotionEncoder;->coordinate:I

    iget-object v3, v0, Lorg/haotian/palette/MotionEncoder;->uv:Ljava/nio/FloatBuffer;

    const/16 v32, 0x2

    const/16 v33, 0x1406

    const/16 v34, 0x0

    const/16 v35, 0x0

    move/from16 v31, v2

    move-object/from16 v36, v3

    invoke-static/range {v31 .. v36}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    const/4 v2, 0x5

    const/4 v3, 0x4

    const/4 v15, 0x0

    invoke-static {v2, v15, v3}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 129
    iget-object v2, v0, Lorg/haotian/palette/MotionEncoder;->display:Landroid/opengl/EGLDisplay;

    iget-object v3, v0, Lorg/haotian/palette/MotionEncoder;->surface:Landroid/opengl/EGLSurface;

    mul-long v7, v24, p2

    invoke-static {v2, v3, v7, v8}, Landroid/opengl/EGLExt;->eglPresentationTimeANDROID(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;J)Z

    iget-object v2, v0, Lorg/haotian/palette/MotionEncoder;->display:Landroid/opengl/EGLDisplay;

    iget-object v0, v0, Lorg/haotian/palette/MotionEncoder;->surface:Landroid/opengl/EGLSurface;

    invoke-static {v2, v0}, Landroid/opengl/EGL14;->eglSwapBuffers(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v0, :cond_e

    .line 130
    :try_start_3
    invoke-static {v13, v5, v6, v10}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    if-eqz v1, :cond_d

    invoke-static {v11, v12}, Landroid/opengl/GLES30;->glDeleteSync(J)V

    .line 131
    :cond_d
    monitor-exit v9
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    return-void

    .line 129
    :cond_e
    :try_start_4
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v17

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Landroid/opengl/EGL14;->eglGetError()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 122
    :cond_f
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Encoder EGL bind"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :catchall_0
    move-exception v0

    goto :goto_3

    :catchall_1
    move-exception v0

    move-object v5, v14

    move-object v6, v15

    .line 130
    :goto_3
    :try_start_5
    invoke-static {v13, v5, v6, v10}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    cmp-long v1, v11, v21

    if-eqz v1, :cond_10

    invoke-static {v11, v12}, Landroid/opengl/GLES30;->glDeleteSync(J)V

    :cond_10
    throw v0

    :catchall_2
    move-exception v0

    .line 131
    monitor-exit v9
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    throw v0

    :cond_11
    :goto_4
    return-void

    .line 106
    :cond_12
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Codec failed"

    iget-object v0, v0, Lorg/haotian/palette/MotionEncoder;->failure:Ljava/lang/Throwable;

    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    nop

    :array_0
    .array-data 4
        0x3024
        0x8
        0x3023
        0x8
        0x3022
        0x8
        0x3021
        0x8
        0x3040
        0x40
        0x3142
        0x1
        0x3038
    .end array-data
.end method

.method synthetic lambda$capture$0$org-haotian-palette-MotionEncoder()V
    .registers 2

    .line 0
    const/4 v0, 0x0

    .line 60
    invoke-direct {p0, v0}, Lorg/haotian/palette/MotionEncoder;->complete(Z)V

    return-void
.end method

.method synthetic lambda$capture$1$org-haotian-palette-MotionEncoder(Lorg/haotian/palette/MotionPhoto$Job;)V
    .registers 2

    .line 60
    invoke-direct {p0, p1}, Lorg/haotian/palette/MotionEncoder;->expire(Lorg/haotian/palette/MotionPhoto$Job;)V

    return-void
.end method

.method synthetic lambda$close$0$org-haotian-palette-MotionEncoder()V
    .registers 5

    .line 0
    const/4 v0, 0x1

    .line 154
    invoke-direct {p0, v0}, Lorg/haotian/palette/MotionEncoder;->complete(Z)V

    iget-object v0, p0, Lorg/haotian/palette/MotionEncoder;->glLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-direct {p0}, Lorg/haotian/palette/MotionEncoder;->releaseGl()V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 155
    iget-object v0, p0, Lorg/haotian/palette/MotionEncoder;->codec:Landroid/media/MediaCodec;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    :try_start_1
    invoke-virtual {v0}, Landroid/media/MediaCodec;->stop()V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :try_start_2
    iget-object v0, p0, Lorg/haotian/palette/MotionEncoder;->codec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->release()V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    iput-object v1, p0, Lorg/haotian/palette/MotionEncoder;->codec:Landroid/media/MediaCodec;

    :cond_0
    iget-object v0, p0, Lorg/haotian/palette/MotionEncoder;->input:Landroid/view/Surface;

    iput-object v1, p0, Lorg/haotian/palette/MotionEncoder;->input:Landroid/view/Surface;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    :cond_1
    iget-object v1, p0, Lorg/haotian/palette/MotionEncoder;->framesLock:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    iget-object v0, p0, Lorg/haotian/palette/MotionEncoder;->frames:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    iget-object v0, p0, Lorg/haotian/palette/MotionEncoder;->sound:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lorg/haotian/palette/MotionEncoder;->bufferedBytes:J

    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    iget-object p0, p0, Lorg/haotian/palette/MotionEncoder;->thread:Landroid/os/HandlerThread;

    invoke-virtual {p0}, Landroid/os/HandlerThread;->quitSafely()Z

    return-void

    :catchall_0
    move-exception p0

    :try_start_4
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p0

    :catchall_1
    move-exception p0

    .line 154
    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw p0
.end method

.method synthetic lambda$complete$0$org-haotian-palette-MotionEncoder(Lorg/haotian/palette/MotionPhoto$Job;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/media/MediaFormat;Landroid/media/MediaFormat;)V
    .registers 6

    .line 66
    invoke-direct/range {p0 .. p5}, Lorg/haotian/palette/MotionEncoder;->mux(Lorg/haotian/palette/MotionPhoto$Job;Ljava/util/List;Ljava/util/List;Landroid/media/MediaFormat;Landroid/media/MediaFormat;)V

    return-void
.end method

.method matches(II)Z
    .registers 4

    .line 55
    iget v0, p0, Lorg/haotian/palette/MotionEncoder;->sourceWidth:I

    if-ne p1, v0, :cond_1

    iget p1, p0, Lorg/haotian/palette/MotionEncoder;->sourceHeight:I

    if-ne p2, p1, :cond_1

    iget p1, p0, Lorg/haotian/palette/MotionEncoder;->style:I

    invoke-static {}, Lorg/haotian/palette/MotionLook;->style()I

    move-result p2

    if-ne p1, p2, :cond_1

    iget-object p1, p0, Lorg/haotian/palette/MotionEncoder;->paletteKey:Ljava/lang/String;

    invoke-static {}, Lorg/haotian/palette/PaletteEngine;->values()Lorg/haotian/palette/PaletteValues;

    move-result-object p2

    invoke-virtual {p2}, Lorg/haotian/palette/PaletteValues;->pipeline()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-boolean p1, p0, Lorg/haotian/palette/MotionEncoder;->audioPermission:Z

    if-nez p1, :cond_0

    iget-object p0, p0, Lorg/haotian/palette/MotionEncoder;->app:Landroid/content/Context;

    const-string p1, "android.permission.RECORD_AUDIO"

    invoke-virtual {p0, p1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method ready()Z
    .registers 3

    .line 56
    iget-object v0, p0, Lorg/haotian/palette/MotionEncoder;->framesLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Lorg/haotian/palette/MotionEncoder;->closed:Z

    if-nez v1, :cond_0

    iget-object v1, p0, Lorg/haotian/palette/MotionEncoder;->failure:Ljava/lang/Throwable;

    if-nez v1, :cond_0

    iget-object v1, p0, Lorg/haotian/palette/MotionEncoder;->format:Landroid/media/MediaFormat;

    if-eqz v1, :cond_0

    iget-object p0, p0, Lorg/haotian/palette/MotionEncoder;->frames:Ljava/util/ArrayDeque;

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->size()I

    move-result p0

    const/4 v1, 0x3

    if-lt p0, v1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
