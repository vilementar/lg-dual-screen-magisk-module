.class public abstract Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenAtCallback$Stub;
.super Landroid/os/HwBinder;
.source "IDualScreenAtCallback.java"

# interfaces
.implements Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenAtCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenAtCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 290
    invoke-direct {p0}, Landroid/os/HwBinder;-><init>()V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IHwBinder;
    .registers 1

    .line 293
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

    .line 303
    return-void
.end method

.method public final getDebugInfo()Landroid/hidl/base/V1_0/DebugInfo;
    .registers 4

    .line 330
    new-instance v0, Landroid/hidl/base/V1_0/DebugInfo;

    invoke-direct {v0}, Landroid/hidl/base/V1_0/DebugInfo;-><init>()V

    .line 331
    invoke-static {}, Landroid/os/HidlSupport;->getPidIfSharable()I

    move-result v1

    iput v1, v0, Landroid/hidl/base/V1_0/DebugInfo;->pid:I

    .line 332
    const-wide/16 v1, 0x0

    iput-wide v1, v0, Landroid/hidl/base/V1_0/DebugInfo;->ptr:J

    .line 333
    const/4 v1, 0x0

    iput v1, v0, Landroid/hidl/base/V1_0/DebugInfo;->arch:I

    .line 334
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

    .line 312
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
        -0x18t
        0x46t
        0x0t
        0x65t
        0x79t
        0x74t
        -0x61t
        -0x30t
        0x6t
        0x0t
        0x0t
        -0x52t
        -0x11t
        -0x1ct
        0x4et
        0x7ft
        0x0t
        0x1t
        0x31t
        -0x4bt
        0x65t
        0x0t
        -0x59t
        -0x1et
        -0x64t
        -0x73t
        0x6et
        0x62t
        -0x6ct
        -0x1et
        0x62t
        0x64t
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

    .line 298
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "vendor.lge.hardware.dualscreen@1.0::IDualScreenAtCallback"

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

    .line 307
    const-string v0, "vendor.lge.hardware.dualscreen@1.0::IDualScreenAtCallback"

    return-object v0
.end method

.method public final linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z
    .registers 4

    .line 321
    const/4 p1, 0x1

    return p1
.end method

.method public final notifySyspropsChanged()V
    .registers 1

    .line 339
    invoke-static {}, Landroid/os/HwBinder;->enableInstrumentation()V

    .line 340
    return-void
.end method

.method public onTransact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V
    .registers 12

    .line 364
    const/4 p4, 0x0

    const-string v0, "android.hidl.base@1.0::IBase"

    sparse-switch p1, :sswitch_data_d4

    .line 419
    return-void

    .line 434
    :sswitch_7
    :try_start_7
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 435
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenAtCallback$Stub;->notifySyspropsChanged()V

    .line 436
    return-void

    .line 427
    :sswitch_e
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 428
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenAtCallback$Stub;->getDebugInfo()Landroid/hidl/base/V1_0/DebugInfo;

    move-result-object p1

    .line 429
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 430
    invoke-virtual {p1, p3}, Landroid/hidl/base/V1_0/DebugInfo;->writeToParcel(Landroid/os/HwParcel;)V

    .line 431
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 432
    return-void

    .line 421
    :sswitch_1f
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 422
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenAtCallback$Stub;->ping()V

    .line 423
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 424
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 425
    return-void

    .line 414
    :sswitch_2c
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 415
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenAtCallback$Stub;->setHALInstrumentation()V

    .line 416
    return-void

    .line 393
    :sswitch_33
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 394
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenAtCallback$Stub;->getHashChain()Ljava/util/ArrayList;

    move-result-object p1

    .line 395
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 396
    new-instance p2, Landroid/os/HwBlob;

    const/16 v0, 0x10

    invoke-direct {p2, v0}, Landroid/os/HwBlob;-><init>(I)V

    .line 397
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 398
    const-wide/16 v1, 0x8

    invoke-virtual {p2, v1, v2, v0}, Landroid/os/HwBlob;->putInt32(JI)V

    .line 399
    const-wide/16 v1, 0xc

    invoke-virtual {p2, v1, v2, p4}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 400
    new-instance v1, Landroid/os/HwBlob;

    mul-int/lit8 v2, v0, 0x20

    invoke-direct {v1, v2}, Landroid/os/HwBlob;-><init>(I)V

    .line 401
    nop

    :goto_5a
    if-ge p4, v0, :cond_7a

    .line 402
    mul-int/lit8 v2, p4, 0x20

    int-to-long v2, v2

    .line 403
    invoke-virtual {p1, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    .line 404
    if-eqz v4, :cond_72

    array-length v5, v4

    const/16 v6, 0x20

    if-ne v5, v6, :cond_72

    .line 407
    invoke-virtual {v1, v2, v3, v4}, Landroid/os/HwBlob;->putInt8Array(J[B)V

    .line 401
    add-int/lit8 p4, p4, 0x1

    goto :goto_5a

    .line 405
    :cond_72
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Array element is not of the expected length"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 409
    :cond_7a
    const-wide/16 v2, 0x0

    invoke-virtual {p2, v2, v3, v1}, Landroid/os/HwBlob;->putBlob(JLandroid/os/HwBlob;)V

    .line 410
    invoke-virtual {p3, p2}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    .line 411
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 412
    return-void

    .line 386
    :sswitch_86
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 387
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenAtCallback$Stub;->interfaceDescriptor()Ljava/lang/String;

    move-result-object p1

    .line 388
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 389
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeString(Ljava/lang/String;)V

    .line 390
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 391
    return-void

    .line 378
    :sswitch_97
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 379
    invoke-virtual {p2}, Landroid/os/HwParcel;->readNativeHandle()Landroid/os/NativeHandle;

    move-result-object p1

    .line 380
    invoke-virtual {p2}, Landroid/os/HwParcel;->readStringVector()Ljava/util/ArrayList;

    move-result-object p2

    .line 381
    invoke-virtual {p0, p1, p2}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenAtCallback$Stub;->debug(Landroid/os/NativeHandle;Ljava/util/ArrayList;)V

    .line 382
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 383
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 384
    return-void

    .line 371
    :sswitch_ac
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 372
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenAtCallback$Stub;->interfaceChain()Ljava/util/ArrayList;

    move-result-object p1

    .line 373
    invoke-virtual {p3, p4}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 374
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeStringVector(Ljava/util/ArrayList;)V

    .line 375
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 376
    return-void

    .line 366
    :sswitch_bd
    const-string p1, "vendor.lge.hardware.dualscreen@1.0::IDualScreenAtCallback"

    invoke-virtual {p2, p1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 367
    invoke-virtual {p2}, Landroid/os/HwParcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 368
    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenAtCallback$Stub;->responseAtCommand(Ljava/lang/String;)V
    :try_end_c9
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c9} :catch_ca

    .line 369
    return-void

    .line 438
    :catch_ca
    move-exception p1

    .line 439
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

    .line 326
    return-void
.end method

.method public queryLocalInterface(Ljava/lang/String;)Landroid/os/IHwInterface;
    .registers 3

    .line 348
    const-string v0, "vendor.lge.hardware.dualscreen@1.0::IDualScreenAtCallback"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 349
    return-object p0

    .line 351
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

    .line 355
    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenAtCallback$Stub;->registerService(Ljava/lang/String;)V

    .line 356
    return-void
.end method

.method public final setHALInstrumentation()V
    .registers 1

    .line 317
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 359
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenAtCallback$Stub;->interfaceDescriptor()Ljava/lang/String;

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

    .line 344
    const/4 p1, 0x1

    return p1
.end method
