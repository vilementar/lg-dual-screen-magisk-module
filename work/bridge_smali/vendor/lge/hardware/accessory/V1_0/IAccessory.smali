.class public interface abstract Lvendor/lge/hardware/accessory/V1_0/IAccessory;
.super Ljava/lang/Object;
.source "IAccessory.java"

# interfaces
.implements Landroid/hidl/base/V1_0/IBase;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;,
        Lvendor/lge/hardware/accessory/V1_0/IAccessory$isSmartCoverSupportCallback;,
        Lvendor/lge/hardware/accessory/V1_0/IAccessory$isPenStatusSupportCallback;,
        Lvendor/lge/hardware/accessory/V1_0/IAccessory$isNFCCoverSupportCallback;,
        Lvendor/lge/hardware/accessory/V1_0/IAccessory$isKickStandSupportCallback;,
        Lvendor/lge/hardware/accessory/V1_0/IAccessory$isFolderStatusSupportCallback;,
        Lvendor/lge/hardware/accessory/V1_0/IAccessory$isCoverDisplaySupportCallback;,
        Lvendor/lge/hardware/accessory/V1_0/IAccessory$isCoverDisplayLTStatusSupportCallback;,
        Lvendor/lge/hardware/accessory/V1_0/IAccessory$isCoverDisplayLEDStatusSupportCallback;,
        Lvendor/lge/hardware/accessory/V1_0/IAccessory$isCoverDisplayCableSupportCallback;,
        Lvendor/lge/hardware/accessory/V1_0/IAccessory$isCoverDisplayButtonStatusSupportCallback;,
        Lvendor/lge/hardware/accessory/V1_0/IAccessory$getSmartCoverCallback;,
        Lvendor/lge/hardware/accessory/V1_0/IAccessory$getPenStatusCallback;,
        Lvendor/lge/hardware/accessory/V1_0/IAccessory$getNFCCoverCallback;,
        Lvendor/lge/hardware/accessory/V1_0/IAccessory$getKickStandCallback;,
        Lvendor/lge/hardware/accessory/V1_0/IAccessory$getFolderStatusCallback;,
        Lvendor/lge/hardware/accessory/V1_0/IAccessory$getCoverDisplayLTStatusCallback;,
        Lvendor/lge/hardware/accessory/V1_0/IAccessory$getCoverDisplayCallback;,
        Lvendor/lge/hardware/accessory/V1_0/IAccessory$getCoverDisplayCableStatusCallback;,
        Lvendor/lge/hardware/accessory/V1_0/IAccessory$getCoverDisplayButtonStatusCallback;
    }
.end annotation


# static fields
.field public static final kInterfaceName:Ljava/lang/String; = "vendor.lge.hardware.accessory@1.0::IAccessory"


# virtual methods
.method public abstract DoCoverFirmwareUpgrade(Z)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract asBinder()Landroid/os/IHwBinder;
.end method

.method public abstract debug(Landroid/os/NativeHandle;Ljava/util/ArrayList;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/NativeHandle;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract getCoverDisplay(Lvendor/lge/hardware/accessory/V1_0/IAccessory$getCoverDisplayCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract getCoverDisplayButtonStatus(Lvendor/lge/hardware/accessory/V1_0/IAccessory$getCoverDisplayButtonStatusCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract getCoverDisplayCableStatus(Lvendor/lge/hardware/accessory/V1_0/IAccessory$getCoverDisplayCableStatusCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract getCoverDisplayLTStatus(Lvendor/lge/hardware/accessory/V1_0/IAccessory$getCoverDisplayLTStatusCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract getDebugInfo()Landroid/hidl/base/V1_0/DebugInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract getFolderStatus(Lvendor/lge/hardware/accessory/V1_0/IAccessory$getFolderStatusCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract getHashChain()Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "[B>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract getKickStand(Lvendor/lge/hardware/accessory/V1_0/IAccessory$getKickStandCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract getNFCCover(Lvendor/lge/hardware/accessory/V1_0/IAccessory$getNFCCoverCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract getPenStatus(Lvendor/lge/hardware/accessory/V1_0/IAccessory$getPenStatusCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract getSmartCover(Lvendor/lge/hardware/accessory/V1_0/IAccessory$getSmartCoverCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract interfaceChain()Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract interfaceDescriptor()Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract isCoverDisplayButtonStatusSupport(Lvendor/lge/hardware/accessory/V1_0/IAccessory$isCoverDisplayButtonStatusSupportCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract isCoverDisplayCableSupport(Lvendor/lge/hardware/accessory/V1_0/IAccessory$isCoverDisplayCableSupportCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract isCoverDisplayLEDStatusSupport(Lvendor/lge/hardware/accessory/V1_0/IAccessory$isCoverDisplayLEDStatusSupportCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract isCoverDisplayLTStatusSupport(Lvendor/lge/hardware/accessory/V1_0/IAccessory$isCoverDisplayLTStatusSupportCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract isCoverDisplaySupport(Lvendor/lge/hardware/accessory/V1_0/IAccessory$isCoverDisplaySupportCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract isFolderStatusSupport(Lvendor/lge/hardware/accessory/V1_0/IAccessory$isFolderStatusSupportCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract isKickStandSupport(Lvendor/lge/hardware/accessory/V1_0/IAccessory$isKickStandSupportCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract isNFCCoverSupport(Lvendor/lge/hardware/accessory/V1_0/IAccessory$isNFCCoverSupportCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract isPenStatusSupport(Lvendor/lge/hardware/accessory/V1_0/IAccessory$isPenStatusSupportCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract isSmartCoverSupport(Lvendor/lge/hardware/accessory/V1_0/IAccessory$isSmartCoverSupportCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract notifySyspropsChanged()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract ping()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract setCoverDisplayButtonStatus(ZZ)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract setCoverDisplayLEDStatus(Z)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract setHALInstrumentation()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract unlinkToDeath(Landroid/os/IHwBinder$DeathRecipient;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
