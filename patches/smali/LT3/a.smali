.class public final LT3/a;
.super Lh9/s;
.source "SourceFile"


# virtual methods
# The donor initializes every physical lens at global 1x. On cas this crops
# camera 3 by 1 / 0.5 and highlights the main lens despite opening ultra-wide.
# Restore a saved global ratio only when it belongs to the opened sensor;
# otherwise start at that sensor's optical base before applying local zoom.
.method public E6()V
    .registers 5
    iget v0, p0, Lg9/h;->c:I
    invoke-static {v0}, Lorg/haotian/leicaport/CasCompat;->isMode256Rear(I)Z
    move-result v1
    if-eqz v1, :cas_init_original
    iget-object v1, p0, Lh9/s;->o:Lcom/android/camera/module/r;
    if-eqz v1, :cas_init_original
    invoke-virtual {v1}, Lcom/android/camera/module/r;->getActualCameraId()I
    move-result v1
    invoke-static {v0}, Lcom/android/camera/data/data/i;->N(I)F
    move-result v0
    invoke-static {v0}, Ljava/lang/Float;->isFinite(F)Z
    move-result v2
    if-eqz v2, :cas_init_base
    invoke-static {v0}, Lorg/haotian/leicaport/CasCompat;->selectLensForZoom(F)I
    move-result v2
    if-eq v1, v2, :cas_init_clamp
    :cas_init_base
    const/high16 v0, 0x3f800000    # main base: 1.0f
    const/4 v2, 0x3
    if-ne v1, v2, :cas_init_tele
    const/high16 v0, 0x3f000000    # full ultra base: 0.5f
    goto :cas_init_clamp
    :cas_init_tele
    const/4 v2, 0x2
    if-ne v1, v2, :cas_init_periscope
    const/high16 v0, 0x40000000    # short tele base: 2.0f
    goto :cas_init_clamp
    :cas_init_periscope
    const/4 v2, 0x4
    if-ne v1, v2, :cas_init_clamp
    const/high16 v0, 0x40a00000    # long tele base: 5.0f
    :cas_init_clamp
    iget-object v2, p0, Lg9/h;->j:Landroid/util/Range;
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    invoke-virtual {v2, v0}, Landroid/util/Range;->clamp(Ljava/lang/Comparable;)Ljava/lang/Comparable;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F
    move-result v0
    invoke-virtual {p0, v0}, Lg9/h;->setZoomRatio(F)V
    const/4 v2, 0x1
    iput-boolean v2, p0, Lg9/h;->e:Z
    const-string v2, "initialized global ratio"
    invoke-static {v2, v0, v1}, Lorg/haotian/leicaport/CasCompat;->traceZoom(Ljava/lang/String;FI)V
    return-void
    :cas_init_original
    invoke-super {p0}, Lh9/s;->E6()V
    return-void
.end method

