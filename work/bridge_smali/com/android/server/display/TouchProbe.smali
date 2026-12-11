.class public Lcom/android/server/display/TouchProbe;
.super Ljava/lang/Object;
.source "TouchProbe.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$main$0([I[Ljava/lang/String;ILjava/lang/String;)V
    .registers 5

    .line 55
    const/4 v0, 0x0

    aput p2, p0, v0

    aput-object p3, p1, v0

    return-void
.end method

.method static synthetic lambda$main$1([III)V
    .registers 4

    .line 64
    const/4 v0, 0x0

    aput p1, p0, v0

    const/4 p1, 0x1

    aput p2, p0, p1

    return-void
.end method

.method static synthetic lambda$main$2([I[Ljava/lang/String;ILjava/lang/String;)V
    .registers 5

    .line 74
    const/4 v0, 0x0

    aput p2, p0, v0

    aput-object p3, p1, v0

    return-void
.end method

.method static synthetic lambda$main$3([I[Ljava/lang/String;ILjava/lang/String;)V
    .registers 5

    .line 84
    const/4 v0, 0x0

    aput p2, p0, v0

    aput-object p3, p1, v0

    return-void
.end method

.method public static main([Ljava/lang/String;)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 31
    const-string v0, "<null>"

    const-string v1, "\""

    invoke-static {}, Landroid/os/Looper;->prepareMainLooper()V

    .line 33
    nop

    .line 34
    array-length v2, p0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_c
    const/4 v6, 0x1

    if-ge v4, v2, :cond_1d

    aget-object v7, p0, v4

    .line 35
    const-string v8, "--reset"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1a

    const/4 v5, 0x1

    .line 34
    :cond_1a
    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    .line 40
    :cond_1d
    :try_start_1d
    invoke-static {v6}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$-CC;->getService(Z)Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

    move-result-object p0
    :try_end_21
    .catchall {:try_start_1d .. :try_end_21} :catchall_2d8

    .line 44
    nop

    .line 45
    if-nez p0, :cond_2c

    .line 46
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "FAIL: IDualScreen.getService() returned null"

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 47
    return-void

    .line 49
    :cond_2c
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "IDualScreen@1.0 bound: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 53
    const/4 v2, 0x0

    const/4 v4, -0x1

    :try_start_4a
    filled-new-array {v4}, [I

    move-result-object v7

    .line 54
    new-array v8, v6, [Ljava/lang/String;

    aput-object v2, v8, v3

    .line 55
    new-instance v9, Lcom/android/server/display/TouchProbe$$ExternalSyntheticLambda0;

    invoke-direct {v9, v7, v8}, Lcom/android/server/display/TouchProbe$$ExternalSyntheticLambda0;-><init>([I[Ljava/lang/String;)V

    invoke-interface {p0, v9}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;->getTouchFirmwareVersion(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getTouchFirmwareVersionCallback;)V

    .line 56
    sget-object v9, Ljava/lang/System;->out:Ljava/io/PrintStream;

    aget v7, v7, v3

    .line 57
    aget-object v10, v8, v3

    if-nez v10, :cond_64

    move-object v8, v0

    goto :goto_7b

    :cond_64
    aget-object v8, v8, v3

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_7b
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "getTouchFirmwareVersion -> status="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v10, " version="

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 56
    invoke-virtual {v9, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_9b
    .catchall {:try_start_4a .. :try_end_9b} :catchall_9c

    .line 60
    goto :goto_b9

    .line 58
    :catchall_9c
    move-exception v7

    .line 59
    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "getTouchFirmwareVersion THREW: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 63
    :goto_b9
    :try_start_b9
    filled-new-array {v4, v4}, [I

    move-result-object v7

    .line 64
    new-instance v8, Lcom/android/server/display/TouchProbe$$ExternalSyntheticLambda1;

    invoke-direct {v8, v7}, Lcom/android/server/display/TouchProbe$$ExternalSyntheticLambda1;-><init>([I)V

    invoke-interface {p0, v8}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;->getSubDisplayPowerState(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getSubDisplayPowerStateCallback;)V

    .line 65
    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    aget v9, v7, v3

    aget v7, v7, v6

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "getSubDisplayPowerState -> status="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " state="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_eb
    .catchall {:try_start_b9 .. :try_end_eb} :catchall_ec

    .line 68
    goto :goto_109

    .line 66
    :catchall_ec
    move-exception v7

    .line 67
    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "getSubDisplayPowerState THREW: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 72
    :goto_109
    :try_start_109
    filled-new-array {v4}, [I

    move-result-object v7

    .line 73
    new-array v8, v6, [Ljava/lang/String;

    aput-object v2, v8, v3

    .line 74
    new-instance v9, Lcom/android/server/display/TouchProbe$$ExternalSyntheticLambda2;

    invoke-direct {v9, v7, v8}, Lcom/android/server/display/TouchProbe$$ExternalSyntheticLambda2;-><init>([I[Ljava/lang/String;)V

    invoke-interface {p0, v9}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;->getSelfTest(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getSelfTestCallback;)V

    .line 75
    sget-object v9, Ljava/lang/System;->out:Ljava/io/PrintStream;

    aget v7, v7, v3

    .line 76
    aget-object v10, v8, v3

    if-nez v10, :cond_123

    move-object v8, v0

    goto :goto_13a

    :cond_123
    aget-object v8, v8, v3

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_13a
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "getSelfTest -> status="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v10, " result="

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 75
    invoke-virtual {v9, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_15a
    .catchall {:try_start_109 .. :try_end_15a} :catchall_15b

    .line 79
    goto :goto_178

    .line 77
    :catchall_15b
    move-exception v7

    .line 78
    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "getSelfTest THREW: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 82
    :goto_178
    :try_start_178
    filled-new-array {v4}, [I

    move-result-object v4

    .line 83
    new-array v7, v6, [Ljava/lang/String;

    aput-object v2, v7, v3

    .line 84
    new-instance v2, Lcom/android/server/display/TouchProbe$$ExternalSyntheticLambda3;

    invoke-direct {v2, v4, v7}, Lcom/android/server/display/TouchProbe$$ExternalSyntheticLambda3;-><init>([I[Ljava/lang/String;)V

    invoke-interface {p0, v2}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;->getGpiopin(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getGpiopinCallback;)V

    .line 85
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    aget v4, v4, v3

    .line 86
    aget-object v8, v7, v3

    if-nez v8, :cond_191

    :goto_190
    goto :goto_1ad

    :cond_191
    aget-object v0, v7, v3

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_190

    :goto_1ad
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getGpiopin -> status="

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " pins="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 85
    invoke-virtual {v2, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_1cd
    .catchall {:try_start_178 .. :try_end_1cd} :catchall_1ce

    .line 89
    goto :goto_1eb

    .line 87
    :catchall_1ce
    move-exception v0

    .line 88
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getGpiopin THREW: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 91
    :goto_1eb
    if-nez v5, :cond_1f5

    .line 92
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "(pass --reset to also issue DoTouchReset + set_touch_perf(true))"

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 93
    return-void

    .line 97
    :cond_1f5
    :try_start_1f5
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-interface {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;->DoTouchReset()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "DoTouchReset -> "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_211
    .catchall {:try_start_1f5 .. :try_end_211} :catchall_212

    .line 100
    goto :goto_22f

    .line 98
    :catchall_212
    move-exception v0

    .line 99
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "DoTouchReset THREW: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 108
    :goto_22f
    :try_start_22f
    new-instance v0, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;

    invoke-direct {v0}, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;-><init>()V

    .line 110
    iput v3, v0, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;->lpwgMode:I

    .line 111
    iput v6, v0, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;->screenStatus:I

    .line 112
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-interface {p0, v0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;->setStatus(Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;)I

    move-result p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setStatus(lpwg=DISABLE, screen=ON) -> "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_254
    .catchall {:try_start_22f .. :try_end_254} :catchall_255

    .line 115
    goto :goto_272

    .line 113
    :catchall_255
    move-exception p0

    .line 114
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setStatus THREW: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 120
    :goto_272
    nop

    .line 121
    :try_start_273
    invoke-static {v6}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$-CC;->getService(Z)Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen;

    move-result-object p0

    .line 122
    if-nez p0, :cond_281

    .line 123
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "IDualScreen@1.1 not available"

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_2b9

    .line 125
    :cond_281
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-interface {p0, v6}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen;->set_touch_perf(Z)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "set_touch_perf(true) -> "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 126
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-interface {p0}, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen;->ds_update_state()I

    move-result p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ds_update_state()    -> "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_2b9
    .catchall {:try_start_273 .. :try_end_2b9} :catchall_2ba

    .line 130
    :goto_2b9
    goto :goto_2d7

    .line 128
    :catchall_2ba
    move-exception p0

    .line 129
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "@1.1 calls THREW: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 131
    :goto_2d7
    return-void

    .line 41
    :catchall_2d8
    move-exception p0

    .line 42
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "FAIL: could not get IDualScreen@1.0: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 43
    return-void
.end method
