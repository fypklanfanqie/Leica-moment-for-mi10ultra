.class public final Lcom/codex/leicaapp/LeicaQuality;
.super Ljava/lang/Object;
.source "LeicaQuality.java"


# static fields
.field private static final loaded:Z


# direct methods
.method static constructor <clinit>()V
    .registers 3

    nop

    :try_start_0
    const-string v0, "leicaquality"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "LeicaQuality"

    const-string v2, "Keep source style: library unavailable"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    :goto_0
    sput-boolean v0, Lcom/codex/leicaapp/LeicaQuality;->loaded:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Landroid/graphics/Bitmap;[BZLandroid/content/Context;)V
    .registers 13

    if-nez p2, :cond_6

    sget-boolean p2, Lcom/codex/leicaapp/LeicaQuality;->loaded:Z

    if-eqz p2, :cond_6

    if-eqz p3, :cond_6

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p2

    if-nez p2, :cond_6

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isMutable()Z

    move-result p2

    if-eqz p2, :cond_6

    if-nez p1, :cond_0

    goto/16 :goto_3

    :cond_0
    nop

    const/4 p2, 0x0

    :try_start_0
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v1, v0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getColorSpace()Landroid/graphics/ColorSpace;

    move-result-object v1

    iput-object v1, v0, Landroid/graphics/BitmapFactory$Options;->inPreferredColorSpace:Landroid/graphics/ColorSpace;

    array-length v1, p1

    const/4 v2, 0x0

    invoke-static {p1, v2, v1, v0}, Lorg/haotian/palette/QualitySource;->decode([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p2

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    if-ne v0, v1, :cond_2

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-ne v0, v1, :cond_2

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getColorSpace()Landroid/graphics/ColorSpace;

    move-result-object v0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getColorSpace()Landroid/graphics/ColorSpace;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/ColorSpace;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    new-instance v0, Landroid/media/ExifInterface;

    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v0, v1}, Landroid/media/ExifInterface;-><init>(Ljava/io/InputStream;)V

    const-string p1, "Orientation"

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/media/ExifInterface;->getAttributeInt(Ljava/lang/String;I)I

    move-result v5

    invoke-virtual {p3}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    iget-object v6, p1, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    new-instance v7, Ljava/io/File;

    invoke-virtual {p3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    const-string v0, "leica-v4"

    invoke-direct {v7, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p3}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v8

    move-object v3, p2

    move-object v4, p0

    invoke-static/range {v3 .. v8}, Lcom/codex/leicaapp/LeicaQuality;->applyPerson(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;ILjava/lang/String;Ljava/io/File;Ljava/io/File;)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p2, :cond_4

    goto :goto_1

    :cond_2
    :goto_0
    if-eqz p2, :cond_3

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    :cond_3
    return-void

    :catchall_0
    move-exception p0

    goto :goto_2

    :catch_0
    move-exception p0

    :try_start_1
    const-string p1, "LeicaQuality"

    const-string p3, "Keep source style: person correction unavailable"

    invoke-static {p1, p3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p2, :cond_4

    :goto_1
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    :cond_4
    return-void

    :goto_2
    if-eqz p2, :cond_5

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    :cond_5
    throw p0

    :cond_6
    :goto_3
    return-void
.end method

.method static applyPerson(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;ILjava/lang/String;Ljava/io/File;Ljava/io/File;)Z
    .registers 7

    invoke-static/range {p0 .. p5}, Lorg/haotian/leicaport/PhotoControls;->personPreferred(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;ILjava/lang/String;Ljava/io/File;Ljava/io/File;)Z

    move-result v0

    return v0
.end method

.method private static applyPersonNative(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;ILjava/lang/String;Ljava/io/File;Ljava/io/File;)Z
    .registers 27
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p3

    move-object/from16 v1, p5

    const-string v2, "leica-person-"

    const/4 v3, 0x1

    if-nez p2, :cond_0

    move v9, v3

    goto :goto_0

    :cond_0
    move/from16 v9, p2

    :goto_0
    sget-boolean v4, Lcom/codex/leicaapp/LeicaQuality;->loaded:Z

    const/4 v5, 0x0

    if-eqz v4, :cond_1f

    if-lt v9, v3, :cond_1f

    const/16 v4, 0x8

    if-le v9, v4, :cond_1

    goto/16 :goto_a

    :cond_1
    move-object/from16 v4, p0

    invoke-static {v4, v9}, Lcom/codex/leicaapp/LeicaQuality;->upright(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v18

    nop

    :try_start_0
    invoke-virtual/range {v18 .. v18}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-virtual/range {v18 .. v18}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    mul-int v15, v7, v8

    new-array v14, v15, [I

    const/4 v12, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object/from16 v10, v18

    move-object v11, v14

    move v13, v7

    move-object/from16 v19, v14

    move/from16 v14, v16

    move v6, v15

    move/from16 v15, v17

    move/from16 v16, v7

    move/from16 v17, v8

    invoke-virtual/range {v10 .. v17}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    mul-int/lit8 v15, v6, 0x3

    new-array v10, v15, [B

    move v11, v5

    :goto_1
    if-ge v11, v6, :cond_2

    mul-int/lit8 v12, v11, 0x3

    aget v13, v19, v11

    shr-int/lit8 v14, v13, 0x10

    int-to-byte v14, v14

    aput-byte v14, v10, v12

    add-int/lit8 v14, v12, 0x1

    shr-int/lit8 v15, v13, 0x8

    int-to-byte v15, v15

    aput-byte v15, v10, v14

    add-int/lit8 v12, v12, 0x2

    int-to-byte v13, v13

    aput-byte v13, v10, v12

    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    :cond_2
    const-string v11, ".rgb"

    invoke-static {v2, v11, v1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    :try_start_1
    const-string v12, ".mask"

    invoke-static {v2, v12, v1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    :try_start_2
    const-string v13, ".log"

    invoke-static {v2, v13, v1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    invoke-virtual {v11}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    new-array v13, v5, [Ljava/nio/file/OpenOption;

    invoke-static {v2, v10, v13}, Ljava/nio/file/Files;->write(Ljava/nio/file/Path;[B[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;

    new-instance v2, Ljava/lang/ProcessBuilder;

    const/4 v10, 0x7

    new-array v10, v10, [Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, "/libperson_runner.so"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    aput-object v13, v10, v5

    aput-object v0, v10, v3

    invoke-virtual/range {p4 .. p4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x2

    aput-object v13, v10, v14

    invoke-virtual {v11}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x3

    aput-object v13, v10, v14

    invoke-virtual {v12}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x4

    aput-object v13, v10, v14

    invoke-static {v7}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x5

    aput-object v13, v10, v14

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x6

    aput-object v13, v10, v14

    invoke-direct {v2, v10}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/ProcessBuilder;->redirectOutput(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/Map;->clear()V

    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v10

    const-string v13, "LD_LIBRARY_PATH"

    invoke-interface {v10, v13, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    # Only the cas person-runner deadline changes; validation/cleanup stay intact.
    invoke-static {}, Lorg/haotian/leicaport/CasCompat;->isCas()Z

    move-result v13

    if-eqz v13, :cas_person_default_deadline

    const-wide/16 v13, 0x78

    goto :cas_person_deadline_ready

    :cas_person_default_deadline
    const-wide/16 v13, 0x8

    :cas_person_deadline_ready
    invoke-virtual {v2, v13, v14, v0}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    nop

    const-string v10, "LeicaQuality"

    if-eqz v0, :cond_12

    :try_start_5
    invoke-virtual {v2}, Ljava/lang/Process;->exitValue()I

    move-result v0

    if-nez v0, :cond_12

    invoke-virtual {v12}, Ljava/io/File;->length()J

    move-result-wide v13

    int-to-long v3, v6

    cmp-long v3, v13, v3

    if-eqz v3, :cond_3

    goto/16 :goto_6

    :cond_3
    invoke-virtual {v12}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v3

    invoke-static {v3}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v3

    array-length v4, v3

    new-array v6, v4, [B

    move v4, v5

    move v13, v4

    :goto_2
    if-ge v4, v8, :cond_8

    move v14, v5

    :goto_3
    if-ge v14, v7, :cond_7

    nop

    add-int/lit8 v15, v4, -0x2

    invoke-static {v5, v15}, Ljava/lang/Math;->max(II)I

    move-result v15

    const/16 v20, 0xff

    :goto_4
    add-int/lit8 v0, v8, -0x1

    add-int/lit8 v5, v4, 0x2

    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-gt v15, v0, :cond_5

    add-int/lit8 v0, v14, -0x2

    const/4 v5, 0x0

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    move/from16 v5, v20

    :goto_5
    move/from16 v17, v9

    add-int/lit8 v9, v7, -0x1

    move/from16 v19, v8

    add-int/lit8 v8, v14, 0x2

    invoke-static {v9, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    if-gt v0, v8, :cond_4

    mul-int v8, v15, v7

    add-int/2addr v8, v0

    aget-byte v8, v3, v8

    const/16 v9, 0xff

    and-int/2addr v8, v9

    invoke-static {v5, v8}, Ljava/lang/Math;->min(II)I

    move-result v5

    add-int/lit8 v0, v0, 0x1

    move/from16 v9, v17

    move/from16 v8, v19

    goto :goto_5

    :cond_4
    const/16 v9, 0xff

    add-int/lit8 v15, v15, 0x1

    move/from16 v20, v5

    move/from16 v9, v17

    move/from16 v8, v19

    const/4 v5, 0x0

    goto :goto_4

    :cond_5
    move/from16 v19, v8

    move/from16 v17, v9

    const/16 v0, 0xcc

    move/from16 v5, v20

    if-le v5, v0, :cond_6

    mul-int v0, v4, v7

    add-int/2addr v0, v14

    int-to-byte v5, v5

    aput-byte v5, v6, v0

    add-int/lit8 v13, v13, 0x1

    :cond_6
    add-int/lit8 v14, v14, 0x1

    move/from16 v9, v17

    move/from16 v8, v19

    const/4 v5, 0x0

    goto :goto_3

    :cond_7
    move/from16 v19, v8

    move/from16 v17, v9

    add-int/lit8 v4, v4, 0x1

    const/4 v5, 0x0

    goto :goto_2

    :cond_8
    move/from16 v19, v8

    move/from16 v17, v9

    if-nez v13, :cond_d

    const-string v0, "person pixels=0; source M9 unchanged"

    invoke-static {v10, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-eqz v2, :cond_9

    invoke-virtual {v2}, Ljava/lang/Process;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {v2}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    :cond_9
    if-eqz v11, :cond_a

    invoke-virtual {v11}, Ljava/io/File;->delete()Z

    :cond_a
    if-eqz v12, :cond_b

    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    :cond_b
    if-eqz v1, :cond_c

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_c
    invoke-virtual/range {v18 .. v18}, Landroid/graphics/Bitmap;->recycle()V

    const/4 v0, 0x1

    return v0

    :cond_d
    move-object/from16 v4, p0

    move-object/from16 v5, p1

    move/from16 v8, v19

    move/from16 v9, v17

    :try_start_6
    invoke-static/range {v4 .. v9}, Lcom/codex/leicaapp/LeicaQuality;->finish(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;[BIII)Z

    move-result v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "person pixels="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    array-length v3, v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " masked correction="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v10, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    nop

    if-eqz v2, :cond_e

    invoke-virtual {v2}, Ljava/lang/Process;->isAlive()Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-virtual {v2}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    :cond_e
    if-eqz v11, :cond_f

    invoke-virtual {v11}, Ljava/io/File;->delete()Z

    :cond_f
    if-eqz v12, :cond_10

    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    :cond_10
    if-eqz v1, :cond_11

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_11
    invoke-virtual/range {v18 .. v18}, Landroid/graphics/Bitmap;->recycle()V

    return v0

    :cond_12
    :goto_6
    :try_start_7
    const-string v0, "Keep source style: person model failed or timed out"

    invoke-static {v10, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    if-eqz v2, :cond_13

    invoke-virtual {v2}, Ljava/lang/Process;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-virtual {v2}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    :cond_13
    if-eqz v11, :cond_14

    invoke-virtual {v11}, Ljava/io/File;->delete()Z

    :cond_14
    if-eqz v12, :cond_15

    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    :cond_15
    if-eqz v1, :cond_16

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_16
    invoke-virtual/range {v18 .. v18}, Landroid/graphics/Bitmap;->recycle()V

    const/4 v1, 0x0

    return v1

    :catchall_0
    move-exception v0

    move-object v6, v2

    goto :goto_9

    :catch_0
    move-exception v0

    :try_start_8
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    if-eqz v2, :cond_17

    invoke-virtual {v2}, Ljava/lang/Process;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-virtual {v2}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    :cond_17
    if-eqz v11, :cond_18

    invoke-virtual {v11}, Ljava/io/File;->delete()Z

    :cond_18
    if-eqz v12, :cond_19

    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    :cond_19
    if-eqz v1, :cond_1a

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_1a
    invoke-virtual/range {v18 .. v18}, Landroid/graphics/Bitmap;->recycle()V

    const/4 v1, 0x0

    return v1

    :catchall_1
    move-exception v0

    goto :goto_7

    :catchall_2
    move-exception v0

    const/4 v1, 0x0

    :goto_7
    const/4 v6, 0x0

    goto :goto_9

    :catchall_3
    move-exception v0

    const/4 v1, 0x0

    const/4 v6, 0x0

    goto :goto_8

    :catchall_4
    move-exception v0

    const/4 v1, 0x0

    const/4 v6, 0x0

    const/4 v11, 0x0

    :goto_8
    const/4 v12, 0x0

    :goto_9
    if-eqz v6, :cond_1b

    invoke-virtual {v6}, Ljava/lang/Process;->isAlive()Z

    move-result v2

    if-eqz v2, :cond_1b

    invoke-virtual {v6}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    :cond_1b
    if-eqz v11, :cond_1c

    invoke-virtual {v11}, Ljava/io/File;->delete()Z

    :cond_1c
    if-eqz v12, :cond_1d

    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    :cond_1d
    if-eqz v1, :cond_1e

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_1e
    invoke-virtual/range {v18 .. v18}, Landroid/graphics/Bitmap;->recycle()V

    throw v0

    :cond_1f
    :goto_a
    const/4 v1, 0x0

    return v1
.end method

.method static native finish(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;[BIII)Z
.end method

.method static upright(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    .registers 27

    move/from16 v0, p1

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    const/16 v3, 0x9

    new-array v4, v3, [F

    fill-array-data v4, :array_0

    new-array v5, v3, [F

    const/4 v6, 0x0

    const/high16 v7, -0x40800000    # -1.0f

    aput v7, v5, v6

    const/4 v12, 0x1

    const/4 v8, 0x0

    aput v8, v5, v12

    int-to-float v9, v1

    const/4 v13, 0x2

    aput v9, v5, v13

    const/4 v10, 0x3

    aput v8, v5, v10

    const/4 v11, 0x4

    const/high16 v14, 0x3f800000    # 1.0f

    aput v14, v5, v11

    const/4 v15, 0x5

    aput v8, v5, v15

    const/16 v16, 0x6

    aput v8, v5, v16

    const/16 v17, 0x7

    aput v8, v5, v17

    const/16 v18, 0x8

    aput v14, v5, v18

    new-array v14, v3, [F

    aput v7, v14, v6

    aput v8, v14, v12

    aput v9, v14, v13

    aput v8, v14, v10

    aput v7, v14, v11

    int-to-float v7, v2

    aput v7, v14, v15

    aput v8, v14, v16

    aput v8, v14, v17

    const/high16 v19, 0x3f800000    # 1.0f

    aput v19, v14, v18

    new-array v15, v3, [F

    aput v19, v15, v6

    aput v8, v15, v12

    aput v8, v15, v13

    aput v8, v15, v10

    const/high16 v20, -0x40800000    # -1.0f

    aput v20, v15, v11

    const/16 v21, 0x5

    aput v7, v15, v21

    aput v8, v15, v16

    aput v8, v15, v17

    aput v19, v15, v18

    new-array v11, v3, [F

    fill-array-data v11, :array_1

    new-array v10, v3, [F

    aput v8, v10, v6

    aput v20, v10, v12

    aput v7, v10, v13

    const/16 v23, 0x3

    aput v19, v10, v23

    const/16 v22, 0x4

    aput v8, v10, v22

    const/16 v21, 0x5

    aput v8, v10, v21

    aput v8, v10, v16

    aput v8, v10, v17

    aput v19, v10, v18

    new-array v13, v3, [F

    aput v8, v13, v6

    aput v20, v13, v12

    const/16 v24, 0x2

    aput v7, v13, v24

    aput v20, v13, v23

    aput v8, v13, v22

    aput v9, v13, v21

    aput v8, v13, v16

    aput v8, v13, v17

    aput v19, v13, v18

    new-array v3, v3, [F

    aput v8, v3, v6

    aput v19, v3, v12

    aput v8, v3, v24

    aput v20, v3, v23

    aput v8, v3, v22

    aput v9, v3, v21

    aput v8, v3, v16

    aput v8, v3, v17

    aput v19, v3, v18

    move-object v6, v14

    move-object v7, v15

    move-object v8, v11

    move-object v9, v10

    move-object v10, v13

    move-object v11, v3

    filled-new-array/range {v4 .. v11}, [[F

    move-result-object v3

    const/4 v4, 0x5

    if-lt v0, v4, :cond_0

    move v5, v2

    goto :goto_0

    :cond_0
    move v5, v1

    :goto_0
    if-lt v0, v4, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-static {v5, v1}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    const/high16 v4, 0x44400000    # 768.0f

    div-float/2addr v4, v2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    int-to-float v4, v5

    mul-float v5, v4, v2

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v12, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-float v1, v1

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v12, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v2, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v6

    new-instance v7, Landroid/graphics/Matrix;

    invoke-direct {v7}, Landroid/graphics/Matrix;-><init>()V

    sub-int/2addr v0, v12

    aget-object v0, v3, v0

    invoke-virtual {v7, v0}, Landroid/graphics/Matrix;->setValues([F)V

    int-to-float v0, v5

    div-float/2addr v0, v4

    int-to-float v2, v2

    div-float/2addr v2, v1

    invoke-virtual {v7, v0, v2}, Landroid/graphics/Matrix;->postScale(FF)Z

    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, v6}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    move-object/from16 v2, p0

    invoke-virtual {v0, v2, v7, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    return-object v6

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method