.method public v0(FI)Z
    .registers 7
    iget v0, p0, Lg9/h;->c:I
    invoke-static {v0}, Lorg/haotian/leicaport/CasCompat;->isMode256Rear(I)Z
    move-result v0
    if-eqz v0, :cas_v0_original
    const-string v0, "manager input"
    invoke-static {v0, p1, p2}, Lorg/haotian/leicaport/CasCompat;->traceZoom(Ljava/lang/String;FI)V

    # The parent saves the requested global zoom before calling J7. Reject a
    # physical switch while busy here, so a later retry is not an unchanged
    # ratio that the parent discards before J7. Resolve without selectLensForZoom
    # because that helper also writes selectedRearLens.
    const/high16 v1, 0x40a00000    # 5.0f
    cmpl-float v1, p1, v1
    if-ltz v1, :cas_v0_try_tele
    const/4 v1, 0x4
    goto :cas_v0_validate
    :cas_v0_try_tele
    const/high16 v1, 0x40000000    # 2.0f
    cmpl-float v1, p1, v1
    if-ltz v1, :cas_v0_try_main
    const/4 v1, 0x2
    goto :cas_v0_validate
    :cas_v0_try_main
    const/high16 v1, 0x3f800000    # 1.0f
    cmpl-float v1, p1, v1
    if-ltz v1, :cas_v0_ultra
    const/4 v1, 0x0
    goto :cas_v0_validate
    :cas_v0_ultra
    const/4 v1, 0x3
    :cas_v0_validate
    move v0, v1
    invoke-static {v1}, Lorg/haotian/leicaport/CasCompat;->validatedId(I)I
    move-result v1
    if-gez v1, :cas_v0_resolved
    # Match selectLensForZoom: an unavailable main first tries ultra;
    # unavailable aux lenses fall back directly to main.
    if-nez v0, :cas_v0_fallback_main
    const/4 v1, 0x3
    invoke-static {v1}, Lorg/haotian/leicaport/CasCompat;->validatedId(I)I
    move-result v1
    if-gez v1, :cas_v0_resolved
    :cas_v0_fallback_main
    const/4 v1, 0x0
    invoke-static {v1}, Lorg/haotian/leicaport/CasCompat;->validatedId(I)I
    move-result v1
    if-ltz v1, :cas_v0_no_target
    :cas_v0_resolved
    iget-object v2, p0, Lh9/s;->o:Lcom/android/camera/module/r;
    if-eqz v2, :cas_v0_no_module
    invoke-virtual {v2}, Lcom/android/camera/module/r;->getActualCameraId()I
    move-result v3
    if-eq v1, v3, :cas_v0_original
    invoke-virtual {v2}, Lcom/android/camera/module/r;->isDeviceAndModuleAlive()Z
    move-result v3
    if-eqz v3, :cas_v0_not_alive
    invoke-interface {v2}, Lcom/android/camera/module/W;->isDoingAction()Z
    move-result v3
    if-nez v3, :cas_v0_doing_action
    invoke-interface {v2}, Lcom/android/camera/module/W;->isInCountDown()Z
    move-result v3
    if-nez v3, :cas_v0_countdown
    invoke-interface {v2}, Lcom/android/camera/module/W;->isPostProcessing()Z
    move-result v3
    if-nez v3, :cas_v0_processing
    :cas_v0_original
    invoke-super {p0, p1, p2}, Lh9/s;->v0(FI)Z
    move-result v0
    return v0

    :cas_v0_no_target
    const-string v0, "preflight rejected no target"
    goto :cas_v0_rejected
    :cas_v0_no_module
    const-string v0, "preflight rejected no module"
    goto :cas_v0_rejected
    :cas_v0_not_alive
    const-string v0, "preflight rejected not alive"
    goto :cas_v0_rejected
    :cas_v0_doing_action
    const-string v0, "preflight rejected doing action"
    goto :cas_v0_rejected
    :cas_v0_countdown
    const-string v0, "preflight rejected countdown"
    goto :cas_v0_rejected
    :cas_v0_processing
    const-string v0, "preflight rejected processing"
    :cas_v0_rejected
    invoke-static {v0, p1, v1}, Lorg/haotian/leicaport/CasCompat;->traceZoom(Ljava/lang/String;FI)V
    const/4 v0, 0x0
    return v0
.end method

