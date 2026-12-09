.class public final LT3/a;
.super Lh9/s;
.source "SourceFile"


# virtual methods
.method public v0(FI)Z
    .registers 5
    const/16 v0, 0x100
    invoke-static {v0}, Lorg/haotian/leicaport/CasCompat;->isMode256Rear(I)Z
    move-result v0
    if-eqz v0, :cas_v0_original
    const-string v0, "manager input"
    invoke-static {v0, p1, p2}, Lorg/haotian/leicaport/CasCompat;->traceZoom(Ljava/lang/String;FI)V
    :cas_v0_original
    invoke-super {p0, p1, p2}, Lh9/s;->v0(FI)Z
    move-result v0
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
    const/high16 v1, 0x40c00000    # ultra: 6.0f
    goto :cas_range
    :short_tele_range
    const/high16 v1, 0x41a00000    # short tele: 20.0f
    goto :cas_range
    :long_tele_range
    const/high16 v1, 0x42480000    # long tele: 50.0f
    :cas_range
    const v0, 0x3f19999a    # 0.6f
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
    .registers 8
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
