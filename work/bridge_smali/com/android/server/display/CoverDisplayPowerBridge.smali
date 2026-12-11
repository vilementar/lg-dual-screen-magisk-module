.class public Lcom/android/server/display/CoverDisplayPowerBridge;
.super Ljava/lang/Object;
.source "CoverDisplayPowerBridge.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/display/CoverDisplayPowerBridge$CoverStateListener;,
        Lcom/android/server/display/CoverDisplayPowerBridge$CoverDisplayAttachListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "CoverDisplayPowerBridge"

.field private static final TYPE_COVER_DISPLAY:I = 0x5

.field private static final TYPE_COVER_POWER_RESULT:I = 0x6

.field private static final TYPE_COVER_RECOVERY:I = 0x8

.field private static final TYPE_SMARTCOVER:I


# instance fields
.field private mAccessoryHal:Lvendor/lge/hardware/accessory/V1_0/IAccessory;

.field private mAccessoryUeventHal:Lvendor/lge/hardware/accessory/uevent/V1_0/IAccessoryUevent;

.field private volatile mAttachListener:Lcom/android/server/display/CoverDisplayPowerBridge$CoverDisplayAttachListener;

.field private final mCoverDisplayCallback:Lvendor/lge/hardware/accessory/uevent/V1_0/IAccessoryCallback;

.field private final mCoverPowerResultCallback:Lvendor/lge/hardware/accessory/uevent/V1_0/IAccessoryCallback;

.field private final mCoverRecoveryCallback:Lvendor/lge/hardware/accessory/uevent/V1_0/IAccessoryCallback;

.field private volatile mCoverStateListener:Lcom/android/server/display/CoverDisplayPowerBridge$CoverStateListener;

.field private final mLock:Ljava/lang/Object;

.field private mReceivedCoverHallICState:I

.field private mRequestedEnable:I

.field private final mSmartCoverCallback:Lvendor/lge/hardware/accessory/uevent/V1_0/IAccessoryCallback;

.field private mSmartCoverState:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmCoverStateListener(Lcom/android/server/display/CoverDisplayPowerBridge;)Lcom/android/server/display/CoverDisplayPowerBridge$CoverStateListener;
    .registers 1

    iget-object p0, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mCoverStateListener:Lcom/android/server/display/CoverDisplayPowerBridge$CoverStateListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/display/CoverDisplayPowerBridge;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmReceivedCoverHallICState(Lcom/android/server/display/CoverDisplayPowerBridge;)I
    .registers 1

    iget p0, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mReceivedCoverHallICState:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSmartCoverState(Lcom/android/server/display/CoverDisplayPowerBridge;)I
    .registers 1

    iget p0, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mSmartCoverState:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmReceivedCoverHallICState(Lcom/android/server/display/CoverDisplayPowerBridge;I)V
    .registers 2

    iput p1, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mReceivedCoverHallICState:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSmartCoverState(Lcom/android/server/display/CoverDisplayPowerBridge;I)V
    .registers 2

    iput p1, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mSmartCoverState:I

    return-void
.end method

