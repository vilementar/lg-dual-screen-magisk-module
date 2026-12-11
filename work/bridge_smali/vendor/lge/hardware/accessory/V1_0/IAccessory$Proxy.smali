.class public final Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;
.super Ljava/lang/Object;
.source "IAccessory.java"

# interfaces
.implements Lvendor/lge/hardware/accessory/V1_0/IAccessory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/lge/hardware/accessory/V1_0/IAccessory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Proxy"
.end annotation


# instance fields
.field private mRemote:Landroid/os/IHwBinder;


# direct methods
.method public constructor <init>(Landroid/os/IHwBinder;)V
    .registers 3

    .line 241
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 242
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object v0, p1

    check-cast v0, Landroid/os/IHwBinder;

    iput-object p1, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    .line 243
    return-void
.end method


# virtual methods
.method public DoCoverFirmwareUpgrade(Z)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 404
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 405
    const-string v1, "vendor.lge.hardware.accessory@1.0::IAccessory"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 406
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeBool(Z)V

    .line 407
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 409
    :try_start_12
    iget-object v1, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0x9

    const/4 v3, 0x0

    invoke-interface {v1, v2, v0, p1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 410
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 411
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 412
    invoke-virtual {p1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0
    :try_end_24
    .catchall {:try_start_12 .. :try_end_24} :catchall_29

    .line 413
    nop

    .line 415
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 413
    return v0

    .line 415
    :catchall_29
    move-exception v0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 416
    throw v0
.end method

.method public asBinder()Landroid/os/IHwBinder;
    .registers 2

    .line 247
    iget-object v0, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    return-object v0
.end method

.method public debug(Landroid/os/NativeHandle;Ljava/util/ArrayList;)V
    .registers 6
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

    .line 659
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 660
    const-string v1, "android.hidl.base@1.0::IBase"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 661
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeNativeHandle(Landroid/os/NativeHandle;)V

    .line 662
    invoke-virtual {v0, p2}, Landroid/os/HwParcel;->writeStringVector(Ljava/util/ArrayList;)V

    .line 663
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 665
    :try_start_15
    iget-object p2, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    const v1, 0xf444247

    const/4 v2, 0x0

    invoke-interface {p2, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 666
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 667
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V
    :try_end_24
    .catchall {:try_start_15 .. :try_end_24} :catchall_29

    .line 669
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 670
    nop

    .line 671
    return-void

    .line 669
    :catchall_29
    move-exception p2

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 670
    throw p2
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 259
    invoke-static {p0, p1}, Landroid/os/HidlSupport;->interfacesEqual(Landroid/os/IHwInterface;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public getCoverDisplay(Lvendor/lge/hardware/accessory/V1_0/IAccessory$getCoverDisplayCallback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 353
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 354
    const-string v1, "vendor.lge.hardware.accessory@1.0::IAccessory"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 355
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 357
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 v3, 0x6

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 358
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 359
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 360
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 361
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v2

    .line 362
    invoke-interface {p1, v0, v2}, Lvendor/lge/hardware/accessory/V1_0/IAccessory$getCoverDisplayCallback;->onValues(II)V
    :try_end_27
    .catchall {:try_start_f .. :try_end_27} :catchall_2c

    .line 364
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 365
    nop

    .line 366
    return-void

    .line 364
    :catchall_2c
    move-exception p1

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 365
    throw p1
.end method

.method public getCoverDisplayButtonStatus(Lvendor/lge/hardware/accessory/V1_0/IAccessory$getCoverDisplayButtonStatusCallback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 387
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 388
    const-string v1, "vendor.lge.hardware.accessory@1.0::IAccessory"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 389
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 391
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v3, 0x8

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 392
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 393
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 394
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 395
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v2

    .line 396
    invoke-interface {p1, v0, v2}, Lvendor/lge/hardware/accessory/V1_0/IAccessory$getCoverDisplayButtonStatusCallback;->onValues(II)V
    :try_end_28
    .catchall {:try_start_f .. :try_end_28} :catchall_2d

    .line 398
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 399
    nop

    .line 400
    return-void

    .line 398
    :catchall_2d
    move-exception p1

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 399
    throw p1
.end method

.method public getCoverDisplayCableStatus(Lvendor/lge/hardware/accessory/V1_0/IAccessory$getCoverDisplayCableStatusCallback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 456
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 457
    const-string v1, "vendor.lge.hardware.accessory@1.0::IAccessory"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 458
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 460
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v3, 0xc

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 461
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 462
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 463
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 464
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v2

    .line 465
    invoke-interface {p1, v0, v2}, Lvendor/lge/hardware/accessory/V1_0/IAccessory$getCoverDisplayCableStatusCallback;->onValues(II)V
    :try_end_28
    .catchall {:try_start_f .. :try_end_28} :catchall_2d

    .line 467
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 468
    nop

    .line 469
    return-void

    .line 467
    :catchall_2d
    move-exception p1

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 468
    throw p1
.end method

.method public getCoverDisplayLTStatus(Lvendor/lge/hardware/accessory/V1_0/IAccessory$getCoverDisplayLTStatusCallback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 370
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 371
    const-string v1, "vendor.lge.hardware.accessory@1.0::IAccessory"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 372
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 374
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 v3, 0x7

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 375
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 376
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 377
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 378
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v2

    .line 379
    invoke-interface {p1, v0, v2}, Lvendor/lge/hardware/accessory/V1_0/IAccessory$getCoverDisplayLTStatusCallback;->onValues(II)V
    :try_end_27
    .catchall {:try_start_f .. :try_end_27} :catchall_2c

    .line 381
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 382
    nop

    .line 383
    return-void

    .line 381
    :catchall_2c
    move-exception p1

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 382
    throw p1
.end method

.method public getDebugInfo()Landroid/hidl/base/V1_0/DebugInfo;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 751
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 752
    const-string v1, "android.hidl.base@1.0::IBase"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 753
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 755
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    const v3, 0xf524546

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 756
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 757
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 758
    new-instance v0, Landroid/hidl/base/V1_0/DebugInfo;

    invoke-direct {v0}, Landroid/hidl/base/V1_0/DebugInfo;-><init>()V

    .line 759
    invoke-virtual {v0, v1}, Landroid/hidl/base/V1_0/DebugInfo;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_26
    .catchall {:try_start_f .. :try_end_26} :catchall_2b

    .line 760
    nop

    .line 762
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 760
    return-object v0

    .line 762
    :catchall_2b
    move-exception v0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 763
    throw v0
.end method

.method public getFolderStatus(Lvendor/lge/hardware/accessory/V1_0/IAccessory$getFolderStatusCallback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 319
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 320
    const-string v1, "vendor.lge.hardware.accessory@1.0::IAccessory"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 321
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 323
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 v3, 0x4

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 324
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 325
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 326
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 327
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v2

    .line 328
    invoke-interface {p1, v0, v2}, Lvendor/lge/hardware/accessory/V1_0/IAccessory$getFolderStatusCallback;->onValues(II)V
    :try_end_27
    .catchall {:try_start_f .. :try_end_27} :catchall_2c

    .line 330
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 331
    nop

    .line 332
    return-void

    .line 330
    :catchall_2c
    move-exception p1

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 331
    throw p1
.end method

.method public getHashChain()Ljava/util/ArrayList;
    .registers 13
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

    .line 691
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 692
    const-string v1, "android.hidl.base@1.0::IBase"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 693
    new-instance v2, Landroid/os/HwParcel;

    invoke-direct {v2}, Landroid/os/HwParcel;-><init>()V

    .line 695
    :try_start_f
    iget-object v1, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    const v3, 0xf485348

    const/4 v10, 0x0

    invoke-interface {v1, v3, v0, v2, v10}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 696
    invoke-virtual {v2}, Landroid/os/HwParcel;->verifySuccess()V

    .line 697
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 698
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 699
    const-wide/16 v3, 0x10

    invoke-virtual {v2, v3, v4}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v1

    .line 700
    const-wide/16 v3, 0x8

    invoke-virtual {v1, v3, v4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v11

    .line 701
    mul-int/lit8 v3, v11, 0x20

    int-to-long v3, v3

    invoke-virtual {v1}, Landroid/os/HwBlob;->handle()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    const/4 v9, 0x1

    invoke-virtual/range {v2 .. v9}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object v1

    .line 702
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 703
    nop

    :goto_41
    if-ge v10, v11, :cond_53

    .line 704
    const/16 v3, 0x20

    new-array v4, v3, [B

    .line 705
    mul-int/lit8 v5, v10, 0x20

    int-to-long v5, v5

    .line 706
    invoke-virtual {v1, v5, v6, v4, v3}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    .line 707
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 703
    add-int/lit8 v10, v10, 0x1

    goto :goto_41

    .line 709
    :cond_53
    invoke-virtual {v2}, Landroid/os/HwParcel;->release()V
    :try_end_56
    .catchall {:try_start_f .. :try_end_56} :catchall_57

    .line 710
    return-object v0

    .line 711
    :catchall_57
    move-exception v0

    .line 712
    invoke-virtual {v2}, Landroid/os/HwParcel;->release()V

    .line 713
    goto :goto_5d

    :goto_5c
    throw v0

    :goto_5d
    goto :goto_5c
.end method

.method public getKickStand(Lvendor/lge/hardware/accessory/V1_0/IAccessory$getKickStandCallback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 302
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 303
    const-string v1, "vendor.lge.hardware.accessory@1.0::IAccessory"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 304
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 306
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 v3, 0x3

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 307
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 308
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 309
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 310
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v2

    .line 311
    invoke-interface {p1, v0, v2}, Lvendor/lge/hardware/accessory/V1_0/IAccessory$getKickStandCallback;->onValues(II)V
    :try_end_27
    .catchall {:try_start_f .. :try_end_27} :catchall_2c

    .line 313
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 314
    nop

    .line 315
    return-void

    .line 313
    :catchall_2c
    move-exception p1

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 314
    throw p1
.end method

.method public getNFCCover(Lvendor/lge/hardware/accessory/V1_0/IAccessory$getNFCCoverCallback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 336
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 337
    const-string v1, "vendor.lge.hardware.accessory@1.0::IAccessory"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 338
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 340
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 v3, 0x5

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 341
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 342
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 343
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 344
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v2

    .line 345
    invoke-interface {p1, v0, v2}, Lvendor/lge/hardware/accessory/V1_0/IAccessory$getNFCCoverCallback;->onValues(II)V
    :try_end_27
    .catchall {:try_start_f .. :try_end_27} :catchall_2c

    .line 347
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 348
    nop

    .line 349
    return-void

    .line 347
    :catchall_2c
    move-exception p1

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 348
    throw p1
.end method

.method public getPenStatus(Lvendor/lge/hardware/accessory/V1_0/IAccessory$getPenStatusCallback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 285
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 286
    const-string v1, "vendor.lge.hardware.accessory@1.0::IAccessory"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 287
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 289
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 290
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 291
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 292
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 293
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v2

    .line 294
    invoke-interface {p1, v0, v2}, Lvendor/lge/hardware/accessory/V1_0/IAccessory$getPenStatusCallback;->onValues(II)V
    :try_end_27
    .catchall {:try_start_f .. :try_end_27} :catchall_2c

    .line 296
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 297
    nop

    .line 298
    return-void

    .line 296
    :catchall_2c
    move-exception p1

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 297
    throw p1
.end method

.method public getSmartCover(Lvendor/lge/hardware/accessory/V1_0/IAccessory$getSmartCoverCallback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 268
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 269
    const-string v1, "vendor.lge.hardware.accessory@1.0::IAccessory"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 270
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 272
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 273
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 274
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 275
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 276
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v2

    .line 277
    invoke-interface {p1, v0, v2}, Lvendor/lge/hardware/accessory/V1_0/IAccessory$getSmartCoverCallback;->onValues(II)V
    :try_end_27
    .catchall {:try_start_f .. :try_end_27} :catchall_2c

    .line 279
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 280
    nop

    .line 281
    return-void

    .line 279
    :catchall_2c
    move-exception p1

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 280
    throw p1
.end method

.method public final hashCode()I
    .registers 2

    .line 263
    invoke-virtual {p0}, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->asBinder()Landroid/os/IHwBinder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public interfaceChain()Ljava/util/ArrayList;
    .registers 6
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

    .line 643
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 644
    const-string v1, "android.hidl.base@1.0::IBase"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 645
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 647
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    const v3, 0xf43484e

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 648
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 649
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 650
    invoke-virtual {v1}, Landroid/os/HwParcel;->readStringVector()Ljava/util/ArrayList;

    move-result-object v0
    :try_end_22
    .catchall {:try_start_f .. :try_end_22} :catchall_27

    .line 651
    nop

    .line 653
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 651
    return-object v0

    .line 653
    :catchall_27
    move-exception v0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 654
    throw v0
.end method

.method public interfaceDescriptor()Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 675
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 676
    const-string v1, "android.hidl.base@1.0::IBase"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 677
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 679
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    const v3, 0xf445343

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 680
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 681
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 682
    invoke-virtual {v1}, Landroid/os/HwParcel;->readString()Ljava/lang/String;

    move-result-object v0
    :try_end_22
    .catchall {:try_start_f .. :try_end_22} :catchall_27

    .line 683
    nop

    .line 685
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 683
    return-object v0

    .line 685
    :catchall_27
    move-exception v0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 686
    throw v0
.end method

.method public isCoverDisplayButtonStatusSupport(Lvendor/lge/hardware/accessory/V1_0/IAccessory$isCoverDisplayButtonStatusSupportCallback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 592
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 593
    const-string v1, "vendor.lge.hardware.accessory@1.0::IAccessory"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 594
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 596
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v3, 0x14

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 597
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 598
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 599
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 600
    invoke-virtual {v1}, Landroid/os/HwParcel;->readBool()Z

    move-result v2

    .line 601
    invoke-interface {p1, v0, v2}, Lvendor/lge/hardware/accessory/V1_0/IAccessory$isCoverDisplayButtonStatusSupportCallback;->onValues(IZ)V
    :try_end_28
    .catchall {:try_start_f .. :try_end_28} :catchall_2d

    .line 603
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 604
    nop

    .line 605
    return-void

    .line 603
    :catchall_2d
    move-exception p1

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 604
    throw p1
.end method

.method public isCoverDisplayCableSupport(Lvendor/lge/hardware/accessory/V1_0/IAccessory$isCoverDisplayCableSupportCallback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 626
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 627
    const-string v1, "vendor.lge.hardware.accessory@1.0::IAccessory"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 628
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 630
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v3, 0x16

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 631
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 632
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 633
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 634
    invoke-virtual {v1}, Landroid/os/HwParcel;->readBool()Z

    move-result v2

    .line 635
    invoke-interface {p1, v0, v2}, Lvendor/lge/hardware/accessory/V1_0/IAccessory$isCoverDisplayCableSupportCallback;->onValues(IZ)V
    :try_end_28
    .catchall {:try_start_f .. :try_end_28} :catchall_2d

    .line 637
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 638
    nop

    .line 639
    return-void

    .line 637
    :catchall_2d
    move-exception p1

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 638
    throw p1
.end method

.method public isCoverDisplayLEDStatusSupport(Lvendor/lge/hardware/accessory/V1_0/IAccessory$isCoverDisplayLEDStatusSupportCallback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 609
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 610
    const-string v1, "vendor.lge.hardware.accessory@1.0::IAccessory"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 611
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 613
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v3, 0x15

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 614
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 615
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 616
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 617
    invoke-virtual {v1}, Landroid/os/HwParcel;->readBool()Z

    move-result v2

    .line 618
    invoke-interface {p1, v0, v2}, Lvendor/lge/hardware/accessory/V1_0/IAccessory$isCoverDisplayLEDStatusSupportCallback;->onValues(IZ)V
    :try_end_28
    .catchall {:try_start_f .. :try_end_28} :catchall_2d

    .line 620
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 621
    nop

    .line 622
    return-void

    .line 620
    :catchall_2d
    move-exception p1

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 621
    throw p1
.end method

.method public isCoverDisplayLTStatusSupport(Lvendor/lge/hardware/accessory/V1_0/IAccessory$isCoverDisplayLTStatusSupportCallback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 575
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 576
    const-string v1, "vendor.lge.hardware.accessory@1.0::IAccessory"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 577
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 579
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v3, 0x13

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 580
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 581
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 582
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 583
    invoke-virtual {v1}, Landroid/os/HwParcel;->readBool()Z

    move-result v2

    .line 584
    invoke-interface {p1, v0, v2}, Lvendor/lge/hardware/accessory/V1_0/IAccessory$isCoverDisplayLTStatusSupportCallback;->onValues(IZ)V
    :try_end_28
    .catchall {:try_start_f .. :try_end_28} :catchall_2d

    .line 586
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 587
    nop

    .line 588
    return-void

    .line 586
    :catchall_2d
    move-exception p1

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 587
    throw p1
.end method

.method public isCoverDisplaySupport(Lvendor/lge/hardware/accessory/V1_0/IAccessory$isCoverDisplaySupportCallback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 558
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 559
    const-string v1, "vendor.lge.hardware.accessory@1.0::IAccessory"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 560
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 562
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v3, 0x12

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 563
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 564
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 565
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 566
    invoke-virtual {v1}, Landroid/os/HwParcel;->readBool()Z

    move-result v2

    .line 567
    invoke-interface {p1, v0, v2}, Lvendor/lge/hardware/accessory/V1_0/IAccessory$isCoverDisplaySupportCallback;->onValues(IZ)V
    :try_end_28
    .catchall {:try_start_f .. :try_end_28} :catchall_2d

    .line 569
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 570
    nop

    .line 571
    return-void

    .line 569
    :catchall_2d
    move-exception p1

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 570
    throw p1
.end method

.method public isFolderStatusSupport(Lvendor/lge/hardware/accessory/V1_0/IAccessory$isFolderStatusSupportCallback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 524
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 525
    const-string v1, "vendor.lge.hardware.accessory@1.0::IAccessory"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 526
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 528
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v3, 0x10

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 529
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 530
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 531
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 532
    invoke-virtual {v1}, Landroid/os/HwParcel;->readBool()Z

    move-result v2

    .line 533
    invoke-interface {p1, v0, v2}, Lvendor/lge/hardware/accessory/V1_0/IAccessory$isFolderStatusSupportCallback;->onValues(IZ)V
    :try_end_28
    .catchall {:try_start_f .. :try_end_28} :catchall_2d

    .line 535
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 536
    nop

    .line 537
    return-void

    .line 535
    :catchall_2d
    move-exception p1

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 536
    throw p1
.end method

.method public isKickStandSupport(Lvendor/lge/hardware/accessory/V1_0/IAccessory$isKickStandSupportCallback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 507
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 508
    const-string v1, "vendor.lge.hardware.accessory@1.0::IAccessory"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 509
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 511
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v3, 0xf

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 512
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 513
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 514
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 515
    invoke-virtual {v1}, Landroid/os/HwParcel;->readBool()Z

    move-result v2

    .line 516
    invoke-interface {p1, v0, v2}, Lvendor/lge/hardware/accessory/V1_0/IAccessory$isKickStandSupportCallback;->onValues(IZ)V
    :try_end_28
    .catchall {:try_start_f .. :try_end_28} :catchall_2d

    .line 518
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 519
    nop

    .line 520
    return-void

    .line 518
    :catchall_2d
    move-exception p1

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 519
    throw p1
.end method

.method public isNFCCoverSupport(Lvendor/lge/hardware/accessory/V1_0/IAccessory$isNFCCoverSupportCallback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 541
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 542
    const-string v1, "vendor.lge.hardware.accessory@1.0::IAccessory"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 543
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 545
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v3, 0x11

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 546
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 547
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 548
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 549
    invoke-virtual {v1}, Landroid/os/HwParcel;->readBool()Z

    move-result v2

    .line 550
    invoke-interface {p1, v0, v2}, Lvendor/lge/hardware/accessory/V1_0/IAccessory$isNFCCoverSupportCallback;->onValues(IZ)V
    :try_end_28
    .catchall {:try_start_f .. :try_end_28} :catchall_2d

    .line 552
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 553
    nop

    .line 554
    return-void

    .line 552
    :catchall_2d
    move-exception p1

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 553
    throw p1
.end method

.method public isPenStatusSupport(Lvendor/lge/hardware/accessory/V1_0/IAccessory$isPenStatusSupportCallback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 490
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 491
    const-string v1, "vendor.lge.hardware.accessory@1.0::IAccessory"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 492
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 494
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v3, 0xe

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 495
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 496
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 497
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 498
    invoke-virtual {v1}, Landroid/os/HwParcel;->readBool()Z

    move-result v2

    .line 499
    invoke-interface {p1, v0, v2}, Lvendor/lge/hardware/accessory/V1_0/IAccessory$isPenStatusSupportCallback;->onValues(IZ)V
    :try_end_28
    .catchall {:try_start_f .. :try_end_28} :catchall_2d

    .line 501
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 502
    nop

    .line 503
    return-void

    .line 501
    :catchall_2d
    move-exception p1

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 502
    throw p1
.end method

.method public isSmartCoverSupport(Lvendor/lge/hardware/accessory/V1_0/IAccessory$isSmartCoverSupportCallback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 473
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 474
    const-string v1, "vendor.lge.hardware.accessory@1.0::IAccessory"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 475
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 477
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v3, 0xd

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 478
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 479
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 480
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 481
    invoke-virtual {v1}, Landroid/os/HwParcel;->readBool()Z

    move-result v2

    .line 482
    invoke-interface {p1, v0, v2}, Lvendor/lge/hardware/accessory/V1_0/IAccessory$isSmartCoverSupportCallback;->onValues(IZ)V
    :try_end_28
    .catchall {:try_start_f .. :try_end_28} :catchall_2d

    .line 484
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 485
    nop

    .line 486
    return-void

    .line 484
    :catchall_2d
    move-exception p1

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 485
    throw p1
.end method

.method public linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 732
    iget-object v0, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    invoke-interface {v0, p1, p2, p3}, Landroid/os/IHwBinder;->linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z

    move-result p1

    return p1
.end method

.method public notifySyspropsChanged()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 768
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 769
    const-string v1, "android.hidl.base@1.0::IBase"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 770
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 772
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    const v3, 0xf535953

    const/4 v4, 0x1

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 773
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V
    :try_end_1b
    .catchall {:try_start_f .. :try_end_1b} :catchall_20

    .line 775
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 776
    nop

    .line 777
    return-void

    .line 775
    :catchall_20
    move-exception v0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 776
    throw v0
.end method

.method public ping()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 737
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 738
    const-string v1, "android.hidl.base@1.0::IBase"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 739
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 741
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    const v3, 0xf504e47

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 742
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 743
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V
    :try_end_1e
    .catchall {:try_start_f .. :try_end_1e} :catchall_23

    .line 745
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 746
    nop

    .line 747
    return-void

    .line 745
    :catchall_23
    move-exception v0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 746
    throw v0
.end method

.method public setCoverDisplayButtonStatus(ZZ)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 421
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 422
    const-string v1, "vendor.lge.hardware.accessory@1.0::IAccessory"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 423
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeBool(Z)V

    .line 424
    invoke-virtual {v0, p2}, Landroid/os/HwParcel;->writeBool(Z)V

    .line 425
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 427
    :try_start_15
    iget-object p2, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v1, 0xa

    const/4 v2, 0x0

    invoke-interface {p2, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 428
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 429
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 430
    invoke-virtual {p1}, Landroid/os/HwParcel;->readInt32()I

    move-result p2
    :try_end_27
    .catchall {:try_start_15 .. :try_end_27} :catchall_2c

    .line 431
    nop

    .line 433
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 431
    return p2

    .line 433
    :catchall_2c
    move-exception p2

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 434
    throw p2
.end method

.method public setCoverDisplayLEDStatus(Z)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 439
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 440
    const-string v1, "vendor.lge.hardware.accessory@1.0::IAccessory"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 441
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeBool(Z)V

    .line 442
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 444
    :try_start_12
    iget-object v1, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0xb

    const/4 v3, 0x0

    invoke-interface {v1, v2, v0, p1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 445
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 446
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 447
    invoke-virtual {p1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0
    :try_end_24
    .catchall {:try_start_12 .. :try_end_24} :catchall_29

    .line 448
    nop

    .line 450
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 448
    return v0

    .line 450
    :catchall_29
    move-exception v0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 451
    throw v0
.end method

.method public setHALInstrumentation()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 719
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 720
    const-string v1, "android.hidl.base@1.0::IBase"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 721
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 723
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    const v3, 0xf494e54

    const/4 v4, 0x1

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 724
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V
    :try_end_1b
    .catchall {:try_start_f .. :try_end_1b} :catchall_20

    .line 726
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 727
    nop

    .line 728
    return-void

    .line 726
    :catchall_20
    move-exception v0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 727
    throw v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 252
    :try_start_0
    invoke-virtual {p0}, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->interfaceDescriptor()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "@Proxy"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_17
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_17} :catch_18

    return-object v0

    .line 253
    :catch_18
    move-exception v0

    .line 254
    const-string v0, "[class or subclass of vendor.lge.hardware.accessory@1.0::IAccessory]@Proxy"

    return-object v0
.end method

.method public unlinkToDeath(Landroid/os/IHwBinder$DeathRecipient;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 781
    iget-object v0, p0, Lvendor/lge/hardware/accessory/V1_0/IAccessory$Proxy;->mRemote:Landroid/os/IHwBinder;

    invoke-interface {v0, p1}, Landroid/os/IHwBinder;->unlinkToDeath(Landroid/os/IHwBinder$DeathRecipient;)Z

    move-result p1

    return p1
.end method
