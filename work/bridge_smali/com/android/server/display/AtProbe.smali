.class public Lcom/android/server/display/AtProbe;
.super Ljava/lang/Object;
.source "AtProbe.java"


# static fields
.field private static final DEFAULT_CMDS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 27
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "AT%TCHDEBUG=FWVER"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "AT%TCHDEBUG=GPIO_PIN"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "AT%TCHUPDATE=UPDATE_STATE"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "AT%TCHNOTIFY=LPWG_NOTIFY"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "AT%TCPERF=1"

    aput-object v2, v0, v1

    sput-object v0, Lcom/android/server/display/AtProbe;->DEFAULT_CMDS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$main$0([I[Ljava/lang/String;ILjava/lang/String;)V
    .registers 5

    .line 63
    const/4 v0, 0x0

    aput p2, p0, v0

    aput-object p3, p1, v0

    return-void
.end method

.method public static main([Ljava/lang/String;)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 38
    invoke-static {}, Landroid/os/Looper;->prepareMainLooper()V

    .line 40
    const/4 v0, 0x1

    invoke-static {v0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$-CC;->getService(Z)Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

    move-result-object v1

    .line 41
    if-nez v1, :cond_12

    .line 42
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "FAIL: IDualScreen@1.0 unavailable"

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 43
    return-void

    .line 46
    :cond_12
    if-eqz p0, :cond_18

    array-length v2, p0

    if-lez v2, :cond_18

    goto :goto_1a

    :cond_18
    sget-object p0, Lcom/android/server/display/AtProbe;->DEFAULT_CMDS:[Ljava/lang/String;

    .line 48
    :goto_1a
    array-length v2, p0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_1d
    if-ge v4, v2, :cond_eb

    aget-object v5, p0, v4

    .line 49
    new-instance v6, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v6, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 50
    new-array v7, v0, [Ljava/lang/String;

    const/4 v8, 0x0

    aput-object v8, v7, v3

    .line 52
    new-instance v9, Lcom/android/server/display/AtProbe$1;

    invoke-direct {v9, v7, v6}, Lcom/android/server/display/AtProbe$1;-><init>([Ljava/lang/String;Ljava/util/concurrent/CountDownLatch;)V

    .line 60
    const/4 v10, -0x1

    filled-new-array {v10}, [I

    move-result-object v10

    .line 61
    new-array v11, v0, [Ljava/lang/String;

    aput-object v8, v11, v3

    .line 63
    :try_start_39
    new-instance v8, Lcom/android/server/display/AtProbe$$ExternalSyntheticLambda0;

    invoke-direct {v8, v10, v11}, Lcom/android/server/display/AtProbe$$ExternalSyntheticLambda0;-><init>([I[Ljava/lang/String;)V

    invoke-interface {v1, v5, v9, v8}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;->sendAtCommand(Ljava/lang/String;Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenAtCallback;Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$sendAtCommandCallback;)V
    :try_end_41
    .catchall {:try_start_39 .. :try_end_41} :catchall_c5

    .line 67
    nop

    .line 69
    const-wide/16 v8, 0x3

    sget-object v12, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v6, v8, v9, v12}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v6

    .line 70
    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    aget v9, v10, v3

    .line 72
    aget-object v10, v11, v3

    const-string v12, "\""

    if-nez v10, :cond_57

    const-string v10, "<null>"

    goto :goto_72

    :cond_57
    aget-object v10, v11, v3

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 73
    :goto_72
    if-eqz v6, :cond_94

    aget-object v6, v7, v3

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_96

    .line 74
    :cond_94
    const-string v6, "<no response within 3s>"

    :goto_96
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "\n    sync: status="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " value="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "\n    async: "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 70
    invoke-virtual {v8, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_e7

    .line 64
    :catchall_c5
    move-exception v6

    .line 65
    sget-object v7, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, " -> THREW "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 66
    nop

    .line 48
    :goto_e7
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1d

    .line 76
    :cond_eb
    return-void
.end method
