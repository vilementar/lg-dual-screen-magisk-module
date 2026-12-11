.class final Lcom/android/server/display/DualScreenBridgeDaemon$BinderServiceEx;
.super Landroid/hardware/display/IDisplayManagerEx$Stub;
.source "DualScreenBridgeDaemon.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/display/DualScreenBridgeDaemon;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BinderServiceEx"
.end annotation


# instance fields
.field private final mSubLcdController:Lcom/android/server/display/SubLcdController;


# direct methods
.method constructor <init>(Lcom/android/server/display/SubLcdController;)V
    .registers 2

    .line 143
    invoke-direct {p0}, Landroid/hardware/display/IDisplayManagerEx$Stub;-><init>()V

    .line 144
    iput-object p1, p0, Lcom/android/server/display/DualScreenBridgeDaemon$BinderServiceEx;->mSubLcdController:Lcom/android/server/display/SubLcdController;

    .line 145
    return-void
.end method


# virtual methods
.method public IsHBMState()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 218
    const/4 v0, 0x0

    return v0
.end method

.method public coverPowerOffWithWipingDisplayDevice()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 248
    return-void
.end method

.method public drawSubDisplay([I)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 156
    iget-object v0, p0, Lcom/android/server/display/DualScreenBridgeDaemon$BinderServiceEx;->mSubLcdController:Lcom/android/server/display/SubLcdController;

    invoke-virtual {v0, p1}, Lcom/android/server/display/SubLcdController;->drawSubDisplay([I)Z

    move-result p1

    return p1
.end method

.method public getALCRate()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 200
    const/4 v0, 0x0

    return v0
.end method

.method public getCoverDisplayState()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 252
    const/4 v0, 0x0

    return v0
.end method

.method public getCoverMaxBrightness()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 288
    const/4 v0, 0x0

    return v0
.end method

.method public getCurrentBrightnessLevel()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 205
    const/4 v0, 0x0

    return v0
.end method

.method public getDisplayCableStatus(Z)I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 270
    const/4 p1, 0x0

    return p1
.end method

.method public getMainMaxBrightness()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 283
    const/4 v0, 0x0

    return v0
.end method

.method public getSubDisplayInfo(Lcom/lge/display/SubDisplayInfo;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 151
    iget-object v0, p0, Lcom/android/server/display/DualScreenBridgeDaemon$BinderServiceEx;->mSubLcdController:Lcom/android/server/display/SubLcdController;

    invoke-virtual {v0, p1}, Lcom/android/server/display/SubLcdController;->getSubDisplayInfo(Lcom/lge/display/SubDisplayInfo;)Z

    move-result p1

    return p1
.end method

.method public getSubDisplayPowerState()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 171
    iget-object v0, p0, Lcom/android/server/display/DualScreenBridgeDaemon$BinderServiceEx;->mSubLcdController:Lcom/android/server/display/SubLcdController;

    invoke-virtual {v0}, Lcom/android/server/display/SubLcdController;->getSubDisplayPowerState()I

    move-result v0

    return v0
.end method

.method public getUnderDisplayFingerprintCueAlpha()F
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 302
    const/4 v0, 0x0

    return v0
.end method

.method public getWideScreenMode()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 293
    const/4 v0, 0x0

    return v0
.end method

.method public isBacklightDimmingMode()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 231
    const/4 v0, 0x0

    return v0
.end method

.method public isCoverDisplayConnectedWithNoError()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 265
    const/4 v0, 0x0

    return v0
.end method

.method public registerCoverDisplayEnabledCallback(Landroid/hardware/display/ICoverDisplayEnabledCallback;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 257
    return-void
.end method

.method public registerDsAirDisplayStateCallback(Landroid/hardware/display/IDsAirDisplayStateCallback;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 307
    return-void
.end method

.method public registerHBMCallback(Landroid/hardware/display/IHBMCallback;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 210
    return-void
.end method

.method public registerSubDisplayCallback(Ljava/lang/String;Landroid/hardware/display/ISubDisplayCallback;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 176
    iget-object v0, p0, Lcom/android/server/display/DualScreenBridgeDaemon$BinderServiceEx;->mSubLcdController:Lcom/android/server/display/SubLcdController;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/display/SubLcdController;->registerSubDisplayCallback(Ljava/lang/String;Landroid/hardware/display/ISubDisplayCallback;)V

    .line 177
    return-void
.end method

.method public requestForceMirrorMode(I)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 315
    return-void
.end method

.method public setBacklightDimmingWhenLowBattery(I)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 236
    return-void
.end method

.method public setBlackMode(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 196
    return-void
.end method

.method public setColorFadeLevelWithNoPrepare(F)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 192
    return-void
.end method

.method public setCoverMaxBrightness(II)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 279
    return-void
.end method

.method public setDisplayProjection(IILandroid/graphics/Rect;Landroid/graphics/Rect;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 188
    return-void
.end method

.method public setLayerForced(I)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 223
    return-void
.end method

.method public setMainMaxBrightness(II)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 275
    return-void
.end method

.method public setScreenBrightnessForCoverDisplayOverrideFromWindowManager(I)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 244
    return-void
.end method

.method public setSubDisplayBrightness(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 166
    iget-object v0, p0, Lcom/android/server/display/DualScreenBridgeDaemon$BinderServiceEx;->mSubLcdController:Lcom/android/server/display/SubLcdController;

    invoke-virtual {v0, p1}, Lcom/android/server/display/SubLcdController;->setSubDisplayBrightness(I)V

    .line 167
    return-void
.end method

.method public setSubDisplayPowerState(Z)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 161
    iget-object v0, p0, Lcom/android/server/display/DualScreenBridgeDaemon$BinderServiceEx;->mSubLcdController:Lcom/android/server/display/SubLcdController;

    invoke-virtual {v0, p1}, Lcom/android/server/display/SubLcdController;->setSubDisplayPowerState(Z)Z

    move-result p1

    return p1
.end method

.method public setTemporaryBrightness(FI)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 227
    return-void
.end method

.method public setTemporaryBrightnessForCoverDisplay(F)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 240
    return-void
.end method

.method public setWideScreenMode(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 298
    return-void
.end method

.method public unregisterCoverDisplayEnabledCallback(Landroid/hardware/display/ICoverDisplayEnabledCallback;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 261
    return-void
.end method

.method public unregisterDsAirDisplayStateCallback(Landroid/hardware/display/IDsAirDisplayStateCallback;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 311
    return-void
.end method

.method public unregisterHBMCallback(Landroid/hardware/display/IHBMCallback;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 214
    return-void
.end method

.method public unregisterSubDisplayCallback(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 181
    iget-object v0, p0, Lcom/android/server/display/DualScreenBridgeDaemon$BinderServiceEx;->mSubLcdController:Lcom/android/server/display/SubLcdController;

    invoke-virtual {v0, p1}, Lcom/android/server/display/SubLcdController;->unregisterSubDisplayCallback(Ljava/lang/String;)V

    .line 182
    return-void
.end method
