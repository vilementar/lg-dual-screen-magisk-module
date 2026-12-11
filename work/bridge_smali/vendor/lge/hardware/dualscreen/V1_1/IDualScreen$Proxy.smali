.class public final Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;
.super Ljava/lang/Object;
.source "IDualScreen.java"

# interfaces
.implements Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen;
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

    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 118
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object v0, p1

    check-cast v0, Landroid/os/IHwBinder;

    iput-object p1, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    .line 119
    return-void
.end method


# virtual methods
.method public DoDelta()I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 291
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 292
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 293
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 295
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v3, 0xa

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 296
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 297
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 298
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0
    :try_end_21
    .catchall {:try_start_f .. :try_end_21} :catchall_26

    .line 299
    nop

    .line 301
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 299
    return v0

    .line 301
    :catchall_26
    move-exception v0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 302
    throw v0
.end method

.method public DoRawdata()I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 275
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 276
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 277
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 279
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v3, 0x9

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 280
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 281
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 282
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0
    :try_end_21
    .catchall {:try_start_f .. :try_end_21} :catchall_26

    .line 283
    nop

    .line 285
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 283
    return v0

    .line 285
    :catchall_26
    move-exception v0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 286
    throw v0
.end method

.method public DoTouchFirmwareUpgrade()I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 357
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 358
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 359
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 361
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v3, 0xe

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 362
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 363
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 364
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0
    :try_end_21
    .catchall {:try_start_f .. :try_end_21} :catchall_26

    .line 365
    nop

    .line 367
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 365
    return v0

    .line 367
    :catchall_26
    move-exception v0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 368
    throw v0
.end method

.method public DoTouchReset()I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 307
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 308
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 309
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 311
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v3, 0xb

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 312
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 313
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 314
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0
    :try_end_21
    .catchall {:try_start_f .. :try_end_21} :catchall_26

    .line 315
    nop

    .line 317
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 315
    return v0

    .line 317
    :catchall_26
    move-exception v0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 318
    throw v0
.end method

.method public asBinder()Landroid/os/IHwBinder;
    .registers 2

    .line 123
    iget-object v0, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    return-object v0
.end method

.method public cancelFirmwareUpgrade()I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 242
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 243
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 244
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 246
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 v3, 0x7

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 247
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 248
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 249
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0
    :try_end_20
    .catchall {:try_start_f .. :try_end_20} :catchall_25

    .line 250
    nop

    .line 252
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 250
    return v0

    .line 252
    :catchall_25
    move-exception v0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 253
    throw v0
.end method

