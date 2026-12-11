.class public abstract Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenSubDisplayCallback$Stub;
.super Landroid/os/HwBinder;
.source "IDualScreenSubDisplayCallback.java"

# interfaces
.implements Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenSubDisplayCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenSubDisplayCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 289
    invoke-direct {p0}, Landroid/os/HwBinder;-><init>()V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IHwBinder;
    .registers 1

    .line 292
    return-object p0
.end method

.method public debug(Landroid/os/NativeHandle;Ljava/util/ArrayList;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/NativeHandle;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 302
    return-void
.end method

.method public final getDebugInfo()Landroid/hidl/base/V1_0/DebugInfo;
    .registers 4

    .line 329
    new-instance v0, Landroid/hidl/base/V1_0/DebugInfo;

    invoke-direct {v0}, Landroid/hidl/base/V1_0/DebugInfo;-><init>()V

    .line 330
    invoke-static {}, Landroid/os/HidlSupport;->getPidIfSharable()I

    move-result v1

    iput v1, v0, Landroid/hidl/base/V1_0/DebugInfo;->pid:I

    .line 331
    const-wide/16 v1, 0x0

    iput-wide v1, v0, Landroid/hidl/base/V1_0/DebugInfo;->ptr:J

    .line 332
    const/4 v1, 0x0

    iput v1, v0, Landroid/hidl/base/V1_0/DebugInfo;->arch:I

    .line 333
    return-object v0
.end method

.method public final getHashChain()Ljava/util/ArrayList;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "[B>;"
        }
    .end annotation

    .line 311
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x20

    new-array v2, v1, [B

    fill-array-data v2, :array_20

    new-array v1, v1, [B

    fill-array-data v1, :array_34

    const/4 v3, 0x2

    new-array v3, v3, [[B

    const/4 v4, 0x0

    aput-object v2, v3, v4

    const/4 v2, 0x1

    aput-object v1, v3, v2

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0

    nop

    :array_20
    .array-data 1
        0x5et
        -0x5dt
        -0x17t
        0x7dt
        -0x16t
        -0x77t
        -0xft
        -0x66t
        0x0t
        0x4ct
        0x4at
        0x6ft
        -0x60t
        -0x58t
        0x5ft
        -0x3bt
        -0x74t
        -0x3at
        -0x5t
        -0x5bt
        0x5dt
        0x74t
        0x1ct
        -0x2dt
        0x66t
        0x72t
        -0x78t
        0x2dt
        -0x3ft
        -0x33t
        -0x50t
        -0x44t
    .end array-data

    :array_34
    .array-data 1
        -0x14t
        0x7ft
        -0x29t
        -0x62t
        -0x30t
        0x2dt
        -0x6t
        -0x7bt
        -0x44t
        0x49t
        -0x6ct
        0x26t
        -0x53t
        -0x52t
        0x3et
        -0x42t
        0x0t
        -0x11t
        0x5t
        0x0t
        -0xdt
        -0x33t
        0x69t
        0x57t
        0x0t
        -0x6dt
        0x0t
        -0x48t
        0x3bt
        0x0t
        -0x36t
        0x4ct
    .end array-data
.end method

.method public final interfaceChain()Ljava/util/ArrayList;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 297
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "vendor.lge.hardware.dualscreen@1.0::IDualScreenSubDisplayCallback"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "android.hidl.base@1.0::IBase"

    aput-object v3, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public final interfaceDescriptor()Ljava/lang/String;
    .registers 2

    .line 306
    const-string v0, "vendor.lge.hardware.dualscreen@1.0::IDualScreenSubDisplayCallback"

    return-object v0
.end method

.method public final linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z
    .registers 4

    .line 320
    const/4 p1, 0x1

    return p1
.end method

.method public final notifySyspropsChanged()V
    .registers 1

    .line 338
    invoke-static {}, Landroid/os/HwBinder;->enableInstrumentation()V

    .line 339
    return-void
.end method

.method public onTransact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V
    .registers 12

    .line 363
    const/4 p4, 0x0

    const-string v0, "android.hidl.base@1.0::IBase"

    sparse-switch p1, :sswitch_data_d4

    .line 418
    return-void

    .line 433
    :sswitch_7
    :try_start_7
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 434
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenSubDisplayCallback$Stub;->notifySyspropsChanged()V

    .line 435
    return-void

    .line 426
    :sswitch_e
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 427
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenSubDisplayCallback$Stub;->getDebugInfo()Landroid/hidl/base/V1_0/DebugInfo;

    move-result-object p1

    .line 428
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 429
    invoke-virtual {p1, p3}, Landroid/hidl/base/V1_0/DebugInfo;->writeToParcel(Landroid/os/HwParcel;)V

    .line 430
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 431
    return-void

    .line 420
    :sswitch_1f
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 421
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenSubDisplayCallback$Stub;->ping()V

    .line 422
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 423
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 424
    return-void

    .line 413
    :sswitch_2c
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 414
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenSubDisplayCallback$Stub;->setHALInstrumentation()V

    .line 415
    return-void

    .line 392
    :sswitch_33
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 393
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenSubDisplayCallback$Stub;->getHashChain()Ljava/util/ArrayList;

    move-result-object p1

    .line 394
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 395
    new-instance p2, Landroid/os/HwBlob;

    const/16 v0, 0x10

    invoke-direct {p2, v0}, Landroid/os/HwBlob;-><init>(I)V

    .line 396
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 397
    const-wide/16 v1, 0x8

    invoke-virtual {p2, v1, v2, v0}, Landroid/os/HwBlob;->putInt32(JI)V

    .line 398
    const-wide/16 v1, 0xc

    invoke-virtual {p2, v1, v2, p4}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 399
    new-instance v1, Landroid/os/HwBlob;

    mul-int/lit8 v2, v0, 0x20

    invoke-direct {v1, v2}, Landroid/os/HwBlob;-><init>(I)V

    .line 400
    nop

    :goto_5a
    if-ge p4, v0, :cond_7a

    .line 401
    mul-int/lit8 v2, p4, 0x20

    int-to-long v2, v2

    .line 402
    invoke-virtual {p1, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    .line 403
    if-eqz v4, :cond_72

    array-length v5, v4

    const/16 v6, 0x20

    if-ne v5, v6, :cond_72

    .line 406
    invoke-virtual {v1, v2, v3, v4}, Landroid/os/HwBlob;->putInt8Array(J[B)V

    .line 400
    add-int/lit8 p4, p4, 0x1

    goto :goto_5a

    .line 404
    :cond_72
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Array element is not of the expected length"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 408
    :cond_7a
    const-wide/16 v2, 0x0

    invoke-virtual {p2, v2, v3, v1}, Landroid/os/HwBlob;->putBlob(JLandroid/os/HwBlob;)V

    .line 409
    invoke-virtual {p3, p2}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    .line 410
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 411
    return-void

    .line 385
    :sswitch_86
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 386
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenSubDisplayCallback$Stub;->interfaceDescriptor()Ljava/lang/String;

    move-result-object p1

    .line 387
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 388
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeString(Ljava/lang/String;)V

    .line 389
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 390
    return-void

    .line 377
    :sswitch_97
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 378
    invoke-virtual {p2}, Landroid/os/HwParcel;->readNativeHandle()Landroid/os/NativeHandle;

    move-result-object p1

    .line 379
    invoke-virtual {p2}, Landroid/os/HwParcel;->readStringVector()Ljava/util/ArrayList;

    move-result-object p2

    .line 380
    invoke-virtual {p0, p1, p2}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenSubDisplayCallback$Stub;->debug(Landroid/os/NativeHandle;Ljava/util/ArrayList;)V

    .line 381
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 382
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 383
    return-void

    .line 370
    :sswitch_ac
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 371
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenSubDisplayCallback$Stub;->interfaceChain()Ljava/util/ArrayList;

    move-result-object p1

    .line 372
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 373
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeStringVector(Ljava/util/ArrayList;)V

    .line 374
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 375
    return-void

    .line 365
    :sswitch_bd
    const-string p1, "vendor.lge.hardware.dualscreen@1.0::IDualScreenSubDisplayCallback"

    invoke-virtual {p2, p1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 366
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result p1

    .line 367
    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenSubDisplayCallback$Stub;->notifyStateChanged(I)V
    :try_end_c9
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c9} :catch_ca

    .line 368
    return-void

    .line 437
    :catch_ca
    move-exception p1

    .line 438
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    goto :goto_d2

    :goto_d1
    throw p2

    :goto_d2
    goto :goto_d1

    nop

    :sswitch_data_d4
    .sparse-switch
        0x1 -> :sswitch_bd
        0xf43484e -> :sswitch_ac
        0xf444247 -> :sswitch_97
        0xf445343 -> :sswitch_86
        0xf485348 -> :sswitch_33
        0xf494e54 -> :sswitch_2c
        0xf504e47 -> :sswitch_1f
        0xf524546 -> :sswitch_e
        0xf535953 -> :sswitch_7
    .end sparse-switch
.end method

.method public final ping()V
    .registers 1

    .line 325
    return-void
.end method

.method public queryLocalInterface(Ljava/lang/String;)Landroid/os/IHwInterface;
    .registers 3

    .line 347
    const-string v0, "vendor.lge.hardware.dualscreen@1.0::IDualScreenSubDisplayCallback"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 348
    return-object p0

    .line 350
    :cond_9
    const/4 p1, 0x0

    return-object p1
.end method

.method public registerAsService(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 354
    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenSubDisplayCallback$Stub;->registerService(Ljava/lang/String;)V

    .line 355
    return-void
.end method

.method public final setHALInstrumentation()V
    .registers 1

    .line 316
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 358
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenSubDisplayCallback$Stub;->interfaceDescriptor()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "@Stub"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final unlinkToDeath(Landroid/os/IHwBinder$DeathRecipient;)Z
    .registers 2

    .line 343
    const/4 p1, 0x1

    return p1
.end method
