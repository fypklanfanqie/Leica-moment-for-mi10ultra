.class public Lorg/haotian/palette/MadridPipeline;
.super Ljava/lang/Object;
.source "MadridPipeline.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/haotian/palette/MadridPipeline$State;
    }
.end annotation


# static fields
.field private static chain:Ljava/lang/reflect/Method;

.field private static copyExif:Ljava/lang/reflect/Method;

.field private static final local:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Lorg/haotian/palette/MadridPipeline$State;",
            ">;"
        }
    .end annotation
.end field

.field private static processor:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static useM10R:Ljava/lang/reflect/Field;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 5
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lorg/haotian/palette/MadridPipeline;->local:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static compress(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    .registers 7

    .line 31
    sget-object v0, Lorg/haotian/palette/MadridPipeline;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/haotian/palette/MadridPipeline$State;

    if-eqz v0, :cond_0

    iget-boolean v1, v0, Lorg/haotian/palette/MadridPipeline$State;->enabled:Z

    if-eqz v1, :cond_0

    new-instance v1, Ljava/io/File;

    const-string v2, "/storage/emulated/0/Android/data/com.starry.leica/files/off_shader.flag"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    const v1, 0x3e99999a    # 0.3f

    .line 32
    invoke-static {p0, v1}, Lorg/haotian/palette/FastMadrid;->apply(Landroid/graphics/Bitmap;F)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p2, 0x1

    iput-boolean p2, v0, Lorg/haotian/palette/MadridPipeline$State;->shaded:Z

    const/16 p2, 0x60

    .line 34
    :cond_0
    # Apply the CAS JPEG policy after FastMadrid's quality override.
    invoke-static {}, Lorg/haotian/leicaport/CasCompat;->isCas()Z

    move-result v1

    if-eqz v1, :cas_final_quality_ready

    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    if-ne p1, v1, :cas_final_quality_ready

    const/16 p2, 0x64

    :cas_final_quality_ready
    invoke-virtual {p0, p1, p2, p3}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result p0

    return p0
.end method

.method public static decode([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    .registers 7

    .line 23
    sget-object v0, Lorg/haotian/palette/MadridPipeline;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/haotian/palette/MadridPipeline$State;

    if-eqz v0, :cond_3

    iget-object v1, v0, Lorg/haotian/palette/MadridPipeline$State;->intermediate:Landroid/graphics/Bitmap;

    if-nez v1, :cond_0

    goto :goto_2

    .line 24
    :cond_0
    iget-object p0, v0, Lorg/haotian/palette/MadridPipeline$State;->intermediate:Landroid/graphics/Bitmap;

    const/4 p1, 0x0

    iput-object p1, v0, Lorg/haotian/palette/MadridPipeline$State;->intermediate:Landroid/graphics/Bitmap;

    .line 25
    iget-object p2, p3, Landroid/graphics/BitmapFactory$Options;->inPreferredColorSpace:Landroid/graphics/ColorSpace;

    if-eqz p2, :cond_1

    iget-object p2, p3, Landroid/graphics/BitmapFactory$Options;->inPreferredColorSpace:Landroid/graphics/ColorSpace;

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getColorSpace()Landroid/graphics/ColorSpace;

    move-result-object p2

    .line 26
    :goto_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getColorSpace()Landroid/graphics/ColorSpace;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/graphics/ColorSpace;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    return-object p0

    .line 27
    :cond_2
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v2, 0x0

    invoke-static {p3, v0, v1, v2, p2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;ZLandroid/graphics/ColorSpace;)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 28
    :try_start_0
    invoke-static {p0, p2}, Lorg/haotian/palette/FastMadrid;->convert(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    new-instance p3, Landroid/graphics/Canvas;

    invoke-direct {p3, p2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v0, 0x0

    invoke-virtual {p3, p0, v0, v0, p1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :goto_1
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    return-object p2

    .line 23
    :cond_3
    :goto_2
    invoke-static {p0, p1, p2, p3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static finished()Z
    .registers 1

    .line 36
    sget-object v0, Lorg/haotian/palette/MadridPipeline;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/haotian/palette/MadridPipeline$State;

    if-eqz v0, :cond_0

    iget-boolean v0, v0, Lorg/haotian/palette/MadridPipeline$State;->shaded:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private static declared-synchronized init()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Lorg/haotian/palette/MadridPipeline;

    monitor-enter v0

    .line 7
    :try_start_0
    sget-object v1, Lorg/haotian/palette/MadridPipeline;->processor:Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    :try_start_1
    const-string v1, "com.codex.leicaapp.LegendaryPostProcessor"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "processLegendaryChained"

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, [B

    const/4 v6, 0x0

    aput-object v5, v4, v6

    const-class v5, Ljava/lang/Object;

    const/4 v7, 0x1

    aput-object v5, v4, v7

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Lorg/haotian/palette/MadridPipeline;->chain:Ljava/lang/reflect/Method;

    invoke-virtual {v2, v7}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    const-string v2, "useM10R"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Lorg/haotian/palette/MadridPipeline;->useM10R:Ljava/lang/reflect/Field;

    invoke-virtual {v2, v7}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const-string v2, "com.codex.leicaapp.MadridLegendary"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v4, "copyExif"

    new-array v3, v3, [Ljava/lang/Class;

    const-class v5, [B

    aput-object v5, v3, v6

    const-class v5, [B

    aput-object v5, v3, v7

    invoke-virtual {v2, v4, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Lorg/haotian/palette/MadridPipeline;->copyExif:Ljava/lang/reflect/Method;

    invoke-virtual {v2, v7}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    sput-object v1, Lorg/haotian/palette/MadridPipeline;->processor:Ljava/lang/Class;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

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

.method public static intermediate(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    .registers 6

    .line 14
    sget-object v0, Lorg/haotian/palette/MadridPipeline;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/haotian/palette/MadridPipeline$State;

    if-eqz v0, :cond_1

    iget-boolean v1, v0, Lorg/haotian/palette/MadridPipeline$State;->enabled:Z

    if-nez v1, :cond_0

    goto :goto_0

    .line 15
    :cond_0
    iput-object p0, v0, Lorg/haotian/palette/MadridPipeline$State;->intermediate:Landroid/graphics/Bitmap;

    const/4 p0, 0x1

    return p0

    .line 14
    :cond_1
    :goto_0
    # Preserve the in-memory fast path; only change actual JPEG encoding.
    invoke-static {}, Lorg/haotian/leicaport/CasCompat;->isCas()Z

    move-result v1

    if-eqz v1, :cas_intermediate_quality_ready

    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    if-ne p1, v1, :cas_intermediate_quality_ready

    const/16 p2, 0x64

    :cas_intermediate_quality_ready
    invoke-virtual {p0, p1, p2, p3}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result p0

    return p0
.end method

.method public static intermediateBytes([B[B)[B
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 18
    sget-object v0, Lorg/haotian/palette/MadridPipeline;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/haotian/palette/MadridPipeline$State;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lorg/haotian/palette/MadridPipeline$State;->intermediate:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    return-object p0

    .line 19
    :cond_0
    invoke-static {}, Lorg/haotian/palette/MadridPipeline;->init()V

    sget-object v0, Lorg/haotian/palette/MadridPipeline;->copyExif:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method public static process([BLjava/lang/Object;)[B
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 9
    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->getThreadPriority(I)I

    move-result v0

    const/4 v1, -0x4

    :try_start_0
    invoke-static {v1}, Landroid/os/Process;->setThreadPriority(I)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 10
    :catch_0
    :try_start_1
    invoke-static {}, Lorg/haotian/palette/FastPath;->ensure()V

    invoke-static {}, Lorg/haotian/palette/MadridPipeline;->init()V

    new-instance v1, Lorg/haotian/palette/MadridPipeline$State;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lorg/haotian/palette/MadridPipeline$State;-><init>(Lorg/haotian/palette/MadridPipeline$1;)V

    sget-object v3, Lorg/haotian/palette/MadridPipeline;->useM10R:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v3

    iput-boolean v3, v1, Lorg/haotian/palette/MadridPipeline$State;->enabled:Z

    sget-object v3, Lorg/haotian/palette/MadridPipeline;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v3, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 11
    :try_start_2
    sget-object v4, Lorg/haotian/palette/MadridPipeline;->chain:Ljava/lang/reflect/Method;

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v4, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    iget-object p1, v1, Lorg/haotian/palette/MadridPipeline$State;->intermediate:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_0

    iget-object p1, v1, Lorg/haotian/palette/MadridPipeline$State;->intermediate:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, v1, Lorg/haotian/palette/MadridPipeline$State;->intermediate:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_0
    invoke-virtual {v3}, Ljava/lang/ThreadLocal;->remove()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V
    :try_end_4
    .catch Ljava/lang/SecurityException; {:try_start_4 .. :try_end_4} :catch_1

    :catch_1
    return-object p0

    :catchall_0
    move-exception p0

    :try_start_5
    iget-object p1, v1, Lorg/haotian/palette/MadridPipeline$State;->intermediate:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_1

    iget-object p1, v1, Lorg/haotian/palette/MadridPipeline$State;->intermediate:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, v1, Lorg/haotian/palette/MadridPipeline$State;->intermediate:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_1
    sget-object p1, Lorg/haotian/palette/MadridPipeline;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {p1}, Ljava/lang/ThreadLocal;->remove()V

    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception p0

    :try_start_6
    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V
    :try_end_6
    .catch Ljava/lang/SecurityException; {:try_start_6 .. :try_end_6} :catch_2

    :catch_2
    throw p0
.end method

.method public static recycle(Landroid/graphics/Bitmap;)V
    .registers 2

    .line 21
    sget-object v0, Lorg/haotian/palette/MadridPipeline;->local:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/haotian/palette/MadridPipeline$State;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lorg/haotian/palette/MadridPipeline$State;->intermediate:Landroid/graphics/Bitmap;

    if-eq v0, p0, :cond_0

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    :goto_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    return-void
.end method
