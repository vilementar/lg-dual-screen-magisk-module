.class public abstract Landroid/hardware/display/IDisplayManagerEx$Stub;
.super Landroid/os/Binder;
.source "IDisplayManagerEx.java"

# interfaces
.implements Landroid/hardware/display/IDisplayManagerEx;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/hardware/display/IDisplayManagerEx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/hardware/display/IDisplayManagerEx$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_IsHBMState:I = 0x8

.field static final TRANSACTION_coverPowerOffWithWipingDisplayDevice:I = 0xf

.field static final TRANSACTION_drawSubDisplay:I = 0x16

.field static final TRANSACTION_getALCRate:I = 0x4

.field static final TRANSACTION_getCoverDisplayState:I = 0x10

.field static final TRANSACTION_getCoverMaxBrightness:I = 0x1f

.field static final TRANSACTION_getCurrentBrightnessLevel:I = 0x5

.field static final TRANSACTION_getDisplayCableStatus:I = 0x14

.field static final TRANSACTION_getMainMaxBrightness:I = 0x1e

.field static final TRANSACTION_getSubDisplayInfo:I = 0x15

.field static final TRANSACTION_getSubDisplayPowerState:I = 0x19

.field static final TRANSACTION_getUnderDisplayFingerprintCueAlpha:I = 0x22

.field static final TRANSACTION_getWideScreenMode:I = 0x20

.field static final TRANSACTION_isBacklightDimmingMode:I = 0xb

.field static final TRANSACTION_isCoverDisplayConnectedWithNoError:I = 0x13

.field static final TRANSACTION_registerCoverDisplayEnabledCallback:I = 0x11

.field static final TRANSACTION_registerDsAirDisplayStateCallback:I = 0x23

.field static final TRANSACTION_registerHBMCallback:I = 0x6

.field static final TRANSACTION_registerSubDisplayCallback:I = 0x1a

.field static final TRANSACTION_requestForceMirrorMode:I = 0x25

.field static final TRANSACTION_setBacklightDimmingWhenLowBattery:I = 0xc

.field static final TRANSACTION_setBlackMode:I = 0x3

.field static final TRANSACTION_setColorFadeLevelWithNoPrepare:I = 0x2

.field static final TRANSACTION_setCoverMaxBrightness:I = 0x1d

.field static final TRANSACTION_setDisplayProjection:I = 0x1

.field static final TRANSACTION_setLayerForced:I = 0x9

.field static final TRANSACTION_setMainMaxBrightness:I = 0x1c

.field static final TRANSACTION_setScreenBrightnessForCoverDisplayOverrideFromWindowManager:I = 0xe

.field static final TRANSACTION_setSubDisplayBrightness:I = 0x18

.field static final TRANSACTION_setSubDisplayPowerState:I = 0x17

.field static final TRANSACTION_setTemporaryBrightness:I = 0xa

.field static final TRANSACTION_setTemporaryBrightnessForCoverDisplay:I = 0xd

.field static final TRANSACTION_setWideScreenMode:I = 0x21

.field static final TRANSACTION_unregisterCoverDisplayEnabledCallback:I = 0x12

.field static final TRANSACTION_unregisterDsAirDisplayStateCallback:I = 0x24

.field static final TRANSACTION_unregisterHBMCallback:I = 0x7

