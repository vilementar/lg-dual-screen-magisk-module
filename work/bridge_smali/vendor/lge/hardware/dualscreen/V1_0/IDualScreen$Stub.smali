.class public abstract Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;
.super Landroid/os/HwBinder;
.source "IDualScreen.java"

# interfaces
.implements Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 968
    invoke-direct {p0}, Landroid/os/HwBinder;-><init>()V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IHwBinder;
    .registers 1

    .line 971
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

    .line 981
    return-void
.end method

.method public final getDebugInfo()Landroid/hidl/base/V1_0/DebugInfo;
    .registers 4

    .line 1008
    new-instance v0, Landroid/hidl/base/V1_0/DebugInfo;

    invoke-direct {v0}, Landroid/hidl/base/V1_0/DebugInfo;-><init>()V

    .line 1009
    invoke-static {}, Landroid/os/HidlSupport;->getPidIfSharable()I

    move-result v1

    iput v1, v0, Landroid/hidl/base/V1_0/DebugInfo;->pid:I

    .line 1010
    const-wide/16 v1, 0x0

    iput-wide v1, v0, Landroid/hidl/base/V1_0/DebugInfo;->ptr:J

    .line 1011
    const/4 v1, 0x0

    iput v1, v0, Landroid/hidl/base/V1_0/DebugInfo;->arch:I

    .line 1012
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

    .line 990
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
        0x5bt
        0x76t
        -0x33t
        0x3bt
        0x62t
        0x2et
        0x2bt
        -0x42t
        -0x3at
        0x7t
        -0x5dt
        0x6dt
        0x0t
        0x1ft
        -0x15t
        0x4bt
        0x0t
        0xft
        0x1ft
        0x0t
        0x1et
        0x68t
        0x0t
        0x57t
        -0x62t
        0x49t
        0x5ft
        0x5t
        -0xet
        -0x75t
        -0x63t
        0x7bt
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

    .line 976
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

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

    .line 985
    const-string v0, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    return-object v0
.end method

.method public final linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z
    .registers 4

    .line 999
    const/4 p1, 0x1

    return p1
.end method

.method public final notifySyspropsChanged()V
    .registers 1

    .line 1017
    invoke-static {}, Landroid/os/HwBinder;->enableInstrumentation()V

    .line 1018
    return-void
.end method

