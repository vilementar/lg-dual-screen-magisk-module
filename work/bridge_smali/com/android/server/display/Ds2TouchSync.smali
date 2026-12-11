.class public final Lcom/android/server/display/Ds2TouchSync;
.super Ljava/lang/Object;
.source "Ds2TouchSync.java"


# static fields
.field private static final ABS_MT_POSITION_X:I = 0x35

.field private static final ABS_MT_POSITION_Y:I = 0x36

.field private static final ABS_MT_SLOT:I = 0x2f

.field private static final ABS_MT_TRACKING_ID:I = 0x39

.field private static final ACTION_CMD:Ljava/lang/String; = "com.lgvelvet.ds2pill.CMD"

.field private static final BRIDGE_SOCKET:Ljava/lang/String; = "ds2bridge_cmd"

.field private static final BTN_TOUCH:I = 0x14a

.field private static final DS2_UNIQUE_ID:Ljava/lang/String; = "local:4"

.field private static final DS_H:I = 0x99c

.field private static final DS_W:I = 0x438

.field private static final EV_ABS:I = 0x3

.field private static final EV_KEY:I = 0x1

.field private static final EV_SYN:I = 0x0

.field private static final PILL_SOCKET:Ljava/lang/String; = "ds2pill_cmd"

.field private static final SYN_REPORT:I = 0x0

.field private static final TAG:Ljava/lang/String; = "Ds2TouchSync"

.field public static volatile sManualOff:Z

.field private static volatile sStarted:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 51
    const/4 v0, 0x0

    sput-boolean v0, Lcom/android/server/display/Ds2TouchSync;->sStarted:Z

    .line 52
    sput-boolean v0, Lcom/android/server/display/Ds2TouchSync;->sManualOff:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;)V
    .registers 1

    .line 31
    invoke-static {p0}, Lcom/android/server/display/Ds2TouchSync;->runLoop(Landroid/content/Context;)V

    return-void
.end method

.method private static findDs2(Landroid/content/Context;)Landroid/view/Display;
    .registers 9

    .line 415
    const/4 v0, 0x0

    :try_start_1
    const-class v1, Landroid/hardware/display/DisplayManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/display/DisplayManager;

    .line 416
    if-nez p0, :cond_c

    return-object v0

    .line 417
    :cond_c
    const-class v1, Landroid/view/Display;

    const-string v2, "getUniqueId"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 418
    const-class v2, Landroid/hardware/display/DisplayManager;

    const-string v4, "DISPLAY_CATEGORY_ALL_INCLUDING_DISABLED"

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 419
    const-class v4, Landroid/hardware/display/DisplayManager;

    const-string v5, "getDisplays"

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    aput-object v7, v6, v3

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v4, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroid/view/Display;

    .line 420
    if-nez p0, :cond_41

    return-object v0

    .line 421
    :cond_41
    array-length v2, p0

    move v4, v3

    :goto_43
    if-ge v4, v2, :cond_5a

    aget-object v5, p0, v4

    .line 422
    const-string v6, "local:4"

    new-array v7, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v5, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_53
    .catchall {:try_start_1 .. :try_end_53} :catchall_59

    if-eqz v6, :cond_56

    return-object v5

    .line 421
    :cond_56
    add-int/lit8 v4, v4, 0x1

    goto :goto_43

    .line 424
    :catchall_59
    move-exception p0

    :cond_5a
    nop

    .line 425
    return-object v0
.end method