.method public checkFirmwareVersion()I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 161
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 162
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 163
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 165
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 166
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 167
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 168
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0
    :try_end_20
    .catchall {:try_start_f .. :try_end_20} :catchall_25

    .line 169
    nop

    .line 171
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 169
    return v0

    .line 171
    :catchall_25
    move-exception v0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 172
    throw v0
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

    .line 799
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 800
    const-string v1, "android.hidl.base@1.0::IBase"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 801
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeNativeHandle(Landroid/os/NativeHandle;)V

    .line 802
    invoke-virtual {v0, p2}, Landroid/os/HwParcel;->writeStringVector(Ljava/util/ArrayList;)V

    .line 803
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 805
    :try_start_15
    iget-object p2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const v1, 0xf444247

    const/4 v2, 0x0

    invoke-interface {p2, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 806
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 807
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V
    :try_end_24
    .catchall {:try_start_15 .. :try_end_24} :catchall_29

    .line 809
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 810
    nop

    .line 811
    return-void

    .line 809
    :catchall_29
    move-exception p2

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 810
    throw p2
.end method

.method public doFirmwareUpgrade()I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 194
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 195
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 196
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 198
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 v3, 0x4

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 199
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 200
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 201
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0
    :try_end_20
    .catchall {:try_start_f .. :try_end_20} :catchall_25

    .line 202
    nop

    .line 204
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 202
    return v0

    .line 204
    :catchall_25
    move-exception v0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 205
    throw v0
.end method

.method public drawSubDisplay(Ljava/util/ArrayList;)I
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 633
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 634
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 635
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeInt32Vector(Ljava/util/ArrayList;)V

    .line 636
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 638
    :try_start_12
    iget-object v1, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0x1e

    const/4 v3, 0x0

    invoke-interface {v1, v2, v0, p1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 639
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 640
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 641
    invoke-virtual {p1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0
    :try_end_24
    .catchall {:try_start_12 .. :try_end_24} :catchall_29

    .line 642
    nop

    .line 644
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 642
    return v0

    .line 644
    :catchall_29
    move-exception v0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 645
    throw v0
.end method

.method public ds_update_state()I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 750
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 751
    const-string v1, "vendor.lge.hardware.dualscreen@1.1::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 752
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 754
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v3, 0x25

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 755
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 756
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 757
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0
    :try_end_21
    .catchall {:try_start_f .. :try_end_21} :catchall_26

    .line 758
    nop

    .line 760
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 758
    return v0

    .line 760
    :catchall_26
    move-exception v0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 761
    throw v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 135
    invoke-static {p0, p1}, Landroid/os/HidlSupport;->interfacesEqual(Landroid/os/IHwInterface;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public getCoverDisplayCutout(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getCoverDisplayCutoutCallback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 472
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 473
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 474
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 476
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v3, 0x15

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 477
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 478
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 479
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 480
    invoke-virtual {v1}, Landroid/os/HwParcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 481
    invoke-interface {p1, v0, v2}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getCoverDisplayCutoutCallback;->onValues(ILjava/lang/String;)V
    :try_end_28
    .catchall {:try_start_f .. :try_end_28} :catchall_2d

    .line 483
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 484
    nop

    .line 485
    return-void

    .line 483
    :catchall_2d
    move-exception p1

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 484
    throw p1
.end method

.method public getDS2Connect()Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 681
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 682
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 683
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 685
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v3, 0x21

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 686
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 687
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 688
    invoke-virtual {v1}, Landroid/os/HwParcel;->readBool()Z

    move-result v0
    :try_end_21
    .catchall {:try_start_f .. :try_end_21} :catchall_26

    .line 689
    nop

    .line 691
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 689
    return v0

    .line 691
    :catchall_26
    move-exception v0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 692
    throw v0
.end method

.method public getDS2Status(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getDS2StatusCallback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 563
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 564
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 565
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 567
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v3, 0x1a

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 568
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 569
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 570
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 571
    new-instance v2, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;

    invoke-direct {v2}, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;-><init>()V

    .line 572
    invoke-virtual {v2, v1}, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 573
    invoke-interface {p1, v0, v2}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getDS2StatusCallback;->onValues(ILvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;)V
    :try_end_2c
    .catchall {:try_start_f .. :try_end_2c} :catchall_31

    .line 575
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 576
    nop

    .line 577
    return-void

    .line 575
    :catchall_31
    move-exception p1

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 576
    throw p1
.end method

.method public getDebugInfo()Landroid/hidl/base/V1_0/DebugInfo;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 891
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 892
    const-string v1, "android.hidl.base@1.0::IBase"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 893
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 895
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const v3, 0xf524546

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 896
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 897
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 898
    new-instance v0, Landroid/hidl/base/V1_0/DebugInfo;

    invoke-direct {v0}, Landroid/hidl/base/V1_0/DebugInfo;-><init>()V

    .line 899
    invoke-virtual {v0, v1}, Landroid/hidl/base/V1_0/DebugInfo;->readFromParcel(Landroid/os/HwParcel;)V
    :try_end_26
    .catchall {:try_start_f .. :try_end_26} :catchall_2b

    .line 900
    nop

    .line 902
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 900
    return-object v0

    .line 902
    :catchall_2b
    move-exception v0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 903
    throw v0
.end method

.method public getFirmwareFile(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getFirmwareFileCallback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 177
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 178
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 179
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 181
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 v3, 0x3

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 182
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 183
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 184
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 185
    invoke-virtual {v1}, Landroid/os/HwParcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 186
    invoke-interface {p1, v0, v2}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getFirmwareFileCallback;->onValues(ILjava/lang/String;)V
    :try_end_27
    .catchall {:try_start_f .. :try_end_27} :catchall_2c

    .line 188
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 189
    nop

    .line 190
    return-void

    .line 188
    :catchall_2c
    move-exception p1

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 189
    throw p1
.end method

.method public getFirmwareVersion(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getFirmwareVersionCallback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 144
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 145
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 146
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 148
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 149
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 150
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 151
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 152
    invoke-virtual {v1}, Landroid/os/HwParcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 153
    invoke-interface {p1, v0, v2}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getFirmwareVersionCallback;->onValues(ILjava/lang/String;)V
    :try_end_27
    .catchall {:try_start_f .. :try_end_27} :catchall_2c

    .line 155
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 156
    nop

    .line 157
    return-void

    .line 155
    :catchall_2c
    move-exception p1

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 156
    throw p1
.end method

.method public getGpiopin(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getGpiopinCallback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 323
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 324
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 325
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 327
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v3, 0xc

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 328
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 329
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 330
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 331
    invoke-virtual {v1}, Landroid/os/HwParcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 332
    invoke-interface {p1, v0, v2}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getGpiopinCallback;->onValues(ILjava/lang/String;)V
    :try_end_28
    .catchall {:try_start_f .. :try_end_28} :catchall_2d

    .line 334
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 335
    nop

    .line 336
    return-void

    .line 334
    :catchall_2d
    move-exception p1

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 335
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

    .line 831
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 832
    const-string v1, "android.hidl.base@1.0::IBase"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 833
    new-instance v2, Landroid/os/HwParcel;

    invoke-direct {v2}, Landroid/os/HwParcel;-><init>()V

    .line 835
    :try_start_f
    iget-object v1, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const v3, 0xf485348

    const/4 v10, 0x0

    invoke-interface {v1, v3, v0, v2, v10}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 836
    invoke-virtual {v2}, Landroid/os/HwParcel;->verifySuccess()V

    .line 837
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 838
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 839
    const-wide/16 v3, 0x10

    invoke-virtual {v2, v3, v4}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v1

    .line 840
    const-wide/16 v3, 0x8

    invoke-virtual {v1, v3, v4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v11

    .line 841
    mul-int/lit8 v3, v11, 0x20

    int-to-long v3, v3

    invoke-virtual {v1}, Landroid/os/HwBlob;->handle()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    const/4 v9, 0x1

    invoke-virtual/range {v2 .. v9}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object v1

    .line 842
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 843
    nop

    :goto_41
    if-ge v10, v11, :cond_53

    .line 844
    const/16 v3, 0x20

    new-array v4, v3, [B

    .line 845
    mul-int/lit8 v5, v10, 0x20

    int-to-long v5, v5

    .line 846
    invoke-virtual {v1, v5, v6, v4, v3}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    .line 847
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 843
    add-int/lit8 v10, v10, 0x1

    goto :goto_41

    .line 849
    :cond_53
    invoke-virtual {v2}, Landroid/os/HwParcel;->release()V
    :try_end_56
    .catchall {:try_start_f .. :try_end_56} :catchall_57

    .line 850
    return-object v0

    .line 851
    :catchall_57
    move-exception v0

    .line 852
    invoke-virtual {v2}, Landroid/os/HwParcel;->release()V

    .line 853
    goto :goto_5d

    :goto_5c
    throw v0

    :goto_5d
    goto :goto_5c
.end method

.method public getLPWGSelfTest(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getLPWGSelfTestCallback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 390
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 391
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 392
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 394
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v3, 0x10

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 395
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 396
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 397
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 398
    invoke-virtual {v1}, Landroid/os/HwParcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 399
    invoke-interface {p1, v0, v2}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getLPWGSelfTestCallback;->onValues(ILjava/lang/String;)V
    :try_end_28
    .catchall {:try_start_f .. :try_end_28} :catchall_2d

    .line 401
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 402
    nop

    .line 403
    return-void

    .line 401
    :catchall_2d
    move-exception p1

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 402
    throw p1
.end method

.method public getSelfTest(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getSelfTestCallback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 373
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 374
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 375
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 377
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v3, 0xf

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 378
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 379
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 380
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 381
    invoke-virtual {v1}, Landroid/os/HwParcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 382
    invoke-interface {p1, v0, v2}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getSelfTestCallback;->onValues(ILjava/lang/String;)V
    :try_end_28
    .catchall {:try_start_f .. :try_end_28} :catchall_2d

    .line 384
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 385
    nop

    .line 386
    return-void

    .line 384
    :catchall_2d
    move-exception p1

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 385
    throw p1
.end method

.method public getSubDisplayInfo(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getSubDisplayInfoCallback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 615
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 616
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 617
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 619
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v3, 0x1d

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 620
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 621
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 622
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 623
    new-instance v2, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;

    invoke-direct {v2}, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;-><init>()V

    .line 624
    invoke-virtual {v2, v1}, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;->readFromParcel(Landroid/os/HwParcel;)V

    .line 625
    invoke-interface {p1, v0, v2}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getSubDisplayInfoCallback;->onValues(ILvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;)V
    :try_end_2c
    .catchall {:try_start_f .. :try_end_2c} :catchall_31

    .line 627
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 628
    nop

    .line 629
    return-void

    .line 627
    :catchall_31
    move-exception p1

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 628
    throw p1
.end method

.method public getSubDisplayPowerState(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getSubDisplayPowerStateCallback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 650
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 651
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 652
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 654
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v3, 0x1f

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 655
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 656
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 657
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 658
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v2

    .line 659
    invoke-interface {p1, v0, v2}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getSubDisplayPowerStateCallback;->onValues(II)V
    :try_end_28
    .catchall {:try_start_f .. :try_end_28} :catchall_2d

    .line 661
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 662
    nop

    .line 663
    return-void

    .line 661
    :catchall_2d
    move-exception p1

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 662
    throw p1
.end method

.method public getTestResults()I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 407
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 408
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 409
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 411
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v3, 0x11

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 412
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 413
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 414
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0
    :try_end_21
    .catchall {:try_start_f .. :try_end_21} :catchall_26

    .line 415
    nop

    .line 417
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 415
    return v0

    .line 417
    :catchall_26
    move-exception v0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 418
    throw v0
.end method

.method public getTouchFirmwareVersion(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getTouchFirmwareVersionCallback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 258
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 259
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 260
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 262
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v3, 0x8

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 263
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 264
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 265
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 266
    invoke-virtual {v1}, Landroid/os/HwParcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 267
    invoke-interface {p1, v0, v2}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getTouchFirmwareVersionCallback;->onValues(ILjava/lang/String;)V
    :try_end_28
    .catchall {:try_start_f .. :try_end_28} :catchall_2d

    .line 269
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 270
    nop

    .line 271
    return-void

    .line 269
    :catchall_2d
    move-exception p1

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 270
    throw p1
.end method

.method public goDload()I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 210
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 211
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 212
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 214
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 v3, 0x5

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 215
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 216
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 217
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0
    :try_end_20
    .catchall {:try_start_f .. :try_end_20} :catchall_25

    .line 218
    nop

    .line 220
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 218
    return v0

    .line 220
    :catchall_25
    move-exception v0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 221
    throw v0
.end method

.method public goSTMDload()I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 226
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 227
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 228
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 230
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/4 v3, 0x6

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 231
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 232
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 233
    invoke-virtual {v1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0
    :try_end_20
    .catchall {:try_start_f .. :try_end_20} :catchall_25

    .line 234
    nop

    .line 236
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 234
    return v0

    .line 236
    :catchall_25
    move-exception v0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 237
    throw v0
.end method

.method public final hashCode()I
    .registers 2

    .line 139
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->asBinder()Landroid/os/IHwBinder;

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

    .line 783
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 784
    const-string v1, "android.hidl.base@1.0::IBase"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 785
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 787
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const v3, 0xf43484e

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 788
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 789
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 790
    invoke-virtual {v1}, Landroid/os/HwParcel;->readStringVector()Ljava/util/ArrayList;

    move-result-object v0
    :try_end_22
    .catchall {:try_start_f .. :try_end_22} :catchall_27

    .line 791
    nop

    .line 793
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 791
    return-object v0

    .line 793
    :catchall_27
    move-exception v0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 794
    throw v0
.end method

.method public interfaceDescriptor()Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 815
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 816
    const-string v1, "android.hidl.base@1.0::IBase"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 817
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 819
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const v3, 0xf445343

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 820
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 821
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 822
    invoke-virtual {v1}, Landroid/os/HwParcel;->readString()Ljava/lang/String;

    move-result-object v0
    :try_end_22
    .catchall {:try_start_f .. :try_end_22} :catchall_27

    .line 823
    nop

    .line 825
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 823
    return-object v0

    .line 825
    :catchall_27
    move-exception v0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 826
    throw v0
.end method

.method public linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 872
    iget-object v0, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    invoke-interface {v0, p1, p2, p3}, Landroid/os/IHwBinder;->linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z

    move-result p1

    return p1
.end method

.method public manageAesMode(I)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 733
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 734
    const-string v1, "vendor.lge.hardware.dualscreen@1.1::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 735
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 736
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 738
    :try_start_12
    iget-object v1, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0x24

    const/4 v3, 0x0

    invoke-interface {v1, v2, v0, p1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 739
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 740
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 741
    invoke-virtual {p1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0
    :try_end_24
    .catchall {:try_start_12 .. :try_end_24} :catchall_29

    .line 742
    nop

    .line 744
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 742
    return v0

    .line 744
    :catchall_29
    move-exception v0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 745
    throw v0
.end method

.method public notifySyspropsChanged()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 908
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 909
    const-string v1, "android.hidl.base@1.0::IBase"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 910
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 912
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const v3, 0xf535953

    const/4 v4, 0x1

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 913
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V
    :try_end_1b
    .catchall {:try_start_f .. :try_end_1b} :catchall_20

    .line 915
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 916
    nop

    .line 917
    return-void

    .line 915
    :catchall_20
    move-exception v0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 916
    throw v0
.end method

.method public ping()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 877
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 878
    const-string v1, "android.hidl.base@1.0::IBase"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 879
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 881
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const v3, 0xf504e47

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 882
    invoke-virtual {v1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 883
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V
    :try_end_1e
    .catchall {:try_start_f .. :try_end_1e} :catchall_23

    .line 885
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 886
    nop

    .line 887
    return-void

    .line 885
    :catchall_23
    move-exception v0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 886
    throw v0
.end method

.method public sendAtCommand(Ljava/lang/String;Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenAtCallback;Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$sendAtCommandCallback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 697
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 698
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 699
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeString(Ljava/lang/String;)V

    .line 700
    if-nez p2, :cond_11

    const/4 p1, 0x0

    goto :goto_15

    :cond_11
    invoke-interface {p2}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenAtCallback;->asBinder()Landroid/os/IHwBinder;

    move-result-object p1

    :goto_15
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeStrongBinder(Landroid/os/IHwBinder;)V

    .line 701
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 703
    :try_start_1d
    iget-object p2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v1, 0x22

    const/4 v2, 0x0

    invoke-interface {p2, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 704
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 705
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 706
    invoke-virtual {p1}, Landroid/os/HwParcel;->readInt32()I

    move-result p2

    .line 707
    invoke-virtual {p1}, Landroid/os/HwParcel;->readString()Ljava/lang/String;

    move-result-object v0

    .line 708
    invoke-interface {p3, p2, v0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$sendAtCommandCallback;->onValues(ILjava/lang/String;)V
    :try_end_36
    .catchall {:try_start_1d .. :try_end_36} :catchall_3b

    .line 710
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 711
    nop

    .line 712
    return-void

    .line 710
    :catchall_3b
    move-exception p2

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 711
    throw p2
.end method

.method public setAesMode(I)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 716
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 717
    const-string v1, "vendor.lge.hardware.dualscreen@1.1::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 718
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 719
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 721
    :try_start_12
    iget-object v1, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0x23

    const/4 v3, 0x0

    invoke-interface {v1, v2, v0, p1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 722
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 723
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 724
    invoke-virtual {p1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0
    :try_end_24
    .catchall {:try_start_12 .. :try_end_24} :catchall_29

    .line 725
    nop

    .line 727
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 725
    return v0

    .line 727
    :catchall_29
    move-exception v0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 728
    throw v0
.end method

.method public setBrightness(I)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 437
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 438
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 439
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 440
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 442
    :try_start_12
    iget-object v1, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0x13

    const/4 v3, 0x0

    invoke-interface {v1, v2, v0, p1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 443
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 444
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 445
    invoke-virtual {p1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0
    :try_end_24
    .catchall {:try_start_12 .. :try_end_24} :catchall_29

    .line 446
    nop

    .line 448
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 446
    return v0

    .line 448
    :catchall_29
    move-exception v0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 449
    throw v0
.end method

.method public setDSBrightnessOffset(I)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 546
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 547
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 548
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 549
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 551
    :try_start_12
    iget-object v1, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0x19

    const/4 v3, 0x0

    invoke-interface {v1, v2, v0, p1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 552
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 553
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 554
    invoke-virtual {p1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0
    :try_end_24
    .catchall {:try_start_12 .. :try_end_24} :catchall_29

    .line 555
    nop

    .line 557
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 555
    return v0

    .line 557
    :catchall_29
    move-exception v0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 558
    throw v0
.end method

.method public setHALInstrumentation()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 859
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 860
    const-string v1, "android.hidl.base@1.0::IBase"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 861
    new-instance v1, Landroid/os/HwParcel;

    invoke-direct {v1}, Landroid/os/HwParcel;-><init>()V

    .line 863
    :try_start_f
    iget-object v2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const v3, 0xf494e54

    const/4 v4, 0x1

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 864
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V
    :try_end_1b
    .catchall {:try_start_f .. :try_end_1b} :catchall_20

    .line 866
    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 867
    nop

    .line 868
    return-void

    .line 866
    :catchall_20
    move-exception v0

    invoke-virtual {v1}, Landroid/os/HwParcel;->release()V

    .line 867
    throw v0
.end method

.method public setLpwgCallback(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenLpwgCallback;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 423
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 424
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 425
    if-nez p1, :cond_e

    const/4 p1, 0x0

    goto :goto_12

    :cond_e
    invoke-interface {p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenLpwgCallback;->asBinder()Landroid/os/IHwBinder;

    move-result-object p1

    :goto_12
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeStrongBinder(Landroid/os/IHwBinder;)V

    .line 426
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 428
    :try_start_1a
    iget-object v1, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0x12

    const/4 v3, 0x1

    invoke-interface {v1, v2, v0, p1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 429
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V
    :try_end_25
    .catchall {:try_start_1a .. :try_end_25} :catchall_2a

    .line 431
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 432
    nop

    .line 433
    return-void

    .line 431
    :catchall_2a
    move-exception v0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 432
    throw v0
.end method

.method public setPowerStatus(ZZ)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 454
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 455
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 456
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeBool(Z)V

    .line 457
    invoke-virtual {v0, p2}, Landroid/os/HwParcel;->writeBool(Z)V

    .line 458
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 460
    :try_start_15
    iget-object p2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v1, 0x14

    const/4 v2, 0x0

    invoke-interface {p2, v1, v0, p1, v2}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 461
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 462
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 463
    invoke-virtual {p1}, Landroid/os/HwParcel;->readInt32()I

    move-result p2
    :try_end_27
    .catchall {:try_start_15 .. :try_end_27} :catchall_2c

    .line 464
    nop

    .line 466
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 464
    return p2

    .line 466
    :catchall_2c
    move-exception p2

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 467
    throw p2
.end method

.method public setRgbTune(IIII)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 489
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 490
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 491
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 492
    invoke-virtual {v0, p2}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 493
    invoke-virtual {v0, p3}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 494
    invoke-virtual {v0, p4}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 495
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 497
    :try_start_1b
    iget-object p2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 p3, 0x16

    const/4 p4, 0x0

    invoke-interface {p2, p3, v0, p1, p4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 498
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 499
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 500
    invoke-virtual {p1}, Landroid/os/HwParcel;->readInt32()I

    move-result p2
    :try_end_2d
    .catchall {:try_start_1b .. :try_end_2d} :catchall_32

    .line 501
    nop

    .line 503
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 501
    return p2

    .line 503
    :catchall_32
    move-exception p2

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 504
    throw p2
.end method

.method public setScreenMode(I)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 509
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 510
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 511
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 512
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 514
    :try_start_12
    iget-object v1, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0x17

    const/4 v3, 0x0

    invoke-interface {v1, v2, v0, p1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 515
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 516
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 517
    invoke-virtual {p1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0
    :try_end_24
    .catchall {:try_start_12 .. :try_end_24} :catchall_29

    .line 518
    nop

    .line 520
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 518
    return v0

    .line 520
    :catchall_29
    move-exception v0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 521
    throw v0
.end method

.method public setScreenTune(IIII)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 526
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 527
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 528
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 529
    invoke-virtual {v0, p2}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 530
    invoke-virtual {v0, p3}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 531
    invoke-virtual {v0, p4}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 532
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 534
    :try_start_1b
    iget-object p2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 p3, 0x18

    const/4 p4, 0x0

    invoke-interface {p2, p3, v0, p1, p4}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 535
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 536
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 537
    invoke-virtual {p1}, Landroid/os/HwParcel;->readInt32()I

    move-result p2
    :try_end_2d
    .catchall {:try_start_1b .. :try_end_2d} :catchall_32

    .line 538
    nop

    .line 540
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 538
    return p2

    .line 540
    :catchall_32
    move-exception p2

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 541
    throw p2
.end method

.method public setStatus(Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 340
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 341
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 342
    invoke-virtual {p1, v0}, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;->writeToParcel(Landroid/os/HwParcel;)V

    .line 343
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 345
    :try_start_12
    iget-object v1, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0xd

    const/4 v3, 0x0

    invoke-interface {v1, v2, v0, p1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 346
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 347
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 348
    invoke-virtual {p1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0
    :try_end_24
    .catchall {:try_start_12 .. :try_end_24} :catchall_29

    .line 349
    nop

    .line 351
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 349
    return v0

    .line 351
    :catchall_29
    move-exception v0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 352
    throw v0
.end method

.method public setSubDisplayBrightness(I)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 581
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 582
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 583
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 584
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 586
    :try_start_12
    iget-object v1, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0x1b

    const/4 v3, 0x0

    invoke-interface {v1, v2, v0, p1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 587
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 588
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 589
    invoke-virtual {p1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0
    :try_end_24
    .catchall {:try_start_12 .. :try_end_24} :catchall_29

    .line 590
    nop

    .line 592
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 590
    return v0

    .line 592
    :catchall_29
    move-exception v0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 593
    throw v0
.end method

.method public setSubDisplayCallback(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenSubDisplayCallback;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 667
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 668
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 669
    if-nez p1, :cond_e

    const/4 p1, 0x0

    goto :goto_12

    :cond_e
    invoke-interface {p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenSubDisplayCallback;->asBinder()Landroid/os/IHwBinder;

    move-result-object p1

    :goto_12
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeStrongBinder(Landroid/os/IHwBinder;)V

    .line 670
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 672
    :try_start_1a
    iget-object v1, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0x20

    const/4 v3, 0x1

    invoke-interface {v1, v2, v0, p1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 673
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V
    :try_end_25
    .catchall {:try_start_1a .. :try_end_25} :catchall_2a

    .line 675
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 676
    nop

    .line 677
    return-void

    .line 675
    :catchall_2a
    move-exception v0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 676
    throw v0
.end method

.method public setSubDisplayPowerState(Z)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 598
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 599
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 600
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeBool(Z)V

    .line 601
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 603
    :try_start_12
    iget-object v1, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0x1c

    const/4 v3, 0x0

    invoke-interface {v1, v2, v0, p1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 604
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 605
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 606
    invoke-virtual {p1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0
    :try_end_24
    .catchall {:try_start_12 .. :try_end_24} :catchall_29

    .line 607
    nop

    .line 609
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 607
    return v0

    .line 609
    :catchall_29
    move-exception v0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 610
    throw v0
.end method

.method public set_touch_perf(Z)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 766
    new-instance v0, Landroid/os/HwParcel;

    invoke-direct {v0}, Landroid/os/HwParcel;-><init>()V

    .line 767
    const-string v1, "vendor.lge.hardware.dualscreen@1.1::IDualScreen"

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 768
    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeBool(Z)V

    .line 769
    new-instance p1, Landroid/os/HwParcel;

    invoke-direct {p1}, Landroid/os/HwParcel;-><init>()V

    .line 771
    :try_start_12
    iget-object v1, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    const/16 v2, 0x26

    const/4 v3, 0x0

    invoke-interface {v1, v2, v0, p1, v3}, Landroid/os/IHwBinder;->transact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V

    .line 772
    invoke-virtual {p1}, Landroid/os/HwParcel;->verifySuccess()V

    .line 773
    invoke-virtual {v0}, Landroid/os/HwParcel;->releaseTemporaryStorage()V

    .line 774
    invoke-virtual {p1}, Landroid/os/HwParcel;->readInt32()I

    move-result v0
    :try_end_24
    .catchall {:try_start_12 .. :try_end_24} :catchall_29

    .line 775
    nop

    .line 777
    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 775
    return v0

    .line 777
    :catchall_29
    move-exception v0

    invoke-virtual {p1}, Landroid/os/HwParcel;->release()V

    .line 778
    throw v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 128
    :try_start_0
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->interfaceDescriptor()Ljava/lang/String;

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

    .line 129
    :catch_18
    move-exception v0

    .line 130
    const-string v0, "[class or subclass of vendor.lge.hardware.dualscreen@1.1::IDualScreen]@Proxy"

    return-object v0
.end method

.method public unlinkToDeath(Landroid/os/IHwBinder$DeathRecipient;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 921
    iget-object v0, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Proxy;->mRemote:Landroid/os/IHwBinder;

    invoke-interface {v0, p1}, Landroid/os/IHwBinder;->unlinkToDeath(Landroid/os/IHwBinder$DeathRecipient;)Z

    move-result p1

    return p1
.end method
