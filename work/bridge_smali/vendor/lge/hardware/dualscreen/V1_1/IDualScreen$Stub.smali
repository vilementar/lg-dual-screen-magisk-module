.class public abstract Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;
.super Landroid/os/HwBinder;
.source "IDualScreen.java"

# interfaces
.implements Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 925
    invoke-direct {p0}, Landroid/os/HwBinder;-><init>()V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IHwBinder;
    .registers 1

    .line 928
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

    .line 938
    return-void
.end method

.method public final getDebugInfo()Landroid/hidl/base/V1_0/DebugInfo;
    .registers 4

    .line 965
    new-instance v0, Landroid/hidl/base/V1_0/DebugInfo;

    invoke-direct {v0}, Landroid/hidl/base/V1_0/DebugInfo;-><init>()V

    .line 966
    invoke-static {}, Landroid/os/HidlSupport;->getPidIfSharable()I

    move-result v1

    iput v1, v0, Landroid/hidl/base/V1_0/DebugInfo;->pid:I

    .line 967
    const-wide/16 v1, 0x0

    iput-wide v1, v0, Landroid/hidl/base/V1_0/DebugInfo;->ptr:J

    .line 968
    const/4 v1, 0x0

    iput v1, v0, Landroid/hidl/base/V1_0/DebugInfo;->arch:I

    .line 969
    return-object v0
.end method

