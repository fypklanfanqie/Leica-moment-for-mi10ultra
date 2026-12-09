.class public final Lorg/haotian/palette/PalettePreview;
.super Ljava/lang/Object;
.source "PalettePreview.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/haotian/palette/PalettePreview$State;
    }
.end annotation


# static fields
.field private static final IDENTITY:[F

.field private static final STATES:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Lorg/haotian/palette/PalettePreview$State;",
            ">;"
        }
    .end annotation
.end field

.field private static a:Ljava/lang/reflect/Field;

.field private static b:Ljava/lang/reflect/Field;

.field private static dimension:Ljava/lang/reflect/Field;

.field private static framebuffer:Ljava/lang/reflect/Method;

.field private static swap:Ljava/lang/reflect/Method;

.field private static texture:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 8
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lorg/haotian/palette/PalettePreview;->STATES:Ljava/lang/ThreadLocal;

    const/16 v0, 0x10

    .line 11
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Lorg/haotian/palette/PalettePreview;->IDENTITY:[F

    return-void

    nop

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

.method public constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static draw(Ljava/lang/Object;)V
    .registers 22

    move-object/from16 v0, p0

    .line 13
    const-string v1, "d"

    const-string v2, "a"

    .line 0
    const-string v3, "PREVIEW filter="

    .line 13
    invoke-static {}, Lorg/haotian/palette/PaletteEngine;->values()Lorg/haotian/palette/PaletteValues;

    move-result-object v4

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 14
    :cond_0
    sget-object v5, Lorg/haotian/palette/PalettePreview;->STATES:Ljava/lang/ThreadLocal;

    invoke-virtual {v5}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/haotian/palette/PalettePreview$State;

    invoke-static {}, Landroid/opengl/EGL14;->eglGetCurrentContext()Landroid/opengl/EGLContext;

    move-result-object v7

    if-eqz v7, :cond_f

    sget-object v8, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-virtual {v7, v8}, Landroid/opengl/EGLContext;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    goto/16 :goto_2

    :cond_1
    const/4 v8, 0x0

    if-eqz v6, :cond_2

    .line 15
    iget-object v9, v6, Lorg/haotian/palette/PalettePreview$State;->context:Landroid/opengl/EGLContext;

    invoke-virtual {v7, v9}, Landroid/opengl/EGLContext;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_3

    :cond_2
    new-instance v6, Lorg/haotian/palette/PalettePreview$State;

    invoke-direct {v6, v8}, Lorg/haotian/palette/PalettePreview$State;-><init>(Lorg/haotian/palette/PalettePreview$1;)V

    iput-object v7, v6, Lorg/haotian/palette/PalettePreview$State;->context:Landroid/opengl/EGLContext;

    invoke-virtual {v5, v6}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 16
    :cond_3
    const/4 v5, 0x1

    .line 18
    :try_start_0
    sget-object v7, Lorg/haotian/palette/PalettePreview;->a:Ljava/lang/reflect/Field;

    if-nez v7, :cond_5

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v9

    sput-object v9, Lorg/haotian/palette/PalettePreview;->a:Ljava/lang/reflect/Field;

    const-string v9, "b"

    invoke-virtual {v7, v9}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v9

    sput-object v9, Lorg/haotian/palette/PalettePreview;->b:Ljava/lang/reflect/Field;

    const/4 v9, 0x0

    new-array v10, v9, [Ljava/lang/Class;

    invoke-virtual {v7, v1, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    sput-object v7, Lorg/haotian/palette/PalettePreview;->swap:Ljava/lang/reflect/Method;

    sget-object v7, Lorg/haotian/palette/PalettePreview;->a:Ljava/lang/reflect/Field;

    invoke-virtual {v7}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v7

    const-string v10, "c"

    new-array v11, v9, [Ljava/lang/Class;

    invoke-virtual {v7, v10, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v10

    sput-object v10, Lorg/haotian/palette/PalettePreview;->texture:Ljava/lang/reflect/Method;

    new-array v9, v9, [Ljava/lang/Class;

    invoke-virtual {v7, v2, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Lorg/haotian/palette/PalettePreview;->framebuffer:Ljava/lang/reflect/Method;

    invoke-virtual {v7, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Lorg/haotian/palette/PalettePreview;->dimension:Ljava/lang/reflect/Field;

    .line 19
    :cond_5
    sget-object v1, Lorg/haotian/palette/PalettePreview;->a:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lorg/haotian/palette/PalettePreview;->b:Ljava/lang/reflect/Field;

    invoke-virtual {v2, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v1, :cond_f

    if-nez v2, :cond_6

    goto/16 :goto_2

    :cond_6
    sget-object v7, Lorg/haotian/palette/PalettePreview;->dimension:Ljava/lang/reflect/Field;

    invoke-virtual {v7, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/util/Size;

    if-eqz v7, :cond_f

    invoke-virtual {v7}, Landroid/util/Size;->getWidth()I

    move-result v9

    if-lt v9, v5, :cond_f

    invoke-virtual {v7}, Landroid/util/Size;->getHeight()I

    move-result v9

    if-ge v9, v5, :cond_7

    goto/16 :goto_2

    .line 20
    :cond_7
    sget-object v9, Lorg/haotian/palette/PalettePreview;->texture:Ljava/lang/reflect/Method;

    invoke-virtual {v9, v1, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    invoke-virtual {v7}, Landroid/util/Size;->getWidth()I

    move-result v10

    invoke-virtual {v7}, Landroid/util/Size;->getHeight()I

    move-result v11

    invoke-static {v9, v10, v11}, Lorg/haotian/palette/MotionPhoto;->draw(III)V

    # A failed palette renderer must not stop motion encoding from the source texture.
    iget-boolean v9, v6, Lorg/haotian/palette/PalettePreview$State;->failed:Z

    if-nez v9, :cond_f

    sget-object v9, Lorg/haotian/palette/PalettePreview;->texture:Ljava/lang/reflect/Method;

    invoke-virtual {v9, v1, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    invoke-virtual {v7}, Landroid/util/Size;->getWidth()I

    move-result v10

    invoke-virtual {v7}, Landroid/util/Size;->getHeight()I

    move-result v11

    invoke-static {v9, v10, v11}, Lorg/haotian/palette/NativeFilterCovers;->draw(III)V

    invoke-virtual {v4}, Lorg/haotian/palette/PaletteValues;->active()Z

    move-result v9

    if-nez v9, :cond_8

    goto/16 :goto_2

    .line 21
    :cond_8
    invoke-static {}, Lorg/haotian/palette/PaletteEngine;->load()V

    iget-wide v9, v6, Lorg/haotian/palette/PalettePreview$State;->handle:J

    const-wide/16 v11, 0x0

    cmp-long v9, v9, v11

    if-nez v9, :cond_9

    invoke-static {}, Lorg/haotian/palette/PaletteEngine;->library()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lorg/haotian/palette/PalettePreview;->nativeCreate(Ljava/lang/String;)J

    move-result-wide v9

    iput-wide v9, v6, Lorg/haotian/palette/PalettePreview$State;->handle:J

    :cond_9
    iget-wide v9, v6, Lorg/haotian/palette/PalettePreview$State;->handle:J

    cmp-long v9, v9, v11

    if-eqz v9, :cond_e

    .line 22
    invoke-static {v4}, Lorg/haotian/palette/PaletteEngine;->filter(Lorg/haotian/palette/PaletteValues;)Lorg/haotian/palette/NativeFilters$Spec;

    move-result-object v9

    .line 23
    invoke-virtual {v4}, Lorg/haotian/palette/PaletteValues;->pipeline()Ljava/lang/String;

    move-result-object v10

    iget-object v11, v6, Lorg/haotian/palette/PalettePreview$State;->pipeline:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_a

    move-object/from16 v20, v8

    move-object/from16 v17, v10

    goto :goto_0

    :cond_a
    move-object/from16 v17, v10

    move-object/from16 v20, v17

    .line 24
    :goto_0
    iget-wide v10, v6, Lorg/haotian/palette/PalettePreview$State;->handle:J

    sget-object v12, Lorg/haotian/palette/PalettePreview;->texture:Ljava/lang/reflect/Method;

    invoke-virtual {v12, v1, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    sget-object v13, Lorg/haotian/palette/PalettePreview;->framebuffer:Ljava/lang/reflect/Method;

    invoke-virtual {v13, v2, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    invoke-virtual {v7}, Landroid/util/Size;->getWidth()I

    move-result v14

    invoke-virtual {v7}, Landroid/util/Size;->getHeight()I

    move-result v15

    sget-object v16, Lorg/haotian/palette/PalettePreview;->IDENTITY:[F

    if-nez v9, :cond_b

    move-object/from16 v18, v8

    goto :goto_1

    :cond_b
    iget-object v9, v9, Lorg/haotian/palette/NativeFilters$Spec;->lut:Landroid/graphics/Bitmap;

    move-object/from16 v18, v9

    :goto_1
    iget v9, v4, Lorg/haotian/palette/PaletteValues;->filterId:I

    move/from16 v19, v9

    invoke-static/range {v10 .. v19}, Lorg/haotian/palette/PalettePreview;->nativeDraw(JIIII[FLjava/lang/String;Landroid/graphics/Bitmap;I)V

    move-object/from16 v9, v17

    if-nez v20, :cond_c

    .line 25
    iget v10, v6, Lorg/haotian/palette/PalettePreview$State;->filterId:I

    iget v11, v4, Lorg/haotian/palette/PaletteValues;->filterId:I

    if-eq v10, v11, :cond_d

    :cond_c
    invoke-static {}, Lorg/haotian/palette/PaletteDiagnostics;->enabled()Z

    move-result v10

    if-eqz v10, :cond_d

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v4, Lorg/haotian/palette/PaletteValues;->filterId:I

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " degree="

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v4, Lorg/haotian/palette/PaletteValues;->filterDegree:I

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " size="

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " source="

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " destination="

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " pixelStats="

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lorg/haotian/palette/PalettePreview;->framebuffer:Ljava/lang/reflect/Method;

    invoke-virtual {v3, v1, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sget-object v3, Lorg/haotian/palette/PalettePreview;->framebuffer:Ljava/lang/reflect/Method;

    invoke-virtual {v3, v2, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v7}, Landroid/util/Size;->getWidth()I

    move-result v3

    invoke-virtual {v7}, Landroid/util/Size;->getHeight()I

    move-result v7

    invoke-static {v1, v2, v3, v7}, Lorg/haotian/palette/PalettePreview;->nativeCompare(IIII)[F

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " pipeline="

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/haotian/palette/PaletteDiagnostics;->event(Ljava/lang/String;)V

    .line 26
    :cond_d
    iput-object v9, v6, Lorg/haotian/palette/PalettePreview$State;->pipeline:Ljava/lang/String;

    iget v1, v4, Lorg/haotian/palette/PaletteValues;->filterId:I

    iput v1, v6, Lorg/haotian/palette/PalettePreview$State;->filterId:I

    sget-object v1, Lorg/haotian/palette/PalettePreview;->swap:Ljava/lang/reflect/Method;

    invoke-virtual {v1, v0, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 21
    :cond_e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Donor preview init failed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    # Reflection may still be unavailable on a later frame; report the first failure only.
    iget-boolean v1, v6, Lorg/haotian/palette/PalettePreview$State;->failed:Z

    if-nez v1, :cond_f

    .line 27
    iput-boolean v5, v6, Lorg/haotian/palette/PalettePreview$State;->failed:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "PREVIEW_ERROR "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/haotian/palette/PaletteDiagnostics;->event(Ljava/lang/String;)V

    const-string v1, "HaotianPalette"

    const-string v2, "Live palette failed; keeping original preview"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string v0, "\u8c03\u8272\u76d8\u5b9e\u65f6\u9884\u89c8\u672a\u5c31\u7eea\uff0c\u8bf7\u91cd\u65b0\u6253\u5f00\u76f8\u673a\u540e\u91cd\u8bd5"

    invoke-static {v0}, Lorg/haotian/palette/PaletteEngine;->notice(Ljava/lang/String;)V

    :cond_f
    :goto_2
    return-void
.end method

.method private static native nativeCompare(IIII)[F
.end method

.method static native nativeCreate(Ljava/lang/String;)J
.end method

.method static native nativeDraw(JIIII[FLjava/lang/String;Landroid/graphics/Bitmap;I)V
.end method

.method static native nativeRelease(J)V
.end method

.method public static release()V
    .registers 6

    .line 29
    invoke-static {}, Lorg/haotian/palette/NativeFilterCovers;->release()V

    sget-object v0, Lorg/haotian/palette/PalettePreview;->STATES:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/haotian/palette/PalettePreview$State;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    if-eqz v1, :cond_1

    iget-wide v2, v1, Lorg/haotian/palette/PalettePreview$State;->handle:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    iget-object v0, v1, Lorg/haotian/palette/PalettePreview$State;->context:Landroid/opengl/EGLContext;

    invoke-static {}, Landroid/opengl/EGL14;->eglGetCurrentContext()Landroid/opengl/EGLContext;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/opengl/EGLContext;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-wide v0, v1, Lorg/haotian/palette/PalettePreview$State;->handle:J

    invoke-static {v0, v1}, Lorg/haotian/palette/PalettePreview;->nativeRelease(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "HaotianPalette"

    const-string v2, "Preview cleanup"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    :goto_0
    return-void
.end method