.method public final v5()Landroid/util/Range;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Range<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    const/16 v0, 0x100
    iget v1, p0, Lg9/h;->c:I
    if-ne v1, v0, :original_range
    invoke-static {v1}, Lorg/haotian/leicaport/CasCompat;->isMode256Rear(I)Z
    move-result v0
    if-eqz v0, :original_range
    iget-object v0, p0, Lh9/s;->o:Lcom/android/camera/module/r;
    if-eqz v0, :original_range
    invoke-virtual {v0}, Lcom/android/camera/module/r;->getActualCameraId()I
    move-result v0
    const/4 v1, 0x3
    if-eq v0, v1, :ultra_range
    const/4 v1, 0x2
    if-eq v0, v1, :short_tele_range
    const/4 v1, 0x4
    if-eq v0, v1, :long_tele_range
    if-nez v0, :original_range
    const/high16 v1, 0x41200000    # main: 10.0f
    goto :cas_range
    :ultra_range
    const/high16 v1, 0x40a00000    # ultra: 5.0f at local 10x
    goto :cas_range
    :short_tele_range
    const/high16 v1, 0x41a00000    # short tele: 20.0f
    goto :cas_range
    :long_tele_range
    const/high16 v1, 0x42480000    # long tele: 50.0f
    :cas_range
    const/high16 v0, 0x3f000000    # 0.5f
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v1
    invoke-static {v0, v1}, Landroid/util/Range;->create(Ljava/lang/Comparable;Ljava/lang/Comparable;)Landroid/util/Range;
    move-result-object v0
    return-object v0

    :original_range
    new-instance p0, Landroid/util/Range;

    const v0, 0x3f19999a    # 0.6f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const/high16 v1, 0x42f00000    # 120.0f

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    return-object p0
.end method