.field static final TRANSACTION_unregisterSubDisplayCallback:I = 0x1b


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 300
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 301
    const-string v0, "android.hardware.display.IDisplayManagerEx"

    invoke-virtual {p0, p0, v0}, Landroid/hardware/display/IDisplayManagerEx$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 302
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/hardware/display/IDisplayManagerEx;
    .registers 3

    .line 305
    if-nez p0, :cond_4

    .line 306
    const/4 p0, 0x0

    return-object p0

    .line 308
    :cond_4
    const-string v0, "android.hardware.display.IDisplayManagerEx"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 309
    if-eqz v0, :cond_13

    instance-of v1, v0, Landroid/hardware/display/IDisplayManagerEx;

    if-eqz v1, :cond_13

    .line 310
    check-cast v0, Landroid/hardware/display/IDisplayManagerEx;

    return-object v0

    .line 312
    :cond_13
    new-instance v0, Landroid/hardware/display/IDisplayManagerEx$Stub$Proxy;

    invoke-direct {v0, p0}, Landroid/hardware/display/IDisplayManagerEx$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultTransactionName(I)Ljava/lang/String;
    .registers 1

    .line 321
    packed-switch p0, :pswitch_data_74

    .line 397
    const/4 p0, 0x0

    return-object p0

    .line 395
    :pswitch_5
    const-string p0, "requestForceMirrorMode"

    return-object p0

    .line 393
    :pswitch_8
    const-string p0, "unregisterDsAirDisplayStateCallback"

    return-object p0

    .line 391
    :pswitch_b
    const-string p0, "registerDsAirDisplayStateCallback"

    return-object p0

    .line 389
    :pswitch_e
    const-string p0, "getUnderDisplayFingerprintCueAlpha"

    return-object p0

    .line 387
    :pswitch_11
    const-string p0, "setWideScreenMode"

    return-object p0

    .line 385
    :pswitch_14
    const-string p0, "getWideScreenMode"

    return-object p0

    .line 383
    :pswitch_17
    const-string p0, "getCoverMaxBrightness"

    return-object p0

    .line 381
    :pswitch_1a
    const-string p0, "getMainMaxBrightness"

    return-object p0

    .line 379
    :pswitch_1d
    const-string p0, "setCoverMaxBrightness"

    return-object p0

    .line 377
    :pswitch_20
    const-string p0, "setMainMaxBrightness"

    return-object p0

    .line 375
    :pswitch_23
    const-string p0, "unregisterSubDisplayCallback"

    return-object p0

    .line 373
    :pswitch_26
    const-string p0, "registerSubDisplayCallback"

    return-object p0

    .line 371
    :pswitch_29
    const-string p0, "getSubDisplayPowerState"

    return-object p0

    .line 369
    :pswitch_2c
    const-string p0, "setSubDisplayBrightness"

    return-object p0

    .line 367
    :pswitch_2f
    const-string p0, "setSubDisplayPowerState"

    return-object p0

    .line 365
    :pswitch_32
    const-string p0, "drawSubDisplay"

    return-object p0

    .line 363
    :pswitch_35
    const-string p0, "getSubDisplayInfo"

    return-object p0

    .line 361
    :pswitch_38
    const-string p0, "getDisplayCableStatus"

    return-object p0

    .line 359
    :pswitch_3b
    const-string p0, "isCoverDisplayConnectedWithNoError"

    return-object p0

    .line 357
    :pswitch_3e
    const-string p0, "unregisterCoverDisplayEnabledCallback"

    return-object p0

    .line 355
    :pswitch_41
    const-string p0, "registerCoverDisplayEnabledCallback"

    return-object p0

    .line 353
    :pswitch_44
    const-string p0, "getCoverDisplayState"

    return-object p0

    .line 351
    :pswitch_47
    const-string p0, "coverPowerOffWithWipingDisplayDevice"

    return-object p0

    .line 349
    :pswitch_4a
    const-string p0, "setScreenBrightnessForCoverDisplayOverrideFromWindowManager"

    return-object p0

    .line 347
    :pswitch_4d
    const-string p0, "setTemporaryBrightnessForCoverDisplay"

    return-object p0

    .line 345
    :pswitch_50
    const-string p0, "setBacklightDimmingWhenLowBattery"

    return-object p0

    .line 343
    :pswitch_53
    const-string p0, "isBacklightDimmingMode"

    return-object p0

    .line 341
    :pswitch_56
    const-string p0, "setTemporaryBrightness"

    return-object p0

    .line 339
    :pswitch_59
    const-string p0, "setLayerForced"

    return-object p0

    .line 337
    :pswitch_5c
    const-string p0, "IsHBMState"

    return-object p0

    .line 335
    :pswitch_5f
    const-string p0, "unregisterHBMCallback"

    return-object p0

    .line 333
    :pswitch_62
    const-string p0, "registerHBMCallback"

    return-object p0

    .line 331
    :pswitch_65
    const-string p0, "getCurrentBrightnessLevel"

    return-object p0

    .line 329
    :pswitch_68
    const-string p0, "getALCRate"

    return-object p0

    .line 327
    :pswitch_6b
    const-string p0, "setBlackMode"

    return-object p0

    .line 325
    :pswitch_6e
    const-string p0, "setColorFadeLevelWithNoPrepare"

    return-object p0

    .line 323
    :pswitch_71
    const-string p0, "setDisplayProjection"

    return-object p0

    :pswitch_data_74
    .packed-switch 0x1
        :pswitch_71
        :pswitch_6e
        :pswitch_6b
        :pswitch_68
        :pswitch_65
        :pswitch_62
        :pswitch_5f
        :pswitch_5c
        :pswitch_59
        :pswitch_56
        :pswitch_53
        :pswitch_50
        :pswitch_4d
        :pswitch_4a
        :pswitch_47
        :pswitch_44
        :pswitch_41
        :pswitch_3e
        :pswitch_3b
        :pswitch_38
        :pswitch_35
        :pswitch_32
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 317
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 404
    const-string v0, "android.hardware.display.IDisplayManagerEx"

    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 405
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 407
    :cond_d
    packed-switch p1, :pswitch_data_24e

    .line 412
    packed-switch p1, :pswitch_data_254

    .line 635
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 409
    :pswitch_18
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 410
    return v1

    .line 629
    :pswitch_1c
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 630
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 631
    invoke-virtual {p0, p1}, Landroid/hardware/display/IDisplayManagerEx$Stub;->requestForceMirrorMode(I)V

    .line 632
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 633
    return v1

    .line 623
    :pswitch_2a
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Landroid/hardware/display/IDsAirDisplayStateCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/hardware/display/IDsAirDisplayStateCallback;

    move-result-object p1

    .line 624
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 625
    invoke-virtual {p0, p1}, Landroid/hardware/display/IDisplayManagerEx$Stub;->unregisterDsAirDisplayStateCallback(Landroid/hardware/display/IDsAirDisplayStateCallback;)V

    .line 626
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 627
    return v1

    .line 617
    :pswitch_3c
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Landroid/hardware/display/IDsAirDisplayStateCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/hardware/display/IDsAirDisplayStateCallback;

    move-result-object p1

    .line 618
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 619
    invoke-virtual {p0, p1}, Landroid/hardware/display/IDisplayManagerEx$Stub;->registerDsAirDisplayStateCallback(Landroid/hardware/display/IDsAirDisplayStateCallback;)V

    .line 620
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 621
    return v1

    .line 612
    :pswitch_4e
    invoke-virtual {p0}, Landroid/hardware/display/IDisplayManagerEx$Stub;->getUnderDisplayFingerprintCueAlpha()F

    move-result p1

    .line 613
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 614
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeFloat(F)V

    .line 615
    return v1

    .line 606
    :pswitch_59
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 607
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 608
    invoke-virtual {p0, p1}, Landroid/hardware/display/IDisplayManagerEx$Stub;->setWideScreenMode(Z)V

    .line 609
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 610
    return v1

    .line 601
    :pswitch_67
    invoke-virtual {p0}, Landroid/hardware/display/IDisplayManagerEx$Stub;->getWideScreenMode()Z

    move-result p1

    .line 602
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 603
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 604
    return v1

    .line 596
    :pswitch_72
    invoke-virtual {p0}, Landroid/hardware/display/IDisplayManagerEx$Stub;->getCoverMaxBrightness()I

    move-result p1

    .line 597
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 598
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 599
    return v1

    .line 591
    :pswitch_7d
    invoke-virtual {p0}, Landroid/hardware/display/IDisplayManagerEx$Stub;->getMainMaxBrightness()I

    move-result p1

    .line 592
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 593
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 594
    return v1

    .line 584
    :pswitch_88
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 585
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 586
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 587
    invoke-virtual {p0, p1, p4}, Landroid/hardware/display/IDisplayManagerEx$Stub;->setCoverMaxBrightness(II)V

    .line 588
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 589
    return v1

    .line 577
    :pswitch_9a
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 578
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 579
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 580
    invoke-virtual {p0, p1, p4}, Landroid/hardware/display/IDisplayManagerEx$Stub;->setMainMaxBrightness(II)V

    .line 581
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 582
    return v1

    .line 571
    :pswitch_ac
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 572
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 573
    invoke-virtual {p0, p1}, Landroid/hardware/display/IDisplayManagerEx$Stub;->unregisterSubDisplayCallback(Ljava/lang/String;)V

    .line 574
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 575
    return v1

    .line 564
    :pswitch_ba
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 565
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p4

    invoke-static {p4}, Landroid/hardware/display/ISubDisplayCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/hardware/display/ISubDisplayCallback;

    move-result-object p4

    .line 566
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 567
    invoke-virtual {p0, p1, p4}, Landroid/hardware/display/IDisplayManagerEx$Stub;->registerSubDisplayCallback(Ljava/lang/String;Landroid/hardware/display/ISubDisplayCallback;)V

    .line 568
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 569
    return v1

    .line 559
    :pswitch_d0
    invoke-virtual {p0}, Landroid/hardware/display/IDisplayManagerEx$Stub;->getSubDisplayPowerState()I

    move-result p1

    .line 560
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 561
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 562
    return v1

    .line 553
    :pswitch_db
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 554
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 555
    invoke-virtual {p0, p1}, Landroid/hardware/display/IDisplayManagerEx$Stub;->setSubDisplayBrightness(I)V

    .line 556
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 557
    return v1

    .line 546
    :pswitch_e9
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 547
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 548
    invoke-virtual {p0, p1}, Landroid/hardware/display/IDisplayManagerEx$Stub;->setSubDisplayPowerState(Z)Z

    move-result p1

    .line 549
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 550
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 551
    return v1

    .line 539
    :pswitch_fb
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object p1

    .line 540
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 541
    invoke-virtual {p0, p1}, Landroid/hardware/display/IDisplayManagerEx$Stub;->drawSubDisplay([I)Z

    move-result p1

    .line 542
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 543
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 544
    return v1

    .line 531
    :pswitch_10d
    new-instance p1, Lcom/lge/display/SubDisplayInfo;

    invoke-direct {p1}, Lcom/lge/display/SubDisplayInfo;-><init>()V

    .line 532
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 533
    invoke-virtual {p0, p1}, Landroid/hardware/display/IDisplayManagerEx$Stub;->getSubDisplayInfo(Lcom/lge/display/SubDisplayInfo;)Z

    move-result p2

    .line 534
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 535
    invoke-virtual {p3, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 536
    invoke-virtual {p3, p1, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 537
    return v1

    .line 524
    :pswitch_123
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 525
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 526
    invoke-virtual {p0, p1}, Landroid/hardware/display/IDisplayManagerEx$Stub;->getDisplayCableStatus(Z)I

    move-result p1

    .line 527
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 528
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 529
    return v1

    .line 519
    :pswitch_135
    invoke-virtual {p0}, Landroid/hardware/display/IDisplayManagerEx$Stub;->isCoverDisplayConnectedWithNoError()Z

    move-result p1

    .line 520
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 521
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 522
    return v1

    .line 513
    :pswitch_140
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Landroid/hardware/display/ICoverDisplayEnabledCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/hardware/display/ICoverDisplayEnabledCallback;

    move-result-object p1

    .line 514
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 515
    invoke-virtual {p0, p1}, Landroid/hardware/display/IDisplayManagerEx$Stub;->unregisterCoverDisplayEnabledCallback(Landroid/hardware/display/ICoverDisplayEnabledCallback;)V

    .line 516
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 517
    return v1

    .line 507
    :pswitch_152
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Landroid/hardware/display/ICoverDisplayEnabledCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/hardware/display/ICoverDisplayEnabledCallback;

    move-result-object p1

    .line 508
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 509
    invoke-virtual {p0, p1}, Landroid/hardware/display/IDisplayManagerEx$Stub;->registerCoverDisplayEnabledCallback(Landroid/hardware/display/ICoverDisplayEnabledCallback;)V

    .line 510
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 511
    return v1

    .line 502
    :pswitch_164
    invoke-virtual {p0}, Landroid/hardware/display/IDisplayManagerEx$Stub;->getCoverDisplayState()I

    move-result p1

    .line 503
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 504
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 505
    return v1

    .line 498
    :pswitch_16f
    invoke-virtual {p0}, Landroid/hardware/display/IDisplayManagerEx$Stub;->coverPowerOffWithWipingDisplayDevice()V

    .line 499
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 500
    return v1

    .line 492
    :pswitch_176
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 493
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 494
    invoke-virtual {p0, p1}, Landroid/hardware/display/IDisplayManagerEx$Stub;->setScreenBrightnessForCoverDisplayOverrideFromWindowManager(I)V

    .line 495
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 496
    return v1

    .line 486
    :pswitch_184
    invoke-virtual {p2}, Landroid/os/Parcel;->readFloat()F

    move-result p1

    .line 487
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 488
    invoke-virtual {p0, p1}, Landroid/hardware/display/IDisplayManagerEx$Stub;->setTemporaryBrightnessForCoverDisplay(F)V

    .line 489
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 490
    return v1

    .line 480
    :pswitch_192
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 481
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 482
    invoke-virtual {p0, p1}, Landroid/hardware/display/IDisplayManagerEx$Stub;->setBacklightDimmingWhenLowBattery(I)V

    .line 483
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 484
    return v1

    .line 475
    :pswitch_1a0
    invoke-virtual {p0}, Landroid/hardware/display/IDisplayManagerEx$Stub;->isBacklightDimmingMode()Z

    move-result p1

    .line 476
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 477
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 478
    return v1

    .line 468
    :pswitch_1ab
    invoke-virtual {p2}, Landroid/os/Parcel;->readFloat()F

    move-result p1

    .line 469
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 470
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 471
    invoke-virtual {p0, p1, p4}, Landroid/hardware/display/IDisplayManagerEx$Stub;->setTemporaryBrightness(FI)V

    .line 472
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 473
    return v1

    .line 462
    :pswitch_1bd
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 463
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 464
    invoke-virtual {p0, p1}, Landroid/hardware/display/IDisplayManagerEx$Stub;->setLayerForced(I)V

    .line 465
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 466
    return v1

    .line 457
    :pswitch_1cb
    invoke-virtual {p0}, Landroid/hardware/display/IDisplayManagerEx$Stub;->IsHBMState()Z

    move-result p1

    .line 458
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 459
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 460
    return v1

    .line 451
    :pswitch_1d6
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Landroid/hardware/display/IHBMCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/hardware/display/IHBMCallback;

    move-result-object p1

    .line 452
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 453
    invoke-virtual {p0, p1}, Landroid/hardware/display/IDisplayManagerEx$Stub;->unregisterHBMCallback(Landroid/hardware/display/IHBMCallback;)V

    .line 454
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 455
    return v1

    .line 445
    :pswitch_1e8
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Landroid/hardware/display/IHBMCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/hardware/display/IHBMCallback;

    move-result-object p1

    .line 446
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 447
    invoke-virtual {p0, p1}, Landroid/hardware/display/IDisplayManagerEx$Stub;->registerHBMCallback(Landroid/hardware/display/IHBMCallback;)V

    .line 448
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 449
    return v1

    .line 440
    :pswitch_1fa
    invoke-virtual {p0}, Landroid/hardware/display/IDisplayManagerEx$Stub;->getCurrentBrightnessLevel()I

    move-result p1

    .line 441
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 442
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 443
    return v1

    .line 435
    :pswitch_205
    invoke-virtual {p0}, Landroid/hardware/display/IDisplayManagerEx$Stub;->getALCRate()I

    move-result p1

    .line 436
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 437
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 438
    return v1

    .line 429
    :pswitch_210
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 430
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 431
    invoke-virtual {p0, p1}, Landroid/hardware/display/IDisplayManagerEx$Stub;->setBlackMode(Z)V

    .line 432
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 433
    return v1

    .line 423
    :pswitch_21e
    invoke-virtual {p2}, Landroid/os/Parcel;->readFloat()F

    move-result p1

    .line 424
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 425
    invoke-virtual {p0, p1}, Landroid/hardware/display/IDisplayManagerEx$Stub;->setColorFadeLevelWithNoPrepare(F)V

    .line 426
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 427
    return v1

    .line 414
    :pswitch_22c
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 415
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 416
    sget-object v0, Landroid/graphics/Rect;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Rect;

    .line 417
    sget-object v2, Landroid/graphics/Rect;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Rect;

    .line 418
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 419
    invoke-virtual {p0, p1, p4, v0, v2}, Landroid/hardware/display/IDisplayManagerEx$Stub;->setDisplayProjection(IILandroid/graphics/Rect;Landroid/graphics/Rect;)V

    .line 420
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 421
    return v1

    :pswitch_data_24e
    .packed-switch 0x5f4e5446
        :pswitch_18
    .end packed-switch

    :pswitch_data_254
    .packed-switch 0x1
        :pswitch_22c
        :pswitch_21e
        :pswitch_210
        :pswitch_205
        :pswitch_1fa
        :pswitch_1e8
        :pswitch_1d6
        :pswitch_1cb
        :pswitch_1bd
        :pswitch_1ab
        :pswitch_1a0
        :pswitch_192
        :pswitch_184
        :pswitch_176
        :pswitch_16f
        :pswitch_164
        :pswitch_152
        :pswitch_140
        :pswitch_135
        :pswitch_123
        :pswitch_10d
        :pswitch_fb
        :pswitch_e9
        :pswitch_db
        :pswitch_d0
        :pswitch_ba
        :pswitch_ac
        :pswitch_9a
        :pswitch_88
        :pswitch_7d
        :pswitch_72
        :pswitch_67
        :pswitch_59
        :pswitch_4e
        :pswitch_3c
        :pswitch_2a
        :pswitch_1c
    .end packed-switch
.end method