.method private static findTouchEventPath()Ljava/lang/String;
    .registers 11

    .line 429
    nop

    .line 431
    const/4 v0, 0x0

    :try_start_2
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    const-string v3, "/proc/bus/input/devices"

    invoke-direct {v2, v3}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_e
    .catchall {:try_start_2 .. :try_end_e} :catchall_d2

    .line 433
    nop

    .line 434
    nop

    .line 435
    const/4 v2, 0x0

    move-object v5, v0

    move v3, v2

    move v4, v3

    .line 436
    :cond_14
    :goto_14
    :try_start_14
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v6
    :try_end_18
    .catchall {:try_start_14 .. :try_end_18} :catchall_d0

    const-string v7, "/dev/input/"

    if-eqz v6, :cond_a0

    .line 437
    :try_start_1c
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_55

    .line 438
    if-eqz v3, :cond_4e

    if-eqz v4, :cond_4e

    if-eqz v5, :cond_4e

    .line 439
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 440
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_4e

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0
    :try_end_48
    .catchall {:try_start_1c .. :try_end_48} :catchall_d0

    .line 466
    :try_start_48
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_4b
    .catchall {:try_start_48 .. :try_end_4b} :catchall_4c

    goto :goto_4d

    :catchall_4c
    move-exception v1

    .line 440
    :goto_4d
    return-object v0

    .line 442
    :cond_4e
    nop

    .line 443
    nop

    .line 444
    nop

    .line 445
    move-object v5, v0

    move v3, v2

    move v4, v3

    goto :goto_14

    .line 447
    :cond_55
    :try_start_55
    const-string v7, "N: Name=\"LGE LMG905N\""

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_60

    .line 448
    move v3, v8

    goto :goto_14

    .line 449
    :cond_60
    const-string v7, "H: Handlers="

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_8d

    .line 450
    const/16 v7, 0xc

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    const-string v7, "\\s+"

    invoke-virtual {v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    array-length v7, v6

    move v8, v2

    :goto_7a
    if-ge v8, v7, :cond_8c

    aget-object v9, v6, v8

    .line 451
    const-string v10, "event"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_89

    .line 452
    nop

    .line 453
    move-object v5, v9

    goto :goto_8c

    .line 450
    :cond_89
    add-int/lit8 v8, v8, 0x1

    goto :goto_7a

    :cond_8c
    :goto_8c
    goto :goto_14

    .line 456
    :cond_8d
    const-string v7, "B: PROP="

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_14

    const-string v7, "PROP=2"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_14

    .line 457
    move v4, v8

    goto/16 :goto_14

    .line 460
    :cond_a0
    if-eqz v3, :cond_cc

    if-eqz v4, :cond_cc

    if-eqz v5, :cond_cc

    .line 461
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 462
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_cc

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0
    :try_end_c6
    .catchall {:try_start_55 .. :try_end_c6} :catchall_d0

    .line 466
    :try_start_c6
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_c9
    .catchall {:try_start_c6 .. :try_end_c9} :catchall_ca

    goto :goto_cb

    :catchall_ca
    move-exception v1

    .line 462
    :goto_cb
    return-object v0

    .line 466
    :cond_cc
    :try_start_cc
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    goto :goto_dc

    .line 464
    :catchall_d0
    move-exception v2

    goto :goto_d4

    :catchall_d2
    move-exception v1

    move-object v1, v0

    .line 466
    :goto_d4
    if-eqz v1, :cond_dc

    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_d9
    .catchall {:try_start_cc .. :try_end_d9} :catchall_da

    goto :goto_dc

    :catchall_da
    move-exception v1

    .line 467
    nop

    .line 468
    :cond_dc
    :goto_dc
    return-object v0
.end method

.method private static handleGestureLift(Landroid/content/Context;IIIIJ)V
    .registers 10

    .line 243
    const-wide/16 v0, 0x2ee

    cmp-long v0, p5, v0

    if-lez v0, :cond_7

    return-void

    .line 244
    :cond_7
    invoke-static {p0}, Lcom/android/server/display/Ds2TouchSync;->findDs2(Landroid/content/Context;)Landroid/view/Display;

    move-result-object v0

    .line 245
    if-eqz v0, :cond_c6

    invoke-virtual {v0}, Landroid/view/Display;->getState()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_16

    goto/16 :goto_c6

    .line 246
    :cond_16
    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v0

    .line 247
    sub-int/2addr p3, p1

    .line 248
    sub-int/2addr p4, p2

    .line 251
    const/16 v1, 0x906

    const-string v2, "Ds2TouchSync"

    if-lt p2, v1, :cond_6d

    neg-int p2, p4

    const/16 v1, 0x5f

    if-lt p2, v1, :cond_6d

    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p2

    const/16 v1, 0x104

    if-gt p2, v1, :cond_6d

    .line 252
    const-wide/16 p1, 0x140

    cmp-long p1, p5, p1

    if-ltz p1, :cond_51

    .line 253
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "gesture RECENTS(lift) on display="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    const-string p1, "RECENTS"

    invoke-static {p0, p1}, Lcom/android/server/display/Ds2TouchSync;->sendPillCmd(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_6c

    .line 256
    :cond_51
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "gesture HOME on display="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 257
    const-string p1, "HOME"

    invoke-static {p0, p1}, Lcom/android/server/display/Ds2TouchSync;->sendPillCmd(Landroid/content/Context;Ljava/lang/String;)V

    .line 259
    :goto_6c
    return-void

    .line 262
    :cond_6d
    const/16 p2, 0x46

    const-string p5, "HIDE_RECENTS"

    const/16 p6, 0xc8

    const/16 v1, 0x50

    if-gt p1, p2, :cond_9c

    if-lt p3, v1, :cond_9c

    invoke-static {p4}, Ljava/lang/Math;->abs(I)I

    move-result p2

    if-gt p2, p6, :cond_9c

    .line 263
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "gesture BACK(L) on display="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 264
    invoke-static {p0, p5}, Lcom/android/server/display/Ds2TouchSync;->sendPillCmd(Landroid/content/Context;Ljava/lang/String;)V

    .line 265
    invoke-static {p0, v0}, Lcom/android/server/display/Ds2TouchSync;->sendBack(Landroid/content/Context;I)V

    .line 266
    return-void

    .line 269
    :cond_9c
    const/16 p2, 0x3f2

    if-lt p1, p2, :cond_c5

    neg-int p1, p3

    if-lt p1, v1, :cond_c5

    invoke-static {p4}, Ljava/lang/Math;->abs(I)I

    move-result p1

    if-gt p1, p6, :cond_c5

    .line 270
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "gesture BACK(R) on display="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    invoke-static {p0, p5}, Lcom/android/server/display/Ds2TouchSync;->sendPillCmd(Landroid/content/Context;Ljava/lang/String;)V

    .line 272
    invoke-static {p0, v0}, Lcom/android/server/display/Ds2TouchSync;->sendBack(Landroid/content/Context;I)V

    .line 274
    :cond_c5
    return-void

    .line 245
    :cond_c6
    :goto_c6
    return-void
.end method

.method private static isProximityNear(Landroid/content/Context;)Z
    .registers 9

    .line 363
    const/4 v0, 0x1

    :try_start_1
    const-class v1, Landroid/hardware/SensorManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/SensorManager;

    .line 364
    if-nez p0, :cond_c

    return v0

    .line 365
    :cond_c
    const/16 v1, 0x8

    invoke-virtual {p0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v1

    .line 366
    if-nez v1, :cond_15

    return v0

    .line 367
    :cond_15
    invoke-virtual {v1}, Landroid/hardware/Sensor;->getMaximumRange()F

    move-result v2

    .line 368
    new-array v3, v0, [Z

    const/4 v4, 0x0

    aput-boolean v4, v3, v4

    .line 369
    new-array v5, v0, [Z

    aput-boolean v4, v5, v4

    .line 370
    new-instance v6, Ljava/lang/Object;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 371
    new-instance v7, Lcom/android/server/display/Ds2TouchSync$3;

    invoke-direct {v7, v6, v5, v2, v3}, Lcom/android/server/display/Ds2TouchSync$3;-><init>(Ljava/lang/Object;[ZF[Z)V

    .line 384
    invoke-virtual {p0, v7, v1, v4}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z
    :try_end_2f
    .catchall {:try_start_1 .. :try_end_2f} :catchall_51

    .line 386
    :try_start_2f
    monitor-enter v6
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_4c

    .line 387
    :try_start_30
    aget-boolean v1, v3, v4

    if-nez v1, :cond_39

    const-wide/16 v1, 0xa0

    invoke-virtual {v6, v1, v2}, Ljava/lang/Object;->wait(J)V

    .line 388
    :cond_39
    monitor-exit v6
    :try_end_3a
    .catchall {:try_start_30 .. :try_end_3a} :catchall_49

    .line 390
    :try_start_3a
    invoke-virtual {p0, v7}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 391
    nop

    .line 392
    aget-boolean p0, v3, v4

    if-eqz p0, :cond_47

    aget-boolean p0, v5, v4
    :try_end_44
    .catchall {:try_start_3a .. :try_end_44} :catchall_51

    if-eqz p0, :cond_47

    goto :goto_48

    :cond_47
    move v0, v4

    :goto_48
    return v0

    .line 388
    :catchall_49
    move-exception v1

    :try_start_4a
    monitor-exit v6
    :try_end_4b
    .catchall {:try_start_4a .. :try_end_4b} :catchall_49

    :try_start_4b
    throw v1
    :try_end_4c
    .catchall {:try_start_4b .. :try_end_4c} :catchall_4c

    .line 390
    :catchall_4c
    move-exception v1

    :try_start_4d
    invoke-virtual {p0, v7}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 391
    throw v1
    :try_end_51
    .catchall {:try_start_4d .. :try_end_51} :catchall_51

    .line 393
    :catchall_51
    move-exception p0

    .line 394
    return v0
.end method

.method private static keepMainDisplayAwake(Landroid/content/Context;J)V
    .registers 12

    .line 400
    :try_start_0
    const-class v0, Landroid/os/PowerManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/PowerManager;

    .line 401
    if-eqz p0, :cond_89

    invoke-virtual {p0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result p0

    if-nez p0, :cond_11

    goto :goto_89

    .line 402
    :cond_11
    const-string p0, "android.os.ServiceManager"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    .line 403
    const-string v0, "getService"

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {p0, v0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-array v0, v1, [Ljava/lang/Object;

    const-string v2, "power"

    aput-object v2, v0, v4

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/IBinder;

    .line 404
    const-string v0, "android.os.IPowerManager$Stub"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 405
    const-string v3, "asInterface"

    new-array v5, v1, [Ljava/lang/Class;

    const-class v6, Landroid/os/IBinder;

    aput-object v6, v5, v4

    invoke-virtual {v0, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 406
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "userActivity"

    const/4 v3, 0x4

    new-array v5, v3, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v4

    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v1

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x2

    aput-object v6, v5, v7

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x3

    aput-object v6, v5, v8

    invoke-virtual {v0, v2, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 407
    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    aput-object p1, v2, v1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v7

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v8

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_88
    .catchall {:try_start_0 .. :try_end_88} :catchall_8a

    .line 410
    goto :goto_a7

    .line 401
    :cond_89
    :goto_89
    return-void

    .line 408
    :catchall_8a
    move-exception p0

    .line 409
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "keepMainDisplayAwake failed: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Ds2TouchSync"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 411
    :goto_a7
    return-void
.end method

.method private static readInputLoop(Landroid/content/Context;Ljava/lang/String;)V
    .registers 37
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 140
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "listening on "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v8, "Ds2TouchSync"

    invoke-static {v8, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 141
    new-instance v9, Ljava/io/FileInputStream;

    invoke-direct {v9, v1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 143
    const/16 v1, 0x180

    :try_start_23
    new-array v10, v1, [B

    .line 144
    invoke-static {v10}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v11

    .line 145
    nop

    .line 146
    nop

    .line 147
    nop

    .line 148
    nop

    .line 149
    nop

    .line 150
    nop

    .line 151
    nop

    .line 152
    nop

    .line 153
    nop

    .line 154
    const-wide/16 v1, 0x0

    move-wide v3, v1

    move-wide v5, v3

    const/4 v7, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    .line 157
    :goto_4e
    invoke-virtual {v9, v10}, Ljava/io/FileInputStream;->read([B)I

    move-result v23
    :try_end_52
    .catchall {:try_start_23 .. :try_end_52} :catchall_22b

    .line 158
    if-gtz v23, :cond_5b

    .line 238
    :try_start_54
    invoke-virtual {v9}, Ljava/io/FileInputStream;->close()V
    :try_end_57
    .catchall {:try_start_54 .. :try_end_57} :catchall_58

    goto :goto_5a

    :catchall_58
    move-exception v0

    .line 239
    nop

    .line 240
    :goto_5a
    return-void

    .line 159
    :cond_5b
    :try_start_5b
    div-int/lit8 v12, v23, 0x18

    .line 160
    move/from16 v23, v13

    move/from16 v24, v14

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v13

    .line 161
    sub-long v25, v13, v1

    const-wide/16 v27, 0x384

    cmp-long v25, v25, v27

    if-ltz v25, :cond_74

    .line 162
    nop

    .line 163
    invoke-static {v0, v13, v14}, Lcom/android/server/display/Ds2TouchSync;->keepMainDisplayAwake(Landroid/content/Context;J)V

    move-wide/from16 v25, v13

    goto :goto_76

    .line 161
    :cond_74
    move-wide/from16 v25, v1

    .line 166
    :goto_76
    move/from16 v27, v18

    move/from16 v28, v20

    move/from16 v29, v21

    move/from16 v30, v22

    move/from16 v20, v15

    move/from16 v21, v16

    move/from16 v22, v17

    move-wide v15, v3

    move-wide/from16 v17, v5

    move/from16 v6, v19

    move/from16 v19, v7

    const/4 v7, 0x0

    :goto_8c
    if-ge v7, v12, :cond_20d

    .line 167
    mul-int/lit8 v1, v7, 0x18

    .line 168
    add-int/lit8 v2, v1, 0x10

    invoke-virtual {v11, v2}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v2

    const v3, 0xffff

    and-int/2addr v2, v3

    .line 169
    add-int/lit8 v4, v1, 0x12

    invoke-virtual {v11, v4}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v4

    and-int/2addr v3, v4

    .line 170
    add-int/lit8 v1, v1, 0x14

    invoke-virtual {v11, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    .line 172
    const/4 v4, 0x3

    const/4 v5, 0x1

    if-ne v2, v4, :cond_15a

    .line 173
    const/16 v2, 0x2f

    if-ne v3, v2, :cond_b5

    .line 174
    move/from16 v19, v1

    move/from16 v34, v7

    goto/16 :goto_209

    .line 175
    :cond_b5
    if-nez v19, :cond_152

    .line 176
    const/16 v2, 0x39

    if-ne v3, v2, :cond_fe

    .line 177
    if-ltz v1, :cond_d1

    .line 178
    nop

    .line 179
    nop

    .line 180
    nop

    .line 181
    nop

    .line 182
    nop

    .line 183
    move/from16 v23, v5

    move/from16 v34, v7

    move-wide v15, v13

    move-wide/from16 v17, v15

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v24, 0x0

    goto/16 :goto_209

    .line 184
    :cond_d1
    if-eqz v23, :cond_f6

    .line 185
    nop

    .line 186
    if-nez v24, :cond_f0

    if-eqz v20, :cond_f0

    if-eqz v21, :cond_f0

    .line 187
    sub-long v31, v13, v15

    move-object/from16 v1, p0

    move/from16 v2, v29

    move v3, v6

    move/from16 v4, v30

    move/from16 v5, v28

    move/from16 v33, v6

    move/from16 v34, v7

    move-wide/from16 v6, v31

    invoke-static/range {v1 .. v7}, Lcom/android/server/display/Ds2TouchSync;->handleGestureLift(Landroid/content/Context;IIIIJ)V

    goto/16 :goto_196

    .line 186
    :cond_f0
    move/from16 v33, v6

    move/from16 v34, v7

    goto/16 :goto_196

    .line 184
    :cond_f6
    move/from16 v33, v6

    move/from16 v34, v7

    move/from16 v2, v33

    goto/16 :goto_208

    .line 190
    :cond_fe
    move/from16 v33, v6

    move/from16 v34, v7

    const/16 v2, 0x35

    const/16 v4, 0x1c

    if-ne v3, v2, :cond_12a

    .line 191
    if-nez v20, :cond_110

    move/from16 v22, v1

    move/from16 v29, v22

    move/from16 v20, v5

    .line 192
    :cond_110
    nop

    .line 193
    sub-int v2, v1, v22

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    if-le v2, v4, :cond_124

    .line 194
    nop

    .line 195
    move/from16 v22, v1

    move/from16 v30, v22

    move-wide/from16 v17, v13

    move/from16 v6, v33

    goto/16 :goto_209

    .line 193
    :cond_124
    move/from16 v30, v1

    move/from16 v6, v33

    goto/16 :goto_209

    .line 197
    :cond_12a
    const/16 v2, 0x36

    if-ne v3, v2, :cond_14e

    .line 198
    if-nez v21, :cond_136

    move v6, v1

    move/from16 v27, v6

    move/from16 v21, v5

    goto :goto_138

    :cond_136
    move/from16 v6, v33

    .line 199
    :goto_138
    nop

    .line 200
    sub-int v2, v1, v27

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    if-le v2, v4, :cond_14a

    .line 201
    nop

    .line 202
    move/from16 v27, v1

    move/from16 v28, v27

    move-wide/from16 v17, v13

    goto/16 :goto_209

    .line 200
    :cond_14a
    move/from16 v28, v1

    goto/16 :goto_209

    .line 197
    :cond_14e
    move/from16 v2, v33

    goto/16 :goto_208

    .line 175
    :cond_152
    move/from16 v33, v6

    move/from16 v34, v7

    move/from16 v2, v33

    goto/16 :goto_208

    .line 206
    :cond_15a
    move/from16 v33, v6

    move/from16 v34, v7

    if-ne v2, v5, :cond_1a0

    const/16 v4, 0x14a

    if-ne v3, v4, :cond_1a0

    .line 207
    if-ne v1, v5, :cond_17c

    if-nez v23, :cond_17c

    .line 208
    nop

    .line 209
    nop

    .line 210
    nop

    .line 211
    nop

    .line 212
    nop

    .line 213
    move/from16 v23, v5

    move-wide v15, v13

    move-wide/from16 v17, v15

    move/from16 v6, v33

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v24, 0x0

    goto/16 :goto_209

    .line 214
    :cond_17c
    if-nez v1, :cond_19c

    if-eqz v23, :cond_19c

    .line 215
    nop

    .line 216
    if-nez v24, :cond_196

    if-eqz v20, :cond_196

    if-eqz v21, :cond_196

    .line 217
    sub-long v6, v13, v15

    move-object/from16 v1, p0

    move/from16 v2, v29

    move/from16 v3, v33

    move/from16 v4, v30

    move/from16 v5, v28

    invoke-static/range {v1 .. v7}, Lcom/android/server/display/Ds2TouchSync;->handleGestureLift(Landroid/content/Context;IIIIJ)V

    .line 166
    :cond_196
    :goto_196
    move/from16 v6, v33

    const/16 v23, 0x0

    goto/16 :goto_209

    .line 214
    :cond_19c
    move/from16 v2, v33

    goto/16 :goto_208

    .line 220
    :cond_1a0
    if-nez v2, :cond_206

    if-nez v3, :cond_206

    .line 221
    if-eqz v23, :cond_203

    if-nez v24, :cond_203

    if-eqz v20, :cond_203

    if-eqz v21, :cond_203

    const/16 v1, 0x906

    move/from16 v2, v33

    if-lt v2, v1, :cond_208

    sub-int v6, v2, v28

    const/16 v1, 0x64

    if-lt v6, v1, :cond_208

    sub-int v1, v30, v29

    .line 224
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/16 v3, 0x104

    if-gt v1, v3, :cond_208

    sub-long v3, v13, v15

    const-wide/16 v6, 0x140

    cmp-long v1, v3, v6

    if-ltz v1, :cond_208

    sub-long v3, v13, v17

    const-wide/16 v6, 0xdc

    cmp-long v1, v3, v6

    if-ltz v1, :cond_208

    .line 227
    invoke-static/range {p0 .. p0}, Lcom/android/server/display/Ds2TouchSync;->findDs2(Landroid/content/Context;)Landroid/view/Display;

    move-result-object v1

    .line 228
    if-eqz v1, :cond_208

    invoke-virtual {v1}, Landroid/view/Display;->getState()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_208

    .line 229
    nop

    .line 230
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "gesture RECENTS on display="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Landroid/view/Display;->getDisplayId()I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v8, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    const-string v1, "RECENTS"

    invoke-static {v0, v1}, Lcom/android/server/display/Ds2TouchSync;->sendPillCmd(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1ff
    .catchall {:try_start_5b .. :try_end_1ff} :catchall_22b

    move v6, v2

    move/from16 v24, v5

    goto :goto_209

    .line 221
    :cond_203
    move/from16 v2, v33

    goto :goto_208

    .line 220
    :cond_206
    move/from16 v2, v33

    .line 166
    :cond_208
    :goto_208
    move v6, v2

    :goto_209
    add-int/lit8 v7, v34, 0x1

    goto/16 :goto_8c

    .line 236
    :cond_20d
    move v2, v6

    move-wide v3, v15

    move-wide/from16 v5, v17

    move/from16 v7, v19

    move/from16 v15, v20

    move/from16 v16, v21

    move/from16 v17, v22

    move/from16 v13, v23

    move/from16 v14, v24

    move/from16 v18, v27

    move/from16 v20, v28

    move/from16 v21, v29

    move/from16 v22, v30

    move/from16 v19, v2

    move-wide/from16 v1, v25

    goto/16 :goto_4e

    .line 238
    :catchall_22b
    move-exception v0

    move-object v1, v0

    :try_start_22d
    invoke-virtual {v9}, Ljava/io/FileInputStream;->close()V
    :try_end_230
    .catchall {:try_start_22d .. :try_end_230} :catchall_231

    goto :goto_232

    :catchall_231
    move-exception v0

    .line 239
    :goto_232
    throw v1
.end method

.method private static runLoop(Landroid/content/Context;)V
    .registers 6

    .line 121
    nop

    :goto_1
    const-wide/16 v0, 0x3e8

    :try_start_3
    invoke-static {p0}, Lcom/android/server/display/Ds2TouchSync;->findDs2(Landroid/content/Context;)Landroid/view/Display;

    move-result-object v2

    .line 122
    invoke-static {}, Lcom/android/server/display/Ds2TouchSync;->findTouchEventPath()Ljava/lang/String;

    move-result-object v3

    .line 123
    if-eqz v2, :cond_1b

    invoke-virtual {v2}, Landroid/view/Display;->getState()I

    move-result v2

    const/4 v4, 0x2

    if-ne v2, v4, :cond_1b

    if-nez v3, :cond_17

    goto :goto_1b

    .line 127
    :cond_17
    invoke-static {p0, v3}, Lcom/android/server/display/Ds2TouchSync;->readInputLoop(Landroid/content/Context;Ljava/lang/String;)V

    .line 130
    goto :goto_27

    .line 124
    :cond_1b
    :goto_1b
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_1f

    .line 125
    goto :goto_1

    .line 128
    :catchall_1f
    move-exception v2

    .line 129
    const-string v3, "Ds2TouchSync"

    const-string v4, "loop error"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 132
    :goto_27
    :try_start_27
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2a
    .catch Ljava/lang/InterruptedException; {:try_start_27 .. :try_end_2a} :catch_2b

    .line 135
    goto :goto_1

    .line 133
    :catch_2b
    move-exception p0

    .line 134
    return-void
.end method

.method private static sendBack(Landroid/content/Context;I)V
    .registers 26

    .line 301
    move-object/from16 v1, p0

    const-string v2, "input"

    const-string v3, "getInstance"

    const/4 v5, 0x1

    const/4 v6, 0x0

    :try_start_8
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v20
    :try_end_c
    .catchall {:try_start_8 .. :try_end_c} :catchall_e5

    .line 302
    nop

    .line 303
    nop

    .line 305
    const/4 v7, 0x0

    :try_start_f
    const-string v0, "android.hardware.input.InputManagerGlobal"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8
    :try_end_15
    .catchall {:try_start_f .. :try_end_15} :catchall_24

    .line 306
    :try_start_15
    new-array v0, v6, [Ljava/lang/Class;

    invoke-virtual {v8, v3, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v9, v6, [Ljava/lang/Object;

    invoke-virtual {v0, v7, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_21
    .catchall {:try_start_15 .. :try_end_21} :catchall_22

    .line 307
    goto :goto_27

    :catchall_22
    move-exception v0

    goto :goto_26

    :catchall_24
    move-exception v0

    move-object v8, v7

    :goto_26
    move-object v0, v7

    .line 308
    :goto_27
    if-nez v0, :cond_35

    if-eqz v1, :cond_35

    .line 309
    :try_start_2b
    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 310
    if-eqz v0, :cond_35

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    .line 312
    :cond_35
    if-nez v0, :cond_4b

    .line 313
    const-string v0, "android.hardware.input.InputManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8

    .line 314
    new-array v0, v6, [Ljava/lang/Class;

    invoke-virtual {v8, v3, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v6, [Ljava/lang/Object;

    invoke-virtual {v0, v7, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v8

    goto :goto_4c

    .line 312
    :cond_4b
    move-object v1, v8

    .line 316
    :goto_4c
    const-class v3, Landroid/view/KeyEvent;

    const-string v7, "setDisplayId"

    new-array v8, v5, [Ljava/lang/Class;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v9, v8, v6

    invoke-virtual {v3, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 317
    new-instance v15, Landroid/view/KeyEvent;

    const/4 v12, 0x0

    const/4 v13, 0x4

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, -0x1

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v22, 0x101

    move-object v7, v15

    move-wide/from16 v8, v20

    move-wide/from16 v10, v20

    move-object v4, v15

    move/from16 v15, v16

    move/from16 v16, v17

    move/from16 v17, v18

    move/from16 v18, v19

    move/from16 v19, v22

    invoke-direct/range {v7 .. v19}, Landroid/view/KeyEvent;-><init>(JJIIIIIIII)V

    .line 319
    new-array v7, v5, [Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v6

    invoke-virtual {v3, v4, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 320
    new-instance v15, Landroid/view/KeyEvent;

    const/4 v12, 0x1

    const/4 v13, 0x4

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, -0x1

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v22, 0x101

    move-object v7, v15

    move-wide/from16 v8, v20

    move-wide/from16 v10, v20

    move-object/from16 v23, v15

    move/from16 v15, v16

    move/from16 v16, v17

    move/from16 v17, v18

    move/from16 v18, v19

    move/from16 v19, v22

    invoke-direct/range {v7 .. v19}, Landroid/view/KeyEvent;-><init>(JJIIIIIIII)V

    .line 322
    new-array v7, v5, [Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v6

    move-object/from16 v8, v23

    invoke-virtual {v3, v8, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 323
    const-string v3, "injectInputEvent"

    const/4 v7, 0x2

    new-array v9, v7, [Ljava/lang/Class;

    const-class v7, Landroid/view/InputEvent;

    aput-object v7, v9, v6

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v9, v5

    invoke-virtual {v1, v3, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 324
    const/4 v3, 0x2

    new-array v7, v3, [Ljava/lang/Object;

    aput-object v4, v7, v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v7, v5

    invoke-virtual {v1, v0, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 325
    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Object;

    aput-object v8, v4, v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v4, v5

    invoke-virtual {v1, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_e4
    .catchall {:try_start_2b .. :try_end_e4} :catchall_e5

    .line 331
    goto :goto_111

    .line 326
    :catchall_e5
    move-exception v0

    .line 327
    const-string v1, "Ds2TouchSync"

    const-string v3, "injectInputEvent failed, using input fallback"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 329
    :try_start_ed
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    const/4 v1, 0x5

    new-array v1, v1, [Ljava/lang/String;

    aput-object v2, v1, v6

    const-string v2, "-d"

    aput-object v2, v1, v5

    invoke-static/range {p1 .. p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v1, v3

    const-string v2, "keyevent"

    const/4 v3, 0x3

    aput-object v2, v1, v3

    const-string v2, "4"

    const/4 v3, 0x4

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;
    :try_end_10e
    .catchall {:try_start_ed .. :try_end_10e} :catchall_10f

    goto :goto_110

    .line 330
    :catchall_10f
    move-exception v0

    :goto_110
    nop

    .line 332
    :goto_111
    return-void
.end method

.method private static sendPillCmd(Landroid/content/Context;Ljava/lang/String;)V
    .registers 7

    .line 277
    const-string v0, "Ds2TouchSync"

    new-instance v1, Landroid/net/LocalSocket;

    invoke-direct {v1}, Landroid/net/LocalSocket;-><init>()V

    .line 279
    :try_start_7
    new-instance v2, Landroid/net/LocalSocketAddress;

    const-string v3, "ds2pill_cmd"

    invoke-direct {v2, v3}, Landroid/net/LocalSocketAddress;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/net/LocalSocket;->connect(Landroid/net/LocalSocketAddress;)V

    .line 280
    invoke-virtual {v1}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    .line 281
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/OutputStream;->write([B)V

    .line 282
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V
    :try_end_32
    .catchall {:try_start_7 .. :try_end_32} :catchall_38

    .line 287
    :try_start_32
    invoke-virtual {v1}, Landroid/net/LocalSocket;->close()V
    :try_end_35
    .catchall {:try_start_32 .. :try_end_35} :catchall_36

    goto :goto_37

    :catchall_36
    move-exception p0

    .line 283
    :goto_37
    return-void

    .line 284
    :catchall_38
    move-exception v2

    .line 285
    :try_start_39
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "LocalSocket fallback broadcast for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5d
    .catchall {:try_start_39 .. :try_end_5d} :catchall_90

    .line 287
    :try_start_5d
    invoke-virtual {v1}, Landroid/net/LocalSocket;->close()V
    :try_end_60
    .catchall {:try_start_5d .. :try_end_60} :catchall_61

    goto :goto_63

    :catchall_61
    move-exception v1

    .line 288
    nop

    .line 290
    :goto_63
    :try_start_63
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.lgvelvet.ds2pill.CMD"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 291
    const-string v2, "com.lgvelvet.ds2pill"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 292
    const-string v2, "cmd"

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 293
    invoke-virtual {p0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_77
    .catchall {:try_start_63 .. :try_end_77} :catchall_78

    .line 296
    goto :goto_8f

    .line 294
    :catchall_78
    move-exception p0

    .line 295
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sendPillCmd broadcast failed for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 297
    :goto_8f
    return-void

    .line 287
    :catchall_90
    move-exception p0

    :try_start_91
    invoke-virtual {v1}, Landroid/net/LocalSocket;->close()V
    :try_end_94
    .catchall {:try_start_91 .. :try_end_94} :catchall_95

    goto :goto_96

    :catchall_95
    move-exception p1

    .line 288
    :goto_96
    throw p0
.end method

.method public static sleepMainOnHingeClose(Landroid/content/Context;)V
    .registers 14

    .line 335
    const-string v0, "Ds2TouchSync"

    if-nez p0, :cond_5

    return-void

    .line 337
    :cond_5
    :try_start_5
    const-class v1, Landroid/os/PowerManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PowerManager;

    .line 338
    if-eqz v1, :cond_d7

    invoke-virtual {v1}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v1

    if-nez v1, :cond_17

    goto/16 :goto_d7

    .line 339
    :cond_17
    invoke-static {p0}, Lcom/android/server/display/Ds2TouchSync;->isProximityNear(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_23

    .line 340
    const-string p0, "hinge folded back (proximity far): keeping main display ON"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 341
    return-void

    .line 343
    :cond_23
    const-string p0, "android.os.ServiceManager"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    .line 344
    const-string v1, "getService"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {p0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-array v1, v2, [Ljava/lang/Object;

    const-string v3, "power"

    aput-object v3, v1, v5

    const/4 v3, 0x0

    invoke-virtual {p0, v3, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/IBinder;

    .line 345
    const-string v1, "android.os.IPowerManager$Stub"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 346
    const-string v4, "asInterface"

    new-array v6, v2, [Ljava/lang/Class;

    const-class v7, Landroid/os/IBinder;

    aput-object v7, v6, v5

    invoke-virtual {v1, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v3, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 347
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3
    :try_end_62
    .catchall {:try_start_5 .. :try_end_62} :catchall_d8

    .line 349
    const/16 v1, 0xd

    const/4 v6, 0x2

    const/4 v7, 0x3

    :try_start_66
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    const-string v9, "goToSleepWithDisplayId"

    const/4 v10, 0x4

    new-array v11, v10, [Ljava/lang/Class;

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v5

    sget-object v12, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v2

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v6

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v7

    invoke-virtual {v8, v9, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    .line 350
    new-array v9, v10, [Ljava/lang/Object;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v9, v5

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    aput-object v10, v9, v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v9, v6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v9, v7

    invoke-virtual {v8, p0, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_66 .. :try_end_a0} :catch_a1
    .catchall {:try_start_66 .. :try_end_a0} :catchall_d8

    .line 354
    goto :goto_d1

    .line 351
    :catch_a1
    move-exception v8

    .line 352
    :try_start_a2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    const-string v9, "goToSleep"

    new-array v10, v7, [Ljava/lang/Class;

    sget-object v11, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v11, v10, v5

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v11, v10, v2

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v11, v10, v6

    invoke-virtual {v8, v9, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    .line 353
    new-array v7, v7, [Ljava/lang/Object;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v7, v5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v7, v2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v7, v6

    invoke-virtual {v8, p0, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 355
    :goto_d1
    const-string p0, "hinge closed (proximity near): sleeping main display (displayId=0)"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_d6
    .catchall {:try_start_a2 .. :try_end_d6} :catchall_d8

    .line 358
    goto :goto_f3

    .line 338
    :cond_d7
    :goto_d7
    return-void

    .line 356
    :catchall_d8
    move-exception p0

    .line 357
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sleepMainOnHingeClose failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 359
    :goto_f3
    return-void
.end method

.method public static start(Landroid/content/Context;)V
    .registers 4

    .line 57
    sget-boolean v0, Lcom/android/server/display/Ds2TouchSync;->sStarted:Z

    if-nez v0, :cond_25

    if-nez p0, :cond_7

    goto :goto_25

    .line 58
    :cond_7
    const/4 v0, 0x1

    sput-boolean v0, Lcom/android/server/display/Ds2TouchSync;->sStarted:Z

    .line 59
    invoke-static {p0}, Lcom/android/server/display/Ds2TouchSync;->startBridgeCmdServer(Landroid/content/Context;)V

    .line 60
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/android/server/display/Ds2TouchSync$1;

    invoke-direct {v2, p0}, Lcom/android/server/display/Ds2TouchSync$1;-><init>(Landroid/content/Context;)V

    const-string p0, "Ds2TouchSync"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 66
    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 67
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 68
    const-string v0, "started"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    return-void

    .line 57
    :cond_25
    :goto_25
    return-void
.end method

.method private static startBridgeCmdServer(Landroid/content/Context;)V
    .registers 3

    .line 72
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/android/server/display/Ds2TouchSync$2;

    invoke-direct {v1, p0}, Lcom/android/server/display/Ds2TouchSync$2;-><init>(Landroid/content/Context;)V

    const-string p0, "Ds2BridgeCmd"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 114
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 115
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 116
    return-void
.end method
