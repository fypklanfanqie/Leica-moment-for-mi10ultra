.class public final Lorg/haotian/leicaport/cpu/OrtModelAssets;
.super Ljava/lang/Object;
.source "OrtModelAssets.java"


# static fields
.field private static final ASSET_PREFIX:Ljava/lang/String; = "ort_m9/"

.field private static final MIN_FREE_BYTES:J = 0x7800000L

.field public static final MODEL_COLORFIX:Ljava/lang/String; = "colorfix_544x544.onnx"

.field public static final MODEL_HIGH:Ljava/lang/String; = "styletrans_high_864x1120.onnx"

.field public static final MODEL_LOW:Ljava/lang/String; = "styletrans_low_864x1120.onnx"

.field public static final MODEL_SEG:Ljava/lang/String; = "selfie_seg.onnx"

.field private static final NAMES:[Ljava/lang/String;

.field private static final READY_SENTINEL:Ljava/lang/String; = "ORT_M9_ASSETS_V2"

.field private static final SHA256S:[Ljava/lang/String;

.field private static final SIZES:[J

.field private static final TAG:Ljava/lang/String; = "OrtModelAssets"

.field private static volatile sVerified:Z


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 30
    const-string v0, "colorfix_544x544.onnx"

    const-string v1, "selfie_seg.onnx"

    const-string v2, "styletrans_low_864x1120.onnx"

    const-string v3, "styletrans_high_864x1120.onnx"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/haotian/leicaport/cpu/OrtModelAssets;->NAMES:[Ljava/lang/String;

    .line 36
    const/4 v0, 0x4

    new-array v0, v0, [J

    fill-array-data v0, :array_0

    sput-object v0, Lorg/haotian/leicaport/cpu/OrtModelAssets;->SIZES:[J

    .line 42
    const-string v0, "fd748c5f49fbe67429cf68e654dec2e9ad93a0f11406b73c3e62e4ac572ca6b3"

    const-string v1, "3b2a53a26b6e7c00b5e2415443e45dfa8c66c62bd496f7f2ee7dcf9ce47dea4f"

    const-string v2, "5331a5e8954e31c57f46a39439357af69ae0f4426f94ffab95c663881735d9b4"

    const-string v3, "160090cf797eb4aa76744be3f7383fbb6f42ae1e05d155b3b209ac2714dfb261"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/haotian/leicaport/cpu/OrtModelAssets;->SHA256S:[Ljava/lang/String;

    .line 49
    const/4 v0, 0x0

    sput-boolean v0, Lorg/haotian/leicaport/cpu/OrtModelAssets;->sVerified:Z

    return-void

    :array_0
    .array-data 8
        0xf0129a
        0xf0129a
        0x1da6b05
        0x3d4d9
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    return-void
.end method

.method private static closeIn(Ljava/io/InputStream;)V
    .registers 1

    .line 222
    if-eqz p0, :cond_0

    .line 224
    :try_start_0
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 226
    goto :goto_0

    .line 225
    :catchall_0
    move-exception p0

    .line 228
    :cond_0
    :goto_0
    return-void
.end method

.method private static closeOut(Ljava/io/FileOutputStream;)V
    .registers 1

    .line 231
    if-eqz p0, :cond_0

    .line 233
    :try_start_0
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 235
    goto :goto_0

    .line 234
    :catchall_0
    move-exception p0

    .line 237
    :cond_0
    :goto_0
    return-void
.end method

.method private static copyAndHash(Ljava/io/InputStream;Ljava/io/FileOutputStream;Ljava/security/MessageDigest;)J
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 163
    const/high16 v0, 0x10000

    new-array v0, v0, [B

    .line 164
    const-wide/16 v1, 0x0

    .line 166
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v3

    .line 167
    if-gtz v3, :cond_0

    .line 168
    nop

    .line 174
    return-wide v1

    .line 170
    :cond_0
    const/4 v4, 0x0

    invoke-virtual {p1, v0, v4, v3}, Ljava/io/FileOutputStream;->write([BII)V

    .line 171
    invoke-virtual {p2, v0, v4, v3}, Ljava/security/MessageDigest;->update([BII)V

    .line 172
    int-to-long v3, v3

    add-long/2addr v1, v3

    .line 173
    goto :goto_0
.end method

.method public static ensureReady(Landroid/content/Context;)Z
    .registers 4

    .line 63
    if-nez p0, :cond_0

    .line 64
    const/4 p0, 0x0

    return p0

    .line 66
    :cond_0
    sget-boolean v0, Lorg/haotian/leicaport/cpu/OrtModelAssets;->sVerified:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-static {p0}, Lorg/haotian/leicaport/cpu/OrtModelAssets;->quickCheck(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 67
    return v1

    .line 69
    :cond_1
    const-class v0, Lorg/haotian/leicaport/cpu/OrtModelAssets;

    monitor-enter v0

    .line 70
    :try_start_0
    invoke-static {p0}, Lorg/haotian/leicaport/cpu/OrtModelAssets;->quickCheck(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 71
    sput-boolean v1, Lorg/haotian/leicaport/cpu/OrtModelAssets;->sVerified:Z

    .line 72
    monitor-exit v0

    return v1

    .line 74
    :cond_2
    invoke-static {p0}, Lorg/haotian/leicaport/cpu/OrtModelAssets;->extractAll(Landroid/content/Context;)Z

    move-result p0

    .line 75
    if-eqz p0, :cond_3

    .line 76
    sput-boolean v1, Lorg/haotian/leicaport/cpu/OrtModelAssets;->sVerified:Z

    .line 78
    :cond_3
    monitor-exit v0

    return p0

    .line 79
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static extractAll(Landroid/content/Context;)Z
    .registers 11

    .line 98
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    .line 99
    invoke-static {v0}, Lorg/haotian/leicaport/cpu/OrtModelAssets;->hasEnoughSpace(Ljava/io/File;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 100
    const-string p0, "OrtModelAssets"

    const-string v0, "ORT_ASSET_NO_SPACE need>=120MB"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    return v2

    .line 103
    :cond_0
    new-instance v1, Ljava/io/File;

    const-string v3, "ort_m9"

    invoke-direct {v1, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 104
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    .line 105
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 107
    :cond_1
    new-instance v0, Ljava/io/File;

    const-string v3, ".ready"

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 108
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 109
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 111
    :cond_2
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    .line 112
    move v9, v2

    :goto_0
    sget-object v3, Lorg/haotian/leicaport/cpu/OrtModelAssets;->NAMES:[Ljava/lang/String;

    array-length v4, v3

    if-ge v9, v4, :cond_4

    .line 113
    aget-object v5, v3, v9

    sget-object v3, Lorg/haotian/leicaport/cpu/OrtModelAssets;->SIZES:[J

    aget-wide v6, v3, v9

    sget-object v3, Lorg/haotian/leicaport/cpu/OrtModelAssets;->SHA256S:[Ljava/lang/String;

    aget-object v8, v3, v9

    move-object v3, p0

    move-object v4, v1

    invoke-static/range {v3 .. v8}, Lorg/haotian/leicaport/cpu/OrtModelAssets;->extractOne(Landroid/content/res/AssetManager;Ljava/io/File;Ljava/lang/String;JLjava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 114
    return v2

    .line 112
    :cond_3
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 117
    :cond_4
    invoke-static {v0}, Lorg/haotian/leicaport/cpu/OrtModelAssets;->writeSentinel(Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method private static extractOne(Landroid/content/res/AssetManager;Ljava/io/File;Ljava/lang/String;JLjava/lang/String;)Z
    .registers 18

    .line 130
    move-object v0, p1

    move-object v9, p2

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 131
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    cmp-long v1, v3, p3

    if-nez v1, :cond_0

    .line 132
    const/4 v0, 0x1

    return v0

    .line 134
    :cond_0
    new-instance v10, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ".tmp"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v10, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 135
    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 136
    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    .line 138
    :cond_1
    nop

    .line 139
    nop

    .line 141
    const/4 v11, 0x0

    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ort_m9/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v1, p0

    invoke-virtual {p0, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 142
    :try_start_1
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v10}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 143
    :try_start_2
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 144
    invoke-static {v1, v3, v0}, Lorg/haotian/leicaport/cpu/OrtModelAssets;->copyAndHash(Ljava/io/InputStream;Ljava/io/FileOutputStream;Ljava/security/MessageDigest;)J

    move-result-wide v4

    .line 145
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->flush()V

    .line 146
    invoke-static {v3}, Lorg/haotian/leicaport/cpu/OrtModelAssets;->closeOut(Ljava/io/FileOutputStream;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 147
    nop

    .line 148
    :try_start_3
    invoke-static {v1}, Lorg/haotian/leicaport/cpu/OrtModelAssets;->closeIn(Ljava/io/InputStream;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 149
    nop

    .line 151
    :try_start_4
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    invoke-static {v0}, Lorg/haotian/leicaport/cpu/OrtModelAssets;->toHex([B)Ljava/lang/String;

    move-result-object v7

    move-object v0, p2

    move-object v1, v10

    move-wide v3, v4

    move-wide v5, p3

    move-object/from16 v8, p5

    invoke-static/range {v0 .. v8}, Lorg/haotian/leicaport/cpu/OrtModelAssets;->finalizeExtracted(Ljava/lang/String;Ljava/io/File;Ljava/io/File;JJLjava/lang/String;Ljava/lang/String;)Z

    move-result v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 157
    invoke-static {v11}, Lorg/haotian/leicaport/cpu/OrtModelAssets;->closeOut(Ljava/io/FileOutputStream;)V

    .line 158
    invoke-static {v11}, Lorg/haotian/leicaport/cpu/OrtModelAssets;->closeIn(Ljava/io/InputStream;)V

    .line 151
    return v0

    .line 152
    :catchall_0
    move-exception v0

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object v3, v11

    :goto_0
    move-object v11, v1

    goto :goto_1

    :catchall_2
    move-exception v0

    move-object v3, v11

    .line 153
    :goto_1
    :try_start_5
    const-string v1, "OrtModelAssets"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "extract failed "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " err="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 154
    invoke-virtual {v10}, Ljava/io/File;->delete()Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 155
    nop

    .line 157
    invoke-static {v3}, Lorg/haotian/leicaport/cpu/OrtModelAssets;->closeOut(Ljava/io/FileOutputStream;)V

    .line 158
    invoke-static {v11}, Lorg/haotian/leicaport/cpu/OrtModelAssets;->closeIn(Ljava/io/InputStream;)V

    .line 155
    const/4 v0, 0x0

    return v0

    .line 157
    :catchall_3
    move-exception v0

    invoke-static {v3}, Lorg/haotian/leicaport/cpu/OrtModelAssets;->closeOut(Ljava/io/FileOutputStream;)V

    .line 158
    invoke-static {v11}, Lorg/haotian/leicaport/cpu/OrtModelAssets;->closeIn(Ljava/io/InputStream;)V

    .line 159
    throw v0
.end method

.method private static finalizeExtracted(Ljava/lang/String;Ljava/io/File;Ljava/io/File;JJLjava/lang/String;Ljava/lang/String;)Z
    .registers 10

    .line 179
    cmp-long p5, p3, p5

    const/4 p6, 0x0

    const-string v0, "OrtModelAssets"

    if-nez p5, :cond_3

    invoke-virtual {p8, p7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_0

    goto :goto_0

    .line 184
    :cond_0
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p5

    if-eqz p5, :cond_1

    .line 185
    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    .line 187
    :cond_1
    invoke-virtual {p1, p2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p2

    if-nez p2, :cond_2

    .line 188
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "rename failed "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 189
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 190
    return p6

    .line 192
    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "extracted "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " bytes="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    const/4 p0, 0x1

    return p0

    .line 180
    :cond_3
    :goto_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "extract mismatch "

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " size="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " sha="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 182
    return p6
.end method

.method private static hasEnoughSpace(Ljava/io/File;)Z
    .registers 6

    .line 122
    const/4 v0, 0x1

    :try_start_0
    new-instance v1, Landroid/os/StatFs;

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 123
    invoke-virtual {v1}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/32 v3, 0x7800000

    cmp-long p0, v1, v3

    if-ltz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    .line 124
    :catchall_0
    move-exception p0

    .line 125
    return v0
.end method

.method public static modelFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .registers 4

    .line 55
    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 58
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "ort_m9"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 59
    new-instance p0, Ljava/io/File;

    invoke-direct {p0, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p0

    .line 56
    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static quickCheck(Landroid/content/Context;)Z
    .registers 7

    .line 83
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "ort_m9"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 84
    new-instance p0, Ljava/io/File;

    const-string v1, ".ready"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 85
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p0

    const/4 v1, 0x0

    if-nez p0, :cond_0

    .line 86
    return v1

    .line 88
    :cond_0
    move p0, v1

    :goto_0
    sget-object v2, Lorg/haotian/leicaport/cpu/OrtModelAssets;->NAMES:[Ljava/lang/String;

    array-length v3, v2

    if-ge p0, v3, :cond_3

    .line 89
    new-instance v3, Ljava/io/File;

    aget-object v2, v2, p0

    invoke-direct {v3, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 90
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v2

    sget-object v4, Lorg/haotian/leicaport/cpu/OrtModelAssets;->SIZES:[J

    aget-wide v4, v4, p0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_1

    goto :goto_1

    .line 88
    :cond_1
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 91
    :cond_2
    :goto_1
    return v1

    .line 94
    :cond_3
    const/4 p0, 0x1

    return p0
.end method

.method private static toHex([B)Ljava/lang/String;
    .registers 7

    .line 211
    const-string v0, "0123456789abcdef"

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    .line 212
    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    new-array v1, v1, [C

    .line 213
    const/4 v2, 0x0

    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_0

    .line 214
    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    .line 215
    mul-int/lit8 v4, v2, 0x2

    ushr-int/lit8 v5, v3, 0x4

    aget-char v5, v0, v5

    aput-char v5, v1, v4

    .line 216
    add-int/lit8 v4, v4, 0x1

    and-int/lit8 v3, v3, 0xf

    aget-char v3, v0, v3

    aput-char v3, v1, v4

    .line 213
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 218
    :cond_0
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v1}, Ljava/lang/String;-><init>([C)V

    return-object p0
.end method

.method private static writeSentinel(Ljava/io/File;)Z
    .registers 3

    .line 197
    nop

    .line 199
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 200
    :try_start_1
    const-string p0, "ORT_M9_ASSETS_V2"

    const-string v0, "UTF-8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/FileOutputStream;->write([B)V

    .line 201
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 202
    nop

    .line 206
    invoke-static {v1}, Lorg/haotian/leicaport/cpu/OrtModelAssets;->closeOut(Ljava/io/FileOutputStream;)V

    .line 202
    const/4 p0, 0x1

    return p0

    .line 203
    :catchall_0
    move-exception p0

    move-object v0, v1

    goto :goto_0

    :catchall_1
    move-exception p0

    .line 204
    :goto_0
    nop

    .line 206
    invoke-static {v0}, Lorg/haotian/leicaport/cpu/OrtModelAssets;->closeOut(Ljava/io/FileOutputStream;)V

    .line 204
    const/4 p0, 0x0

    return p0
.end method