.method public J7(IFF)Z
    .registers 10
    const/16 v0, 0x100
    iget v1, p0, Lg9/h;->c:I
    if-ne v1, v0, :delegate_zoom
    invoke-static {v1}, Lorg/haotian/leicaport/CasCompat;->isMode256Rear(I)Z
    move-result v1
    if-eqz v1, :delegate_zoom
    const-string v0, "switch input"
    invoke-static {v0, p3, p1}, Lorg/haotian/leicaport/CasCompat;->traceZoom(Ljava/lang/String;FI)V
    iget-object v2, p0, Lh9/s;->o:Lcom/android/camera/module/r;
    if-eqz v2, :cas_no_module
    invoke-virtual {v2}, Lcom/android/camera/module/r;->isDeviceAndModuleAlive()Z
    move-result v1
    if-eqz v1, :cas_not_alive
    # The OEM zoom-switch gate includes SAT capability flags which are false
    # for cas Legendary mode. Gate this physical reopen on live busy state.
    invoke-interface {v2}, Lcom/android/camera/module/W;->isDoingAction()Z
    move-result v1
    if-nez v1, :cas_doing_action
    invoke-interface {v2}, Lcom/android/camera/module/W;->isInCountDown()Z
    move-result v1
    if-nez v1, :cas_countdown
    invoke-interface {v2}, Lcom/android/camera/module/W;->isPostProcessing()Z
    move-result v1
    if-nez v1, :cas_processing
    invoke-static {p3}, Lorg/haotian/leicaport/CasCompat;->selectLensForZoom(F)I
    move-result v1
    const-string v0, "validated target"
    invoke-static {v0, p3, v1}, Lorg/haotian/leicaport/CasCompat;->traceZoom(Ljava/lang/String;FI)V
    if-ltz v1, :zoom_consumed

    # Preserve h9/s.J7's focus handling for accepted zoom events, including
    # same-sensor changes. Keep the validated target in v1 until reopen.
    const/16 v3, 0x18
    if-eqz p1, :cas_focus_event
    if-eq p1, v3, :cas_focus_event
    const/16 v3, 0x17
    if-eq p1, v3, :cas_focus_event
    const/4 v3, 0x6
    if-eq p1, v3, :cas_focus_event
    const/16 v3, 0x12
    if-eq p1, v3, :cas_focus_event
    const/16 v3, 0x10
    if-eq p1, v3, :cas_focus_event
    const/16 v3, 0x11
    if-eq p1, v3, :cas_focus_event
    const/4 v3, 0x4
    if-ne p1, v3, :cas_focus_done
    :cas_focus_event
    invoke-virtual {v2}, Lcom/android/camera/module/r;->getCameraManager()Lj6/k;
    move-result-object v0
    invoke-interface {v0}, Lj6/k;->U()Z
    move-result v3
    if-eqz v3, :cas_focus_unlocked
    const-string v4, "ImageZoomManager"
    const-string v3, "onInterceptZoomingEvent: unlockAEAF by toggle or slider bar button."
    const/4 v5, 0x0
    new-array v5, v5, [Ljava/lang/Object;
    invoke-static {v4, v3, v5}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    invoke-interface {v0}, Lj6/k;->L()V
    :cas_focus_unlocked
    if-eqz p1, :cas_focus_toggle
    const/16 v3, 0x18
    if-ne p1, v3, :cas_focus_done
    :cas_focus_toggle
    invoke-interface {v0}, Lj6/k;->q0()Lu6/q;
    move-result-object v0
    if-eqz v0, :cas_focus_done
    invoke-interface {v0}, Lu6/q;->n()Z
    move-result v3
    if-nez v3, :cas_focus_done
    invoke-interface {v0}, Lu6/q;->S()Z
    move-result v3
    if-nez v3, :cas_focus_done
    const-string v4, "ImageZoomManager"
    const-string v3, "onInterceptZoomingEvent: restore continuous center focus by toggle button."
    const/4 v5, 0x0
    new-array v5, v5, [Ljava/lang/Object;
    invoke-static {v4, v3, v5}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    const/4 v3, 0x1
    invoke-interface {v0, v3}, Lu6/q;->g(Z)V
    :cas_focus_done
    invoke-virtual {v2}, Lcom/android/camera/module/r;->getActualCameraId()I
    move-result v3
    if-eq v1, v3, :zoom_consumed
    const-string v0, "reopen from"
    invoke-static {v0, p3, v3}, Lorg/haotian/leicaport/CasCompat;->traceZoom(Ljava/lang/String;FI)V
    invoke-static {}, Lorg/haotian/palette/MotionPhoto;->casLensSwitch()V
    invoke-virtual {v2, v1}, Lcom/android/camera/module/r;->setActualCameraId(I)V
    const/4 v3, 0x0
    invoke-static {v2, v3}, Lg9/h;->j8(Lcom/android/camera/module/W;Z)V
    const/4 v0, 0x1
    return v0
    :cas_no_module
    const-string v0, "blocked no module"
    goto :cas_blocked
    :cas_not_alive
    const-string v0, "blocked not alive"
    goto :cas_blocked
    :cas_doing_action
    const-string v0, "blocked doing action"
    goto :cas_blocked
    :cas_countdown
    const-string v0, "blocked countdown"
    goto :cas_blocked
    :cas_processing
    const-string v0, "blocked processing"
    :cas_blocked
    invoke-static {v0, p3, p1}, Lorg/haotian/leicaport/CasCompat;->traceZoom(Ljava/lang/String;FI)V
    :zoom_consumed
    const/4 v0, 0x0
    return v0
    :delegate_zoom
    invoke-super {p0, p1, p2, p3}, Lh9/s;->J7(IFF)Z
    move-result v0
    return v0
.end method


.method public kg(F)F
    .registers 5
    const/16 v0, 0x100
    iget v1, p0, Lg9/h;->c:I
    if-ne v1, v0, :delegate_kg
    invoke-static {v1}, Lorg/haotian/leicaport/CasCompat;->isMode256Rear(I)Z
    move-result v1
    if-eqz v1, :delegate_kg
    iget-object v1, p0, Lh9/s;->o:Lcom/android/camera/module/r;
    if-eqz v1, :delegate_kg
    invoke-virtual {v1}, Lcom/android/camera/module/r;->getActualCameraId()I
    move-result v1
    invoke-static {p1, v1}, Lorg/haotian/leicaport/CasCompat;->localZoomForId(FI)F
    move-result p0
    return p0
    :delegate_kg
    invoke-super {p0, p1}, Lh9/s;->kg(F)F
    move-result p0
    return p0
.end method