.method public final getHashChain()Ljava/util/ArrayList;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "[B>;"
        }
    .end annotation

    .line 947
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x20

    new-array v2, v1, [B

    fill-array-data v2, :array_28

    new-array v3, v1, [B

    fill-array-data v3, :array_3c

    new-array v1, v1, [B

    fill-array-data v1, :array_50

    const/4 v4, 0x3

    new-array v4, v4, [[B

    const/4 v5, 0x0

    aput-object v2, v4, v5

    const/4 v2, 0x1

    aput-object v3, v4, v2

    const/4 v2, 0x2

    aput-object v1, v4, v2

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0

    nop

    :array_28
    .array-data 1
        -0x53t
        0x57t
        0x52t
        0x76t
        0x46t
        -0x37t
        0x0t
        -0xbt
        0x20t
        0x72t
        0x0t
        0x57t
        0x2ft
        -0x5at
        0x5ct
        -0x5at
        0x4bt
        -0x47t
        0x7et
        -0x24t
        0x0t
        -0x55t
        -0x3et
        0x66t
        -0x54t
        0x6dt
        0x3dt
        0x47t
        -0x58t
        -0x67t
        0x45t
        -0x6ft
    .end array-data

    :array_3c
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

    :array_50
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

    .line 933
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "vendor.lge.hardware.dualscreen@1.1::IDualScreen"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "android.hidl.base@1.0::IBase"

    aput-object v3, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public final interfaceDescriptor()Ljava/lang/String;
    .registers 2

    .line 942
    const-string v0, "vendor.lge.hardware.dualscreen@1.1::IDualScreen"

    return-object v0
.end method

.method public final linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z
    .registers 4

    .line 956
    const/4 p1, 0x1

    return p1
.end method

.method public final notifySyspropsChanged()V
    .registers 1

    .line 974
    invoke-static {}, Landroid/os/HwBinder;->enableInstrumentation()V

    .line 975
    return-void
.end method

.method public onTransact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V
    .registers 12

    .line 999
    const-string p4, "vendor.lge.hardware.dualscreen@1.1::IDualScreen"

    const-string v0, "android.hidl.base@1.0::IBase"

    const/4 v1, 0x0

    const-string v2, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    sparse-switch p1, :sswitch_data_376

    .line 1389
    return-void

    .line 1404
    :sswitch_b
    :try_start_b
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1405
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->notifySyspropsChanged()V

    .line 1406
    return-void

    .line 1397
    :sswitch_12
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1398
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->getDebugInfo()Landroid/hidl/base/V1_0/DebugInfo;

    move-result-object p1

    .line 1399
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1400
    invoke-virtual {p1, p3}, Landroid/hidl/base/V1_0/DebugInfo;->writeToParcel(Landroid/os/HwParcel;)V

    .line 1401
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1402
    return-void

    .line 1391
    :sswitch_23
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1392
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->ping()V

    .line 1393
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1394
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1395
    return-void

    .line 1384
    :sswitch_30
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1385
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->setHALInstrumentation()V

    .line 1386
    return-void

    .line 1363
    :sswitch_37
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1364
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->getHashChain()Ljava/util/ArrayList;

    move-result-object p1

    .line 1365
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1366
    new-instance p2, Landroid/os/HwBlob;

    const/16 p4, 0x10

    invoke-direct {p2, p4}, Landroid/os/HwBlob;-><init>(I)V

    .line 1367
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p4

    .line 1368
    const-wide/16 v2, 0x8

    invoke-virtual {p2, v2, v3, p4}, Landroid/os/HwBlob;->putInt32(JI)V

    .line 1369
    const-wide/16 v2, 0xc

    invoke-virtual {p2, v2, v3, v1}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 1370
    new-instance v0, Landroid/os/HwBlob;

    mul-int/lit8 v2, p4, 0x20

    invoke-direct {v0, v2}, Landroid/os/HwBlob;-><init>(I)V

    .line 1371
    nop

    :goto_5e
    if-ge v1, p4, :cond_7e

    .line 1372
    mul-int/lit8 v2, v1, 0x20

    int-to-long v2, v2

    .line 1373
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    .line 1374
    if-eqz v4, :cond_76

    array-length v5, v4

    const/16 v6, 0x20

    if-ne v5, v6, :cond_76

    .line 1377
    invoke-virtual {v0, v2, v3, v4}, Landroid/os/HwBlob;->putInt8Array(J[B)V

    .line 1371
    add-int/lit8 v1, v1, 0x1

    goto :goto_5e

    .line 1375
    :cond_76
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Array element is not of the expected length"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1379
    :cond_7e
    const-wide/16 v1, 0x0

    invoke-virtual {p2, v1, v2, v0}, Landroid/os/HwBlob;->putBlob(JLandroid/os/HwBlob;)V

    .line 1380
    invoke-virtual {p3, p2}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    .line 1381
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1382
    return-void

    .line 1356
    :sswitch_8a
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1357
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->interfaceDescriptor()Ljava/lang/String;

    move-result-object p1

    .line 1358
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1359
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeString(Ljava/lang/String;)V

    .line 1360
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1361
    return-void

    .line 1348
    :sswitch_9b
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1349
    invoke-virtual {p2}, Landroid/os/HwParcel;->readNativeHandle()Landroid/os/NativeHandle;

    move-result-object p1

    .line 1350
    invoke-virtual {p2}, Landroid/os/HwParcel;->readStringVector()Ljava/util/ArrayList;

    move-result-object p2

    .line 1351
    invoke-virtual {p0, p1, p2}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->debug(Landroid/os/NativeHandle;Ljava/util/ArrayList;)V

    .line 1352
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1353
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1354
    return-void

    .line 1341
    :sswitch_b0
    invoke-virtual {p2, v0}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1342
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->interfaceChain()Ljava/util/ArrayList;

    move-result-object p1

    .line 1343
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1344
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeStringVector(Ljava/util/ArrayList;)V

    .line 1345
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1346
    return-void

    .line 1333
    :sswitch_c1
    invoke-virtual {p2, p4}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1334
    invoke-virtual {p2}, Landroid/os/HwParcel;->readBool()Z

    move-result p1

    .line 1335
    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->set_touch_perf(Z)I

    move-result p1

    .line 1336
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1337
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1338
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1339
    return-void

    .line 1326
    :sswitch_d6
    invoke-virtual {p2, p4}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1327
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->ds_update_state()I

    move-result p1

    .line 1328
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1329
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1330
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1331
    return-void

    .line 1318
    :sswitch_e7
    invoke-virtual {p2, p4}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1319
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result p1

    .line 1320
    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->manageAesMode(I)I

    move-result p1

    .line 1321
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1322
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1323
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1324
    return-void

    .line 1310
    :sswitch_fc
    invoke-virtual {p2, p4}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1311
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result p1

    .line 1312
    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->setAesMode(I)I

    move-result p1

    .line 1313
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1314
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1315
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1316
    return-void

    .line 1296
    :sswitch_111
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1297
    invoke-virtual {p2}, Landroid/os/HwParcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 1298
    invoke-virtual {p2}, Landroid/os/HwParcel;->readStrongBinder()Landroid/os/IHwBinder;

    move-result-object p2

    invoke-static {p2}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenAtCallback$-CC;->asInterface(Landroid/os/IHwBinder;)Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenAtCallback;

    move-result-object p2

    .line 1299
    new-instance p4, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub$11;

    invoke-direct {p4, p0, p3}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub$11;-><init>(Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;Landroid/os/HwParcel;)V

    invoke-virtual {p0, p1, p2, p4}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->sendAtCommand(Ljava/lang/String;Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenAtCallback;Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$sendAtCommandCallback;)V

    .line 1308
    return-void

    .line 1289
    :sswitch_129
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1290
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->getDS2Connect()Z

    move-result p1

    .line 1291
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1292
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeBool(Z)V

    .line 1293
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1294
    return-void

    .line 1284
    :sswitch_13a
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1285
    invoke-virtual {p2}, Landroid/os/HwParcel;->readStrongBinder()Landroid/os/IHwBinder;

    move-result-object p1

    invoke-static {p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenSubDisplayCallback$-CC;->asInterface(Landroid/os/IHwBinder;)Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenSubDisplayCallback;

    move-result-object p1

    .line 1286
    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->setSubDisplayCallback(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenSubDisplayCallback;)V

    .line 1287
    return-void

    .line 1272
    :sswitch_149
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1273
    new-instance p1, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub$10;

    invoke-direct {p1, p0, p3}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub$10;-><init>(Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;Landroid/os/HwParcel;)V

    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->getSubDisplayPowerState(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getSubDisplayPowerStateCallback;)V

    .line 1282
    return-void

    .line 1264
    :sswitch_155
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1265
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32Vector()Ljava/util/ArrayList;

    move-result-object p1

    .line 1266
    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->drawSubDisplay(Ljava/util/ArrayList;)I

    move-result p1

    .line 1267
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1268
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1269
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1270
    return-void

    .line 1252
    :sswitch_16a
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1253
    new-instance p1, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub$9;

    invoke-direct {p1, p0, p3}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub$9;-><init>(Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;Landroid/os/HwParcel;)V

    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->getSubDisplayInfo(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getSubDisplayInfoCallback;)V

    .line 1262
    return-void

    .line 1244
    :sswitch_176
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1245
    invoke-virtual {p2}, Landroid/os/HwParcel;->readBool()Z

    move-result p1

    .line 1246
    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->setSubDisplayPowerState(Z)I

    move-result p1

    .line 1247
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1248
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1249
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1250
    return-void

    .line 1236
    :sswitch_18b
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1237
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result p1

    .line 1238
    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->setSubDisplayBrightness(I)I

    move-result p1

    .line 1239
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1240
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1241
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1242
    return-void

    .line 1224
    :sswitch_1a0
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1225
    new-instance p1, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub$8;

    invoke-direct {p1, p0, p3}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub$8;-><init>(Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;Landroid/os/HwParcel;)V

    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->getDS2Status(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getDS2StatusCallback;)V

    .line 1234
    return-void

    .line 1216
    :sswitch_1ac
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1217
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result p1

    .line 1218
    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->setDSBrightnessOffset(I)I

    move-result p1

    .line 1219
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1220
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1221
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1222
    return-void

    .line 1205
    :sswitch_1c1
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1206
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result p1

    .line 1207
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result p4

    .line 1208
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 1209
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result p2

    .line 1210
    invoke-virtual {p0, p1, p4, v0, p2}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->setScreenTune(IIII)I

    move-result p1

    .line 1211
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1212
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1213
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1214
    return-void

    .line 1197
    :sswitch_1e2
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1198
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result p1

    .line 1199
    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->setScreenMode(I)I

    move-result p1

    .line 1200
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1201
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1202
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1203
    return-void

    .line 1186
    :sswitch_1f7
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1187
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result p1

    .line 1188
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result p4

    .line 1189
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result v0

    .line 1190
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result p2

    .line 1191
    invoke-virtual {p0, p1, p4, v0, p2}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->setRgbTune(IIII)I

    move-result p1

    .line 1192
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1193
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1194
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1195
    return-void

    .line 1174
    :sswitch_218
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1175
    new-instance p1, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub$7;

    invoke-direct {p1, p0, p3}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub$7;-><init>(Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;Landroid/os/HwParcel;)V

    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->getCoverDisplayCutout(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getCoverDisplayCutoutCallback;)V

    .line 1184
    return-void

    .line 1165
    :sswitch_224
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1166
    invoke-virtual {p2}, Landroid/os/HwParcel;->readBool()Z

    move-result p1

    .line 1167
    invoke-virtual {p2}, Landroid/os/HwParcel;->readBool()Z

    move-result p2

    .line 1168
    invoke-virtual {p0, p1, p2}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->setPowerStatus(ZZ)I

    move-result p1

    .line 1169
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1170
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1171
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1172
    return-void

    .line 1157
    :sswitch_23d
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1158
    invoke-virtual {p2}, Landroid/os/HwParcel;->readInt32()I

    move-result p1

    .line 1159
    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->setBrightness(I)I

    move-result p1

    .line 1160
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1161
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1162
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1163
    return-void

    .line 1152
    :sswitch_252
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1153
    invoke-virtual {p2}, Landroid/os/HwParcel;->readStrongBinder()Landroid/os/IHwBinder;

    move-result-object p1

    invoke-static {p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenLpwgCallback$-CC;->asInterface(Landroid/os/IHwBinder;)Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenLpwgCallback;

    move-result-object p1

    .line 1154
    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->setLpwgCallback(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenLpwgCallback;)V

    .line 1155
    return-void

    .line 1145
    :sswitch_261
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1146
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->getTestResults()I

    move-result p1

    .line 1147
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1148
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1149
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1150
    return-void

    .line 1133
    :sswitch_272
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1134
    new-instance p1, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub$6;

    invoke-direct {p1, p0, p3}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub$6;-><init>(Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;Landroid/os/HwParcel;)V

    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->getLPWGSelfTest(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getLPWGSelfTestCallback;)V

    .line 1143
    return-void

    .line 1121
    :sswitch_27e
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1122
    new-instance p1, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub$5;

    invoke-direct {p1, p0, p3}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub$5;-><init>(Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;Landroid/os/HwParcel;)V

    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->getSelfTest(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getSelfTestCallback;)V

    .line 1131
    return-void

    .line 1114
    :sswitch_28a
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1115
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->DoTouchFirmwareUpgrade()I

    move-result p1

    .line 1116
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1117
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1118
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1119
    return-void

    .line 1105
    :sswitch_29b
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1106
    new-instance p1, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;

    invoke-direct {p1}, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;-><init>()V

    .line 1107
    invoke-virtual {p1, p2}, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;->readFromParcel(Landroid/os/HwParcel;)V

    .line 1108
    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->setStatus(Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;)I

    move-result p1

    .line 1109
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1110
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1111
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1112
    return-void

    .line 1093
    :sswitch_2b4
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1094
    new-instance p1, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub$4;

    invoke-direct {p1, p0, p3}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub$4;-><init>(Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;Landroid/os/HwParcel;)V

    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->getGpiopin(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getGpiopinCallback;)V

    .line 1103
    return-void

    .line 1086
    :sswitch_2c0
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1087
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->DoTouchReset()I

    move-result p1

    .line 1088
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1089
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1090
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1091
    return-void

    .line 1079
    :sswitch_2d1
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1080
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->DoDelta()I

    move-result p1

    .line 1081
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1082
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1083
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1084
    return-void

    .line 1072
    :sswitch_2e2
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1073
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->DoRawdata()I

    move-result p1

    .line 1074
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1075
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1076
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1077
    return-void

    .line 1060
    :sswitch_2f3
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1061
    new-instance p1, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub$3;

    invoke-direct {p1, p0, p3}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub$3;-><init>(Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;Landroid/os/HwParcel;)V

    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->getTouchFirmwareVersion(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getTouchFirmwareVersionCallback;)V

    .line 1070
    return-void

    .line 1053
    :sswitch_2ff
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1054
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->cancelFirmwareUpgrade()I

    move-result p1

    .line 1055
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1056
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1057
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1058
    return-void

    .line 1046
    :sswitch_310
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1047
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->goSTMDload()I

    move-result p1

    .line 1048
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1049
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1050
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1051
    return-void

    .line 1039
    :sswitch_321
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1040
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->goDload()I

    move-result p1

    .line 1041
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1042
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1043
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1044
    return-void

    .line 1032
    :sswitch_332
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1033
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->doFirmwareUpgrade()I

    move-result p1

    .line 1034
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1035
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1036
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1037
    return-void

    .line 1020
    :sswitch_343
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1021
    new-instance p1, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub$2;

    invoke-direct {p1, p0, p3}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub$2;-><init>(Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;Landroid/os/HwParcel;)V

    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->getFirmwareFile(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getFirmwareFileCallback;)V

    .line 1030
    return-void

    .line 1013
    :sswitch_34f
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1014
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->checkFirmwareVersion()I

    move-result p1

    .line 1015
    invoke-virtual {p3, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1016
    invoke-virtual {p3, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1017
    invoke-virtual {p3}, Landroid/os/HwParcel;->send()V

    .line 1018
    return-void

    .line 1001
    :sswitch_360
    invoke-virtual {p2, v2}, Landroid/os/HwParcel;->enforceInterface(Ljava/lang/String;)V

    .line 1002
    new-instance p1, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub$1;

    invoke-direct {p1, p0, p3}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub$1;-><init>(Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;Landroid/os/HwParcel;)V

    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->getFirmwareVersion(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getFirmwareVersionCallback;)V
    :try_end_36b
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_36b} :catch_36c

    .line 1011
    return-void

    .line 1408
    :catch_36c
    move-exception p1

    .line 1409
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    goto :goto_374

    :goto_373
    throw p2

    :goto_374
    goto :goto_373

    nop

    :sswitch_data_376
    .sparse-switch
        0x1 -> :sswitch_360
        0x2 -> :sswitch_34f
        0x3 -> :sswitch_343
        0x4 -> :sswitch_332
        0x5 -> :sswitch_321
        0x6 -> :sswitch_310
        0x7 -> :sswitch_2ff
        0x8 -> :sswitch_2f3
        0x9 -> :sswitch_2e2
        0xa -> :sswitch_2d1
        0xb -> :sswitch_2c0
        0xc -> :sswitch_2b4
        0xd -> :sswitch_29b
        0xe -> :sswitch_28a
        0xf -> :sswitch_27e
        0x10 -> :sswitch_272
        0x11 -> :sswitch_261
        0x12 -> :sswitch_252
        0x13 -> :sswitch_23d
        0x14 -> :sswitch_224
        0x15 -> :sswitch_218
        0x16 -> :sswitch_1f7
        0x17 -> :sswitch_1e2
        0x18 -> :sswitch_1c1
        0x19 -> :sswitch_1ac
        0x1a -> :sswitch_1a0
        0x1b -> :sswitch_18b
        0x1c -> :sswitch_176
        0x1d -> :sswitch_16a
        0x1e -> :sswitch_155
        0x1f -> :sswitch_149
        0x20 -> :sswitch_13a
        0x21 -> :sswitch_129
        0x22 -> :sswitch_111
        0x23 -> :sswitch_fc
        0x24 -> :sswitch_e7
        0x25 -> :sswitch_d6
        0x26 -> :sswitch_c1
        0xf43484e -> :sswitch_b0
        0xf444247 -> :sswitch_9b
        0xf445343 -> :sswitch_8a
        0xf485348 -> :sswitch_37
        0xf494e54 -> :sswitch_30
        0xf504e47 -> :sswitch_23
        0xf524546 -> :sswitch_12
        0xf535953 -> :sswitch_b
    .end sparse-switch
.end method

.method public final ping()V
    .registers 1

    .line 961
    return-void
.end method

.method public queryLocalInterface(Ljava/lang/String;)Landroid/os/IHwInterface;
    .registers 3

    .line 983
    const-string v0, "vendor.lge.hardware.dualscreen@1.1::IDualScreen"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 984
    return-object p0

    .line 986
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

    .line 990
    invoke-virtual {p0, p1}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->registerService(Ljava/lang/String;)V

    .line 991
    return-void
.end method

.method public final setHALInstrumentation()V
    .registers 1

    .line 952
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 994
    invoke-virtual {p0}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->interfaceDescriptor()Ljava/lang/String;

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

    .line 979
    const/4 p1, 0x1

    return p1
.end method
