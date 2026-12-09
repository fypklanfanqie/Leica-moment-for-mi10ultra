.class public final Lcom/codex/leicaapp/SmoothZoom;
.super Ljava/lang/Object;
.source "SmoothZoom.java"


# static fields
.field private static animator:Landroid/animation/ValueAnimator;

.field private static applying:Z

.field private static currentOwner:Ljava/lang/Object;

.field private static destination:F


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/animation/ValueAnimator;
    .registers 1

    sget-object v0, Lcom/codex/leicaapp/SmoothZoom;->animator:Landroid/animation/ValueAnimator;

    return-object v0
.end method

.method static synthetic access$002(Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
    .registers 1

    sput-object p0, Lcom/codex/leicaapp/SmoothZoom;->animator:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method static synthetic access$102(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 1

    sput-object p0, Lcom/codex/leicaapp/SmoothZoom;->currentOwner:Ljava/lang/Object;

    return-object p0
.end method

.method public static cancel()V
    .registers 2

    sget-object v0, Lcom/codex/leicaapp/SmoothZoom;->animator:Landroid/animation/ValueAnimator;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sput-object v1, Lcom/codex/leicaapp/SmoothZoom;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    sput-object v1, Lcom/codex/leicaapp/SmoothZoom;->currentOwner:Ljava/lang/Object;

    return-void
.end method

.method public static intercept(Ljava/lang/Object;FI)Z
    .registers 18

    const/16 v0, 0x100
    invoke-static {v0}, Lorg/haotian/leicaport/CasCompat;->isMode256Rear(I)Z
    move-result v0
    if-eqz v0, :cas_zoom_original
    move-object/from16 v0, p0
    instance-of v0, v0, LT3/a;
    if-eqz v0, :cas_zoom_original
    invoke-static {}, Lcom/codex/leicaapp/SmoothZoom;->cancel()V
    const/4 v0, 0x0
    return v0
    :cas_zoom_original

    invoke-static {}, Lorg/haotian/palette/ProMode;->isActive()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/codex/leicaapp/SmoothZoom;->cancel()V

    const/4 v0, 0x0

    return v0

    :cond_0
    move-object v0, p0

    const-string v7, "LeicaZoom"

    sget-boolean v1, Lcom/codex/leicaapp/SmoothZoom;->applying:Z

    const/4 v8, 0x0

    if-nez v1, :cond_7

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v1, v2, :cond_1

    goto/16 :goto_1

    :cond_1
    const/4 v1, 0x3

    move/from16 v2, p2

    if-ne v2, v1, :cond_2

    invoke-static {}, Lcom/codex/leicaapp/SmoothZoom;->cancel()V

    return v8

    :cond_2
    sget-object v1, Lcom/codex/leicaapp/SmoothZoom;->animator:Landroid/animation/ValueAnimator;

    const/4 v9, 0x1

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_3

    sget-object v1, Lcom/codex/leicaapp/SmoothZoom;->currentOwner:Ljava/lang/Object;

    if-ne v0, v1, :cond_3

    sget v1, Lcom/codex/leicaapp/SmoothZoom;->destination:F

    cmpl-float v1, p1, v1

    if-nez v1, :cond_3

    return v9

    :cond_3
    :try_start_0
    const-string v1, "V6.d"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "a1"

    new-array v3, v8, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const-string v3, "v0"

    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v8

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v9

    invoke-virtual {v1, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v5, v8, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v10

    invoke-static {v10}, Ljava/lang/Float;->isFinite(F)Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-static/range {p1 .. p1}, Ljava/lang/Float;->isFinite(F)Z

    move-result v2

    if-eqz v2, :cond_6

    const/4 v2, 0x0

    cmpg-float v5, v10, v2

    if-lez v5, :cond_6

    cmpg-float v2, p1, v2

    if-gtz v2, :cond_4

    goto/16 :goto_0

    :cond_4
    const-string v2, "E0"

    new-array v5, v8, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v8, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Range;

    invoke-static/range {p1 .. p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/util/Range;->clamp(Ljava/lang/Comparable;)Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v11

    invoke-static {}, Lcom/codex/leicaapp/SmoothZoom;->cancel()V

    invoke-static {v10, v11}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v10, v11}, Ljava/lang/Math;->min(FF)F

    move-result v2

    div-float/2addr v1, v2

    const/high16 v2, 0x3fc00000    # 1.5f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_5

    return v8

    :cond_5
    sput-object v0, Lcom/codex/leicaapp/SmoothZoom;->currentOwner:Ljava/lang/Object;

    sput v11, Lcom/codex/leicaapp/SmoothZoom;->destination:F

    new-array v1, v4, [F

    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v12

    sput-object v12, Lcom/codex/leicaapp/SmoothZoom;->animator:Landroid/animation/ValueAnimator;

    div-float v1, v11, v10

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->log(D)D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Math;->abs(D)D

    move-result-wide v1

    const-wide v4, 0x4072c00000000000L    # 300.0

    mul-double/2addr v1, v4

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    const-wide/16 v4, 0x15e

    invoke-static {v4, v5, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    const-wide/16 v4, 0x3e8

    invoke-static {v4, v5, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    invoke-virtual {v12, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v12, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    filled-new-array {v8}, [I

    move-result-object v13

    new-instance v14, Lcom/codex/leicaapp/SmoothZoom$$ExternalSyntheticLambda0;

    move-object v1, v14

    move-object v2, v13

    move-object v4, p0

    move v5, v10

    move v6, v11

    invoke-direct/range {v1 .. v6}, Lcom/codex/leicaapp/SmoothZoom$$ExternalSyntheticLambda0;-><init>([ILjava/lang/reflect/Method;Ljava/lang/Object;FF)V

    invoke-virtual {v12, v14}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v0, Lcom/codex/leicaapp/SmoothZoom$1;

    invoke-direct {v0, v11, v13}, Lcom/codex/leicaapp/SmoothZoom$1;-><init>(F[I)V

    invoke-virtual {v12, v0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Transition "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " durationMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v12}, Landroid/animation/ValueAnimator;->getDuration()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lorg/haotian/leicaport/HaotianPort;->logI(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v12}, Landroid/animation/ValueAnimator;->start()V

    return v9

    :cond_6
    :goto_0
    invoke-static {}, Lcom/codex/leicaapp/SmoothZoom;->cancel()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v8

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/codex/leicaapp/SmoothZoom;->cancel()V

    const-string v1, "Use original zoom"

    invoke-static {v7, v1, v0}, Lorg/haotian/leicaport/HaotianPort;->logW(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v8

    :cond_7
    :goto_1
    return v8

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method static synthetic lambda$intercept$0([ILjava/lang/reflect/Method;Ljava/lang/Object;FFLandroid/animation/ValueAnimator;)V
    .registers 9

    sget-object v0, Lcom/codex/leicaapp/SmoothZoom;->animator:Landroid/animation/ValueAnimator;

    if-eq v0, p5, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    aget v1, p0, v0

    const/4 v2, 0x1

    add-int/2addr v1, v2

    aput v1, p0, v0

    sput-boolean v2, Lcom/codex/leicaapp/SmoothZoom;->applying:Z

    const/4 p0, 0x2

    :try_start_0
    new-array p0, p0, [Ljava/lang/Object;

    invoke-virtual {p5}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/lang/Float;

    invoke-virtual {p5}, Ljava/lang/Float;->floatValue()F

    move-result p5

    invoke-static {p3, p4, p5}, Lcom/codex/leicaapp/AiCropTransition;->smoothZoom(FFF)F

    move-result p3

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p3

    aput-object p3, p0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    aput-object p3, p0, v2

    invoke-virtual {p1, p2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :catch_0
    move-exception p0

    :try_start_1
    const-string p1, "LeicaZoom"

    const-string p2, "Transition failed"

    invoke-static {p1, p2, p0}, Lorg/haotian/leicaport/HaotianPort;->logE(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-static {}, Lcom/codex/leicaapp/SmoothZoom;->cancel()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    sput-boolean v0, Lcom/codex/leicaapp/SmoothZoom;->applying:Z

    return-void

    :goto_1
    sput-boolean v0, Lcom/codex/leicaapp/SmoothZoom;->applying:Z

    throw p0
.end method