.method public onTransact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V
    .registers 12

    .line 1042
    const-string p4, "android.hidl.base@1.0::IBase"

    const/4 v0, 0x0

    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    sparse-switch p1, :sswitch_data_324

    .line 1401
    return-void

    .line 1416
    :sswitch_9
    :try_start_9
    invoke-virtual {p2, p4}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1417
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->notifySyspropsChanged()V

    .line 1418
    return-void

    .line 1409
    :sswitch_10
    invoke-virtual {p2, p4}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1410
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->getDebugInfo()Landroid/hidl/base/V1_0/DebugInfo;

    move-result-object p1

    .line 1411
    invoke-virtual {p3, v0}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1412
    invoke-virtual {p1, p3}, Landroid/hidl/base/V1_0/DebugInfo;->writeToParcel(Landroid/os/HwParcel;)V

    .line 1413
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1414
    return-void

    .line 1403
    :sswitch_21
    invoke-virtual {p2, p4}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1404
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->ping()V

    .line 1405
    invoke-virtual {p3, v0}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1406
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1407
    return-void

    .line 1396
    :sswitch_2e
    invoke-virtual {p2, p4}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1397
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->setHALInstrumentation()V

    .line 1398
    return-void

    .line 1375
    :sswitch_35
    invoke-virtual {p2, p4}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1376
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->getHashChain()Ljava/util/ArrayList;

    move-result-object p1

    .line 1377
    invoke-virtual {p3, v0}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1378
    new-instance p2, Landroid/os/HwBlob;

    const/16 p4, 0x10

    invoke-direct {p2, p4}, Landroid/os/HwBlob;-><init>(I)V

    .line 1379
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p4

    .line 1380
    const-wide/16 v1, 0x8

    invoke-virtual {p2, v1, v2, p4}, Landroid/os/HwBlob;->putInt32(JI)V

    .line 1381
    const-wide/16 v1, 0xc

    invoke-virtual {p2, v1, v2, v0}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 1382
    new-instance v1, Landroid/os/HwBlob;

    mul-int/lit8 v2, p4, 0x20

    invoke-direct {v1, v2}, Landroid/os/HwBlob;-><init>(I)V

    .line 1383
    nop

    :goto_5c
    if-ge v0, p4, :cond_7c

    .line 1384
    mul-int/lit8 v2, v0, 0x20

    int-to-long v2, v2

    .line 1385
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    .line 1386
    if-eqz v4, :cond_74

    array-length v5, v4

    const/16 v6, 0x20

    if-ne v5, v6, :cond_74

    .line 1389
    invoke-virtual {v1, v2, v3, v4}, Landroid/os/HwBlob;->putInt8Array(J[B)V

    .line 1383
    add-int/lit8 v0, v0, 0x1

    goto :goto_5c

    .line 1387
    :cond_74
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Array element is not of the expected length"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1391
    :cond_7c
    const-wide/16 v2, 0x0

    invoke-virtual {p2, v2, v3, v1}, Landroid/os/HwBlob;->putBlob(JLandroid/os/HwBlob;)V

    .line 1392
    invoke-virtual {p3, p2}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    .line 1393
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1394
    return-void

    .line 1368
    :sswitch_88
    invoke-virtual {p2, p4}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1369
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->interfaceDescriptor()Ljava/lang/String;

    move-result-object p1

    .line 1370
    invoke-virtual {p3, v0}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1371
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeString(Ljava/lang/String;)V

    .line 1372
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1373
    return-void

    .line 1360
    :sswitch_99
    invoke-virtual {p2, p4}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1361
    invoke-virtual {p2}, Landroid/os/HwParcel;->readNativeHandle()Landroid/os/NativeHandle;

    move-result-object p1

    .line 1362
    invoke-virtual {p2}, Landroid/os/HwParcel;->readStringVector()Ljava/util/ArrayList;

    move-result-object p2

    .line 1363
    invoke-virtual {p0, p1, p2}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->debug(Landroid/os/NativeHandle;Ljava/util/ArrayList;)V

    .line 1364
    invoke-virtual {p3, v0}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1365
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1366
    return-void

    .line 1353
    :sswitch_ae
    invoke-virtual {p2, p4}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1354
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->interfaceChain()Ljava/util/ArrayList;

    move-result-object p1

    .line 1355
    invoke-virtual {p3, v0}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1356
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeStringVector(Ljava/util/ArrayList;)V

    .line 1357
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1358
    return-void

    .line 1339
    :sswitch_bf
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1340
    invoke-virtual {p2}, Landroid/os/HwParcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 1341
    invoke-virtual {p2}, Landroid/os/HwParcel;->readStrongBinder()Landroid/os/IHwBinder;

    move-result-object p2

    invoke-static {p2}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenAtCallback$-CC;->asInterface(Landroid/os/IHwBinder;)Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenAtCallback;

    move-result-object p2

    .line 1342
    new-instance p4, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub$11;

    invoke-direct {p4, p0, p3}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub$11;-><init>(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;Landroid/os/HwParcel;)V

    invoke-virtual {p0, p1, p2, p4}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->sendAtCommand(Ljava/lang/String;Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenAtCallback;Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$sendAtCommandCallback;)V

    .line 1351
    return-void

    .line 1332
    :sswitch_d7
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1333
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->getDS2Connect()Z

    move-result p1

    .line 1334
    invoke-virtual {p3, v0}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1335
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeBool(Z)V

    .line 1336
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1337
    return-void

    .line 1327
    :sswitch_e8
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1328
    invoke-virtual {p2}, Landroid/os/HwParcel;->readStrongBinder()Landroid/os/IHwBinder;

    move-result-object p1

    invoke-static {p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenSubDisplayCallback$-CC;->asInterface(Landroid/os/IHwBinder;)Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenSubDisplayCallback;

    move-result-object p1

    .line 1329
    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->setSubDisplayCallback(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenSubDisplayCallback;)V

    .line 1330
    return-void

    .line 1315
    :sswitch_f7
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1316
    new-instance p1, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub$10;

    invoke-direct {p1, p0, p3}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub$10;-><init>(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;Landroid/os/HwParcel;)V

    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->getSubDisplayPowerState(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getSubDisplayPowerStateCallback;)V

    .line 1325
    return-void

    .line 1307
    :sswitch_103
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1308
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32Vector()Ljava/util/ArrayList;

    move-result-object p1

    .line 1309
    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->drawSubDisplay(Ljava/util/ArrayList;)I

    move-result p1

    .line 1310
    invoke-virtual {p3, v0}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1311
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1312
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1313
    return-void

    .line 1295
    :sswitch_118
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1296
    new-instance p1, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub$9;

    invoke-direct {p1, p0, p3}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub$9;-><init>(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;Landroid/os/HwParcel;)V

    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->getSubDisplayInfo(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getSubDisplayInfoCallback;)V

    .line 1305
    return-void

    .line 1287
    :sswitch_124
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1288
    invoke-virtual {p2}, Landroid/os/HwParcel;->readBool()Z

    move-result p1

    .line 1289
    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->setSubDisplayPowerState(Z)I

    move-result p1

    .line 1290
    invoke-virtual {p3, v0}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1291
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1292
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1293
    return-void

    .line 1279
    :sswitch_139
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1280
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result p1

    .line 1281
    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->setSubDisplayBrightness(I)I

    move-result p1

    .line 1282
    invoke-virtual {p3, v0}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1283
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1284
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1285
    return-void

    .line 1267
    :sswitch_14e
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1268
    new-instance p1, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub$8;

    invoke-direct {p1, p0, p3}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub$8;-><init>(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;Landroid/os/HwParcel;)V

    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->getDS2Status(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getDS2StatusCallback;)V

    .line 1277
    return-void

    .line 1259
    :sswitch_15a
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1260
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result p1

    .line 1261
    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->setDSBrightnessOffset(I)I

    move-result p1

    .line 1262
    invoke-virtual {p3, v0}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1263
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1264
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1265
    return-void

    .line 1248
    :sswitch_16f
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1249
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result p1

    .line 1250
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result p4

    .line 1251
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result v1

    .line 1252
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result p2

    .line 1253
    invoke-virtual {p0, p1, p4, v1, p2}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->setScreenTune(IIII)I

    move-result p1

    .line 1254
    invoke-virtual {p3, v0}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1255
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1256
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1257
    return-void

    .line 1240
    :sswitch_190
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1241
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result p1

    .line 1242
    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->setScreenMode(I)I

    move-result p1

    .line 1243
    invoke-virtual {p3, v0}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1244
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1245
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1246
    return-void

    .line 1229
    :sswitch_1a5
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1230
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result p1

    .line 1231
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result p4

    .line 1232
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result v1

    .line 1233
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result p2

    .line 1234
    invoke-virtual {p0, p1, p4, v1, p2}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->setRgbTune(IIII)I

    move-result p1

    .line 1235
    invoke-virtual {p3, v0}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1236
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1237
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1238
    return-void

    .line 1217
    :sswitch_1c6
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1218
    new-instance p1, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub$7;

    invoke-direct {p1, p0, p3}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub$7;-><init>(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;Landroid/os/HwParcel;)V

    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->getCoverDisplayCutout(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getCoverDisplayCutoutCallback;)V

    .line 1227
    return-void

    .line 1208
    :sswitch_1d2
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1209
    invoke-virtual {p2}, Landroid/os/HwParcel;->readBool()Z

    move-result p1

    .line 1210
    invoke-virtual {p2}, Landroid/os/HwParcel;->readBool()Z

    move-result p2

    .line 1211
    invoke-virtual {p0, p1, p2}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->setPowerStatus(ZZ)I

    move-result p1

    .line 1212
    invoke-virtual {p3, v0}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1213
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1214
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1215
    return-void

    .line 1200
    :sswitch_1eb
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1201
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result p1

    .line 1202
    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->setBrightness(I)I

    move-result p1

    .line 1203
    invoke-virtual {p3, v0}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1204
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1205
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1206
    return-void

    .line 1195
    :sswitch_200
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1196
    invoke-virtual {p2}, Landroid/os/HwParcel;->readStrongBinder()Landroid/os/IHwBinder;

    move-result-object p1

    invoke-static {p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenLpwgCallback$-CC;->asInterface(Landroid/os/IHwBinder;)Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenLpwgCallback;

    move-result-object p1

    .line 1197
    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->setLpwgCallback(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenLpwgCallback;)V

    .line 1198
    return-void

    .line 1188
    :sswitch_20f
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1189
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->getTestResults()I

    move-result p1

    .line 1190
    invoke-virtual {p3, v0}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1191
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1192
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1193
    return-void

    .line 1176
    :sswitch_220
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1177
    new-instance p1, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub$6;

    invoke-direct {p1, p0, p3}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub$6;-><init>(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;Landroid/os/HwParcel;)V

    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->getLPWGSelfTest(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getLPWGSelfTestCallback;)V

    .line 1186
    return-void

    .line 1164
    :sswitch_22c
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1165
    new-instance p1, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub$5;

    invoke-direct {p1, p0, p3}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub$5;-><init>(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;Landroid/os/HwParcel;)V

    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->getSelfTest(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getSelfTestCallback;)V

    .line 1174
    return-void

    .line 1157
    :sswitch_238
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1158
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->DoTouchFirmwareUpgrade()I

    move-result p1

    .line 1159
    invoke-virtual {p3, v0}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1160
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1161
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1162
    return-void

    .line 1148
    :sswitch_249
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1149
    new-instance p1, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;

    invoke-direct {p1}, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;-><init>()V

    .line 1150
    invoke-virtual {p1, p2}, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 1151
    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->setStatus(Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;)I

    move-result p1

    .line 1152
    invoke-virtual {p3, v0}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1153
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1154
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1155
    return-void

    .line 1136
    :sswitch_262
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1137
    new-instance p1, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub$4;

    invoke-direct {p1, p0, p3}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub$4;-><init>(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;Landroid/os/HwParcel;)V

    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->getGpiopin(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getGpiopinCallback;)V

    .line 1146
    return-void

    .line 1129
    :sswitch_26e
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1130
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->DoTouchReset()I

    move-result p1

    .line 1131
    invoke-virtual {p3, v0}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1132
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1133
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1134
    return-void

    .line 1122
    :sswitch_27f
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1123
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->DoDelta()I

    move-result p1

    .line 1124
    invoke-virtual {p3, v0}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1125
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1126
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1127
    return-void

    .line 1115
    :sswitch_290
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1116
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->DoRawdata()I

    move-result p1

    .line 1117
    invoke-virtual {p3, v0}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1118
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1119
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1120
    return-void

    .line 1103
    :sswitch_2a1
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1104
    new-instance p1, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub$3;

    invoke-direct {p1, p0, p3}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub$3;-><init>(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;Landroid/os/HwParcel;)V

    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->getTouchFirmwareVersion(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getTouchFirmwareVersionCallback;)V

    .line 1113
    return-void

    .line 1096
    :sswitch_2ad
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1097
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->cancelFirmwareUpgrade()I

    move-result p1

    .line 1098
    invoke-virtual {p3, v0}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1099
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1100
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1101
    return-void

    .line 1089
    :sswitch_2be
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1090
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->goSTMDload()I

    move-result p1

    .line 1091
    invoke-virtual {p3, v0}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1092
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1093
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1094
    return-void

    .line 1082
    :sswitch_2cf
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1083
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->goDload()I

    move-result p1

    .line 1084
    invoke-virtual {p3, v0}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1085
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1086
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1087
    return-void

    .line 1075
    :sswitch_2e0
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1076
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->doFirmwareUpgrade()I

    move-result p1

    .line 1077
    invoke-virtual {p3, v0}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1078
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1079
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1080
    return-void

    .line 1063
    :sswitch_2f1
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1064
    new-instance p1, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub$2;

    invoke-direct {p1, p0, p3}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub$2;-><init>(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;Landroid/os/HwParcel;)V

    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->getFirmwareFile(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getFirmwareFileCallback;)V

    .line 1073
    return-void

    .line 1056
    :sswitch_2fd
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1057
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->checkFirmwareVersion()I

    move-result p1

    .line 1058
    invoke-virtual {p3, v0}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1059
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1060
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1061
    return-void

    .line 1044
    :sswitch_30e
    invoke-virtual {p2, v1}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1045
    new-instance p1, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub$1;

    invoke-direct {p1, p0, p3}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub$1;-><init>(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;Landroid/os/HwParcel;)V

    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->getFirmwareVersion(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getFirmwareVersionCallback;)V
    :try_end_319
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_319} :catch_31a

    .line 1054
    return-void

    .line 1420
    :catch_31a
    move-exception p1

    .line 1421
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    goto :goto_322

    :goto_321
    throw p2

    :goto_322
    goto :goto_321

    nop

    :sswitch_data_324
    .sparse-switch
        0x1 -> :sswitch_30e
        0x2 -> :sswitch_2fd
        0x3 -> :sswitch_2f1
        0x4 -> :sswitch_2e0
        0x5 -> :sswitch_2cf
        0x6 -> :sswitch_2be
        0x7 -> :sswitch_2ad
        0x8 -> :sswitch_2a1
        0x9 -> :sswitch_290
        0xa -> :sswitch_27f
        0xb -> :sswitch_26e
        0xc -> :sswitch_262
        0xd -> :sswitch_249
        0xe -> :sswitch_238
        0xf -> :sswitch_22c
        0x10 -> :sswitch_220
        0x11 -> :sswitch_20f
        0x12 -> :sswitch_200
        0x13 -> :sswitch_1eb
        0x14 -> :sswitch_1d2
        0x15 -> :sswitch_1c6
        0x16 -> :sswitch_1a5
        0x17 -> :sswitch_190
        0x18 -> :sswitch_16f
        0x19 -> :sswitch_15a
        0x1a -> :sswitch_14e
        0x1b -> :sswitch_139
        0x1c -> :sswitch_124
        0x1d -> :sswitch_118
        0x1e -> :sswitch_103
        0x1f -> :sswitch_f7
        0x20 -> :sswitch_e8
        0x21 -> :sswitch_d7
        0x22 -> :sswitch_bf
        0xf43484e -> :sswitch_ae
        0xf444247 -> :sswitch_99
        0xf445343 -> :sswitch_88
        0xf485348 -> :sswitch_35
        0xf494e54 -> :sswitch_2e
        0xf504e47 -> :sswitch_21
        0xf524546 -> :sswitch_10
        0xf535953 -> :sswitch_9
    .end sparse-switch
.end method

.method public final ping()V
    .registers 1

    .line 1004
    return-void
.end method

.method public queryLocalInterface(Ljava/lang/String;)Landroid/os/IHwInterface;
    .registers 3

    .line 1026
    const-string v0, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 1027
    return-object p0

    .line 1029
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

    .line 1033
    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->registerService(Ljava/lang/String;)V

    .line 1034
    return-void
.end method

.method public final setHALInstrumentation()V
    .registers 1

    .line 995
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 1037
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->interfaceDescriptor()Ljava/lang/String;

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

    .line 1022
    const/4 p1, 0x1

    return p1
.end method