.method static bridge synthetic -$$Nest$monCoverStateChanged(Lcom/android/server/display/CoverDisplayPowerBridge;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/display/CoverDisplayPowerBridge;->onCoverStateChanged(I)V

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mLock:Ljava/lang/Object;

    .line 66
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mReceivedCoverHallICState:I

    .line 68
    iput v0, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mSmartCoverState:I

    .line 70
    iput v0, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mRequestedEnable:I

    .line 108
    new-instance v0, Lcom/android/server/display/CoverDisplayPowerBridge$1;

    invoke-direct {v0, p0}, Lcom/android/server/display/CoverDisplayPowerBridge$1;-><init>(Lcom/android/server/display/CoverDisplayPowerBridge;)V

    iput-object v0, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mCoverDisplayCallback:Lvendor/lge/hardware/accessory/uevent/V1_0/IAccessoryCallback;

    .line 125
    new-instance v0, Lcom/android/server/display/CoverDisplayPowerBridge$2;

    invoke-direct {v0, p0}, Lcom/android/server/display/CoverDisplayPowerBridge$2;-><init>(Lcom/android/server/display/CoverDisplayPowerBridge;)V

    iput-object v0, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mSmartCoverCallback:Lvendor/lge/hardware/accessory/uevent/V1_0/IAccessoryCallback;

    .line 163
    new-instance v0, Lcom/android/server/display/CoverDisplayPowerBridge$3;

    invoke-direct {v0, p0}, Lcom/android/server/display/CoverDisplayPowerBridge$3;-><init>(Lcom/android/server/display/CoverDisplayPowerBridge;)V

    iput-object v0, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mCoverPowerResultCallback:Lvendor/lge/hardware/accessory/uevent/V1_0/IAccessoryCallback;

    .line 173
    new-instance v0, Lcom/android/server/display/CoverDisplayPowerBridge$4;

    invoke-direct {v0, p0}, Lcom/android/server/display/CoverDisplayPowerBridge$4;-><init>(Lcom/android/server/display/CoverDisplayPowerBridge;)V

    iput-object v0, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mCoverRecoveryCallback:Lvendor/lge/hardware/accessory/uevent/V1_0/IAccessoryCallback;

    return-void
.end method

.method static synthetic lambda$getCoverDisplayCableStatus$0([III)V
    .registers 3

    .line 292
    const/4 p1, 0x0

    aput p2, p0, p1

    return-void
.end method

.method private static isDs3Attached()Z
    .registers 8

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/File;

    const-string v2, "/sys/class/extcon"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_loop_start

    return v0

    :cond_loop_start
    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_end

    aget-object v4, v1, v3

    new-instance v5, Ljava/io/File;

    const-string v6, "name"

    invoke-direct {v5, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_next

    new-instance v6, Ljava/io/BufferedReader;

    new-instance v7, Ljava/io/FileReader;

    invoke-direct {v7, v5}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v6, v7}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-virtual {v6}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6}, Ljava/io/BufferedReader;->close()V

    if-eqz v5, :cond_next

    const-string v6, "soc:lge_usb_ds3"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_next

    new-instance v5, Ljava/io/File;

    const-string v6, "state"

    invoke-direct {v5, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v4, Ljava/io/BufferedReader;

    new-instance v6, Ljava/io/FileReader;

    invoke-direct {v6, v5}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v4, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    if-eqz v5, :cond_end

    const-string v4, "USB-HOST=1"

    invoke-virtual {v5, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    return v4

    :cond_next
    add-int/lit8 v3, v3, 0x1

    goto :goto_0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_err

    :catch_err
    move-exception v1

    :cond_end
    return v0
.end method

.method public syncCoverDisplayFromSysfs()V
    .registers 5

    :try_start_0
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/FileReader;

    const-string v2, "/sys/class/smartcover/coverdisplay/state"

    invoke-direct {v1, v2}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    if-nez v1, :cond_parse

    return-void

    :cond_parse
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check_zero

    const/4 v0, 0x1

    goto :goto_check_lock

    :cond_check_zero
    const-string v1, "0"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ret

    const/4 v0, 0x0

    :goto_check_lock
    iget-object v1, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_main
    .catchall {:try_start_0 .. :try_end_main} :catch_err

    :try_start_lock
    iget v2, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mReceivedCoverHallICState:I

    if-ne v2, v0, :cond_need_update

    monitor-exit v1

    return-void

    :cond_need_update
    const/4 v3, -0x1

    if-ne v2, v3, :cond_apply

    if-nez v0, :cond_apply

    iput v0, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mReceivedCoverHallICState:I

    monitor-exit v1

    return-void

    :cond_apply
    iput v0, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mReceivedCoverHallICState:I

    monitor-exit v1
    :try_end_lock
    .catchall {:try_start_lock .. :try_end_lock} :catch_lock

    :try_start_notify
    const-string v1, "CoverDisplayPowerBridge"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "coverdisplay sysfs sync: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0, v0}, Lcom/android/server/display/CoverDisplayPowerBridge;->onCoverStateChanged(I)V
    :try_end_notify
    .catchall {:try_start_notify .. :try_end_notify} :catch_err

    return-void

    :catch_lock
    move-exception v0

    :try_start_unlock
    monitor-exit v1
    :try_end_unlock
    .catchall {:try_start_unlock .. :try_end_unlock} :catch_lock

    :try_start_throw
    throw v0
    :try_end_throw
    .catchall {:try_start_throw .. :try_end_throw} :catch_err

    :catch_err
    move-exception v0

    :cond_ret
    return-void
.end method

.method private syncInitialSmartCoverState()V
    .registers 4

    :try_start_0
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/FileReader;

    const-string v2, "/sys/class/smartcover/smartcover/state"

    invoke-direct {v1, v2}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    if-eqz v1, :cond_done

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_check0

    const/4 v0, 0x1

    iput v0, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mSmartCoverState:I

    goto :goto_done

    :cond_check0
    const-string v1, "0"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_done

    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mSmartCoverState:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_err

    goto :goto_done

    :catch_err
    move-exception v0

    :cond_done
    :goto_done
    return-void
.end method

.method private observe(Lvendor/lge/hardware/accessory/uevent/V1_0/IAccessoryCallback;ILjava/lang/String;)V
    .registers 9

    .line 216
    const-string v0, ", "

    const-string v1, "startObserving("

    const-string v2, "CoverDisplayPowerBridge"

    :try_start_6
    iget-object v3, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mAccessoryUeventHal:Lvendor/lge/hardware/accessory/uevent/V1_0/IAccessoryUevent;

    invoke-interface {v3, p3}, Lvendor/lge/hardware/accessory/uevent/V1_0/IAccessoryUevent;->stopObserving(Ljava/lang/String;)V
    :try_end_b
    .catchall {:try_start_6 .. :try_end_b} :catchall_c

    .line 219
    goto :goto_d

    .line 217
    :catchall_c
    move-exception v3

    .line 221
    :goto_d
    :try_start_d
    iget-object v3, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mAccessoryUeventHal:Lvendor/lge/hardware/accessory/uevent/V1_0/IAccessoryUevent;

    invoke-interface {v3, p1, p2, p3}, Lvendor/lge/hardware/accessory/uevent/V1_0/IAccessoryUevent;->startObserving(Lvendor/lge/hardware/accessory/uevent/V1_0/IAccessoryCallback;ILjava/lang/String;)I

    move-result p1

    .line 222
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ") = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_39
    .catchall {:try_start_d .. :try_end_39} :catchall_3a

    .line 225
    goto :goto_5d

    .line 223
    :catchall_3a
    move-exception p1

    .line 224
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ") failed"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 226
    :goto_5d
    return-void
.end method

.method private onCoverStateChanged(I)V
    .registers 4

    .line 234
    const/4 v0, 0x1

    if-eqz p1, :cond_5

    const/4 v1, 0x1

    goto :goto_6

    :cond_5
    const/4 v1, 0x0

    :goto_6
    invoke-virtual {p0, v1, v0}, Lcom/android/server/display/CoverDisplayPowerBridge;->setCoverDisplayButtonStatus(ZZ)Z

    .line 236
    if-eqz p1, :cond_12

    .line 237
    iget-object p1, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mAttachListener:Lcom/android/server/display/CoverDisplayPowerBridge$CoverDisplayAttachListener;

    .line 238
    if-eqz p1, :cond_12

    .line 241
    invoke-interface {p1}, Lcom/android/server/display/CoverDisplayPowerBridge$CoverDisplayAttachListener;->onCoverDisplayAttached()V

    .line 244
    :cond_12
    return-void
.end method


# virtual methods
.method public getCoverDisplayCableStatus()I
    .registers 5

    .line 284
    iget-object v0, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 285
    :try_start_3
    iget-object v1, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mAccessoryHal:Lvendor/lge/hardware/accessory/V1_0/IAccessory;

    .line 286
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_23

    .line 287
    const/4 v0, -0x1

    if-nez v1, :cond_a

    .line 288
    return v0

    .line 290
    :cond_a
    filled-new-array {v0}, [I

    move-result-object v0

    .line 292
    :try_start_e
    new-instance v2, Lcom/android/server/display/CoverDisplayPowerBridge$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lcom/android/server/display/CoverDisplayPowerBridge$$ExternalSyntheticLambda0;-><init>([I)V

    invoke-interface {v1, v2}, Lvendor/lge/hardware/accessory/V1_0/IAccessory;->getCoverDisplayCableStatus(Lvendor/lge/hardware/accessory/V1_0/IAccessory$getCoverDisplayCableStatusCallback;)V
    :try_end_16
    .catchall {:try_start_e .. :try_end_16} :catchall_17

    .line 295
    goto :goto_1f

    .line 293
    :catchall_17
    move-exception v1

    .line 294
    const-string v2, "CoverDisplayPowerBridge"

    const-string v3, "getCoverDisplayCableStatus threw"

    invoke-static {v2, v3, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 296
    :goto_1f
    const/4 v1, 0x0

    aget v0, v0, v1

    return v0

    .line 286
    :catchall_23
    move-exception v1

    :try_start_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_23

    throw v1
.end method

.method public isCaseOpen()Z
    .registers 3

    .line 90
    iget v0, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mSmartCoverState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_6

    goto :goto_7

    :cond_6
    const/4 v1, 0x0

    :goto_7
    return v1
.end method

.method public setCoverDisplayAttachListener(Lcom/android/server/display/CoverDisplayPowerBridge$CoverDisplayAttachListener;)V
    .registers 2

    .line 105
    iput-object p1, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mAttachListener:Lcom/android/server/display/CoverDisplayPowerBridge$CoverDisplayAttachListener;

    .line 106
    return-void
.end method

.method public setCoverDisplayButtonStatus(ZZ)Z
    .registers 9

    .line 254
    iget-object v0, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 255
    :try_start_3
    iget-object v1, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mAccessoryHal:Lvendor/lge/hardware/accessory/V1_0/IAccessory;

    .line 256
    const/4 v2, 0x0

    if-nez v1, :cond_22

    .line 257
    const-string p2, "CoverDisplayPowerBridge"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "no IAccessory; ignoring request enable="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    monitor-exit v0

    return v2

    .line 260
    :cond_22
    const/4 v3, 0x1

    if-eqz p1, :cond_27

    const/4 v4, 0x1

    goto :goto_28

    :cond_27
    const/4 v4, 0x0

    .line 261
    :goto_28
    iget v5, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mRequestedEnable:I

    goto :goto_4c

    nop

    .line 262
    const-string p2, "CoverDisplayPowerBridge"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "already requested enable="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "; skipping"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 263
    monitor-exit v0

    return v3

    .line 265
    :goto_4c
    iput v4, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mRequestedEnable:I

    .line 266
    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_3 .. :try_end_4f} :catchall_a0

    .line 268
    :try_start_4f
    const-string v0, "CoverDisplayPowerBridge"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "setCoverDisplayButtonStatus("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 269
    invoke-interface {v1, p1, p2}, Lvendor/lge/hardware/accessory/V1_0/IAccessory;->setCoverDisplayButtonStatus(ZZ)I

    move-result p1

    .line 270
    if-eqz p1, :cond_96

    .line 271
    const-string p2, "CoverDisplayPowerBridge"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setCoverDisplayButtonStatus failed, rc="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_95
    .catchall {:try_start_4f .. :try_end_95} :catchall_97

    .line 272
    return v2

    .line 274
    :cond_96
    return v3

    .line 275
    :catchall_97
    move-exception p1

    .line 276
    const-string p2, "CoverDisplayPowerBridge"

    const-string v0, "setCoverDisplayButtonStatus threw"

    invoke-static {p2, v0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 277
    return v2

    .line 266
    :catchall_a0
    move-exception p1

    :try_start_a1
    monitor-exit v0
    :try_end_a2
    .catchall {:try_start_a1 .. :try_end_a2} :catchall_a0

    throw p1
.end method

.method public setCoverStateListener(Lcom/android/server/display/CoverDisplayPowerBridge$CoverStateListener;)V
    .registers 2

    .line 80
    iput-object p1, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mCoverStateListener:Lcom/android/server/display/CoverDisplayPowerBridge$CoverStateListener;

    .line 81
    return-void
.end method

.method public start()Z
    .registers 6

    .line 184
    iget-object v0, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 186
    const/4 v1, 0x0

    const/4 v2, 0x1

    :try_start_5
    invoke-static {v2}, Lvendor/lge/hardware/accessory/V1_0/IAccessory$-CC;->getService(Z)Lvendor/lge/hardware/accessory/V1_0/IAccessory;

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mAccessoryHal:Lvendor/lge/hardware/accessory/V1_0/IAccessory;
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_b} :catch_4f
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_b} :catch_4d
    .catchall {:try_start_5 .. :try_end_b} :catchall_4b

    .line 190
    nop

    .line 192
    :try_start_c
    invoke-static {v2}, Lvendor/lge/hardware/accessory/uevent/V1_0/IAccessoryUevent$-CC;->getService(Z)Lvendor/lge/hardware/accessory/uevent/V1_0/IAccessoryUevent;

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mAccessoryUeventHal:Lvendor/lge/hardware/accessory/uevent/V1_0/IAccessoryUevent;
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_12} :catch_41
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_12} :catch_3f
    .catchall {:try_start_c .. :try_end_12} :catchall_4b

    .line 196
    nop

    .line 197
    :try_start_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_4b

    .line 201
    iget-object v0, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mSmartCoverCallback:Lvendor/lge/hardware/accessory/uevent/V1_0/IAccessoryCallback;

    const-string v3, "SmartCoverCallback"

    invoke-direct {p0, v0, v1, v3}, Lcom/android/server/display/CoverDisplayPowerBridge;->observe(Lvendor/lge/hardware/accessory/uevent/V1_0/IAccessoryCallback;ILjava/lang/String;)V

    .line 202
    iget-object v0, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mCoverDisplayCallback:Lvendor/lge/hardware/accessory/uevent/V1_0/IAccessoryCallback;

    const/4 v1, 0x5

    const-string v3, "CoverDisplayCallback"

    invoke-direct {p0, v0, v1, v3}, Lcom/android/server/display/CoverDisplayPowerBridge;->observe(Lvendor/lge/hardware/accessory/uevent/V1_0/IAccessoryCallback;ILjava/lang/String;)V

    .line 203
    iget-object v0, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mCoverPowerResultCallback:Lvendor/lge/hardware/accessory/uevent/V1_0/IAccessoryCallback;

    const/4 v1, 0x6

    const-string v3, "CoverPowerOnResultCallback"

    invoke-direct {p0, v0, v1, v3}, Lcom/android/server/display/CoverDisplayPowerBridge;->observe(Lvendor/lge/hardware/accessory/uevent/V1_0/IAccessoryCallback;ILjava/lang/String;)V

    .line 204
    iget-object v0, p0, Lcom/android/server/display/CoverDisplayPowerBridge;->mCoverRecoveryCallback:Lvendor/lge/hardware/accessory/uevent/V1_0/IAccessoryCallback;

    const/16 v1, 0x8

    const-string v3, "CoverPowerRecoveryCallback"

    invoke-direct {p0, v0, v1, v3}, Lcom/android/server/display/CoverDisplayPowerBridge;->observe(Lvendor/lge/hardware/accessory/uevent/V1_0/IAccessoryCallback;ILjava/lang/String;)V

    .line 206
    const-string v0, "CoverDisplayPowerBridge"

    const-string v1, "observing cover display events"

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lcom/android/server/display/CoverDisplayPowerBridge;->syncInitialSmartCoverState()V

    invoke-virtual {p0}, Lcom/android/server/display/CoverDisplayPowerBridge;->syncCoverDisplayFromSysfs()V

    return v2

    .line 193
    :catch_3f
    move-exception v2

    goto :goto_42

    :catch_41
    move-exception v2

    .line 194
    :goto_42
    :try_start_42
    const-string v3, "CoverDisplayPowerBridge"

    const-string v4, "IAccessoryUevent unavailable"

    invoke-static {v3, v4, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 195
    monitor-exit v0

    return v1

    .line 197
    :catchall_4b
    move-exception v1

    goto :goto_59

    .line 187
    :catch_4d
    move-exception v2

    goto :goto_50

    :catch_4f
    move-exception v2

    .line 188
    :goto_50
    const-string v3, "CoverDisplayPowerBridge"

    const-string v4, "IAccessory unavailable"

    invoke-static {v3, v4, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 189
    monitor-exit v0

    return v1

    .line 197
    :goto_59
    monitor-exit v0
    :try_end_5a
    .catchall {:try_start_42 .. :try_end_5a} :catchall_4b

    throw v1
.end method
