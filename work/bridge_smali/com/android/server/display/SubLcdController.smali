.class Lcom/android/server/display/SubLcdController;
.super Ljava/lang/Object;
.source "SubLcdController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/display/SubLcdController$ServiceNotification;,
        Lcom/android/server/display/SubLcdController$SubLcdHandler;,
        Lcom/android/server/display/SubLcdController$SubLcdHandlerThread;
    }
.end annotation


# static fields
.field private static final DEFAULT_SUB_LCD_BRIGHTNESS:I = 0x5a

.field private static final IDualScreen_HAL_DEATH_COOKIE:I = -0x21528ffd

.field private static final MSG_SET_BRIGHTNESS:I = 0x1f6

.field private static final MSG_STATE_TO_OFF:I = 0x1f5

.field private static final MSG_STATE_TO_ON:I = 0x1f4

.field private static final MSG_SUB_LCD_STATE:I = 0x1f7

.field private static final NOTUSER_DEBUG:Z

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mCurrentSubLcdBrightness:I

.field private mDualScreenHal:Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

.field private mDualScreenSubDisplayCallback:Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenSubDisplayCallback;

.field protected final mLock:Ljava/lang/Object;

.field private mReceivedSubDisplayState:I

.field private mServiceManager:Landroid/hidl/manager/V1_0/IServiceManager;

.field private final mServiceNotification:Lcom/android/server/display/SubLcdController$ServiceNotification;

.field private final mSubDisplayCallback:Landroid/os/RemoteCallbackList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/RemoteCallbackList<",
            "Landroid/hardware/display/ISubDisplayCallback;",
            ">;"
        }
    .end annotation
.end field

.field private mSubDisplayCallbackList:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/hardware/display/ISubDisplayCallback;",
            ">;"
        }
    .end annotation
.end field

.field private mSubLcdHandler:Lcom/android/server/display/SubLcdController$SubLcdHandler;

.field private final mSubLcdHandlerThread:Lcom/android/server/display/SubLcdController$SubLcdHandlerThread;


# direct methods
.method static bridge synthetic -$$Nest$fgetmReceivedSubDisplayState(Lcom/android/server/display/SubLcdController;)I
    .registers 1

    iget p0, p0, Lcom/android/server/display/SubLcdController;->mReceivedSubDisplayState:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSubDisplayCallbackList(Lcom/android/server/display/SubLcdController;)Ljava/util/HashMap;
    .registers 1

    iget-object p0, p0, Lcom/android/server/display/SubLcdController;->mSubDisplayCallbackList:Ljava/util/HashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSubLcdHandler(Lcom/android/server/display/SubLcdController;)Lcom/android/server/display/SubLcdController$SubLcdHandler;
    .registers 1

    iget-object p0, p0, Lcom/android/server/display/SubLcdController;->mSubLcdHandler:Lcom/android/server/display/SubLcdController$SubLcdHandler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmReceivedSubDisplayState(Lcom/android/server/display/SubLcdController;I)V
    .registers 2

    iput p1, p0, Lcom/android/server/display/SubLcdController;->mReceivedSubDisplayState:I

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/android/server/display/SubLcdController;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 39
    sget-object v0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string v1, "user"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    sput-boolean v0, Lcom/android/server/display/SubLcdController;->NOTUSER_DEBUG:Z

    .line 40
    const-class v0, Lcom/android/server/display/SubLcdController;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/display/SubLcdController;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/display/SubLcdController;->mLock:Ljava/lang/Object;

    .line 46
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/display/SubLcdController;->mServiceManager:Landroid/hidl/manager/V1_0/IServiceManager;

    .line 47
    new-instance v1, Lcom/android/server/display/SubLcdController$ServiceNotification;

    invoke-direct {v1, p0}, Lcom/android/server/display/SubLcdController$ServiceNotification;-><init>(Lcom/android/server/display/SubLcdController;)V

    iput-object v1, p0, Lcom/android/server/display/SubLcdController;->mServiceNotification:Lcom/android/server/display/SubLcdController$ServiceNotification;

    .line 48
    iput-object v0, p0, Lcom/android/server/display/SubLcdController;->mDualScreenHal:Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

    .line 49
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/display/SubLcdController;->mSubDisplayCallbackList:Ljava/util/HashMap;

    .line 50
    const/4 v1, -0x1

    iput v1, p0, Lcom/android/server/display/SubLcdController;->mReceivedSubDisplayState:I

    .line 51
    new-instance v1, Lcom/android/server/display/SubLcdController$1;

    invoke-direct {v1, p0}, Lcom/android/server/display/SubLcdController$1;-><init>(Lcom/android/server/display/SubLcdController;)V

    iput-object v1, p0, Lcom/android/server/display/SubLcdController;->mSubDisplayCallback:Landroid/os/RemoteCallbackList;

    .line 61
    new-instance v1, Lcom/android/server/display/SubLcdController$2;

    invoke-direct {v1, p0}, Lcom/android/server/display/SubLcdController$2;-><init>(Lcom/android/server/display/SubLcdController;)V

    iput-object v1, p0, Lcom/android/server/display/SubLcdController;->mDualScreenSubDisplayCallback:Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenSubDisplayCallback;

    .line 86
    iput-object v0, p0, Lcom/android/server/display/SubLcdController;->mSubLcdHandler:Lcom/android/server/display/SubLcdController$SubLcdHandler;

    .line 87
    iput-object p1, p0, Lcom/android/server/display/SubLcdController;->mContext:Landroid/content/Context;

    .line 88
    new-instance p1, Lcom/android/server/display/SubLcdController$SubLcdHandlerThread;

    invoke-direct {p1, p0}, Lcom/android/server/display/SubLcdController$SubLcdHandlerThread;-><init>(Lcom/android/server/display/SubLcdController;)V

    .line 89
    iput-object p1, p0, Lcom/android/server/display/SubLcdController;->mSubLcdHandlerThread:Lcom/android/server/display/SubLcdController$SubLcdHandlerThread;

    .line 90
    invoke-virtual {p1}, Lcom/android/server/display/SubLcdController$SubLcdHandlerThread;->start()V

    .line 91
    new-instance v0, Lcom/android/server/display/SubLcdController$SubLcdHandler;

    invoke-virtual {p1}, Lcom/android/server/display/SubLcdController$SubLcdHandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lcom/android/server/display/SubLcdController$SubLcdHandler;-><init>(Lcom/android/server/display/SubLcdController;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/server/display/SubLcdController;->mSubLcdHandler:Lcom/android/server/display/SubLcdController$SubLcdHandler;

    .line 92
    const/16 p1, 0x5a

    iput p1, p0, Lcom/android/server/display/SubLcdController;->mCurrentSubLcdBrightness:I

    .line 93
    invoke-direct {p0}, Lcom/android/server/display/SubLcdController;->initIServiceManager()V

    .line 94
    return-void
.end method

.method private initIServiceManager()V
    .registers 5

    .line 98
    :try_start_0
    invoke-static {}, Landroid/hidl/manager/V1_0/IServiceManager$-CC;->getService()Landroid/hidl/manager/V1_0/IServiceManager;

    move-result-object v0

    .line 99
    iput-object v0, p0, Lcom/android/server/display/SubLcdController;->mServiceManager:Landroid/hidl/manager/V1_0/IServiceManager;

    .line 100
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    const-string v2, ""

    iget-object v3, p0, Lcom/android/server/display/SubLcdController;->mServiceNotification:Lcom/android/server/display/SubLcdController$ServiceNotification;

    invoke-interface {v0, v1, v2, v3}, Landroid/hidl/manager/V1_0/IServiceManager;->registerForNotifications(Ljava/lang/String;Ljava/lang/String;Landroid/hidl/manager/V1_0/IServiceNotification;)Z

    move-result v0

    if-nez v0, :cond_19

    .line 101
    sget-object v0, Lcom/android/server/display/SubLcdController;->TAG:Ljava/lang/String;

    const-string v1, "Failed to register a listener for IDualScreen service"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_19} :catch_1a

    .line 105
    :cond_19
    goto :goto_37

    .line 103
    :catch_1a
    move-exception v0

    .line 104
    sget-object v1, Lcom/android/server/display/SubLcdController;->TAG:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Exception getting IServiceManager: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    :goto_37
    invoke-virtual {p0}, Lcom/android/server/display/SubLcdController;->connectToIDualScreenProxy()V

    .line 107
    return-void
.end method


# virtual methods
.method public connectToIDualScreenProxy()V
    .registers 6

    .line 111
    sget-object v0, Lcom/android/server/display/SubLcdController;->TAG:Ljava/lang/String;

    const-string v1, "connectToIDualScreenProxy"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    iget-object v0, p0, Lcom/android/server/display/SubLcdController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 113
    :try_start_a
    iget-object v1, p0, Lcom/android/server/display/SubLcdController;->mDualScreenHal:Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

    if-eqz v1, :cond_10

    .line 114
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_a .. :try_end_f} :catchall_3d

    return-void

    .line 117
    :cond_10
    :try_start_10
    invoke-static {}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$-CC;->getService()Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

    move-result-object v1

    .line 118
    iput-object v1, p0, Lcom/android/server/display/SubLcdController;->mDualScreenHal:Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

    .line 119
    new-instance v2, Lcom/android/server/display/SubLcdController$3;

    invoke-direct {v2, p0}, Lcom/android/server/display/SubLcdController$3;-><init>(Lcom/android/server/display/SubLcdController;)V

    const-wide/32 v3, -0x21528ffd

    invoke-interface {v1, v2, v3, v4}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;->linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z

    .line 124
    iget-object v1, p0, Lcom/android/server/display/SubLcdController;->mDualScreenHal:Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

    iget-object v2, p0, Lcom/android/server/display/SubLcdController;->mDualScreenSubDisplayCallback:Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenSubDisplayCallback;

    invoke-interface {v1, v2}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;->setSubDisplayCallback(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenSubDisplayCallback;)V
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_28} :catch_32
    .catch Ljava/util/NoSuchElementException; {:try_start_10 .. :try_end_28} :catch_29
    .catchall {:try_start_10 .. :try_end_28} :catchall_3d

    goto :goto_3a

    .line 127
    :catch_29
    move-exception v1

    .line 128
    :try_start_2a
    sget-object v2, Lcom/android/server/display/SubLcdController;->TAG:Ljava/lang/String;

    const-string v3, "connectToDSLpwgProxy: lpwg hal is not implemented yet"

    invoke-static {v2, v3, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_3b

    .line 125
    :catch_32
    move-exception v1

    .line 126
    sget-object v2, Lcom/android/server/display/SubLcdController;->TAG:Ljava/lang/String;

    const-string v3, "connectToDSLpwgProxy: lpwg hal service not responding"

    invoke-static {v2, v3, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 129
    :goto_3a
    nop

    .line 130
    :goto_3b
    monitor-exit v0

    .line 131
    return-void

    .line 130
    :catchall_3d
    move-exception v1

    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_2a .. :try_end_3f} :catchall_3d

    throw v1
.end method

.method public drawSubDisplay([I)Z
    .registers 4

    .line 320
    iget-object v0, p0, Lcom/android/server/display/SubLcdController;->mDualScreenHal:Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 321
    return v1

    .line 324
    :cond_6
    :try_start_6
    invoke-static {p1}, Ljava/util/stream/IntStream;->of([I)Ljava/util/stream/IntStream;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/stream/IntStream;->boxed()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/server/display/SubLcdController$6;

    invoke-direct {v0, p0}, Lcom/android/server/display/SubLcdController$6;-><init>(Lcom/android/server/display/SubLcdController;)V

    invoke-static {v0}, Ljava/util/stream/Collectors;->toCollection(Ljava/util/function/Supplier;)Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    .line 330
    iget-object v0, p0, Lcom/android/server/display/SubLcdController;->mDualScreenHal:Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

    invoke-interface {v0, p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;->drawSubDisplay(Ljava/util/ArrayList;)I

    move-result p1
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_23} :catch_27

    if-nez p1, :cond_26

    const/4 v1, 0x1

    :cond_26
    return v1

    .line 331
    :catch_27
    move-exception p1

    .line 332
    sget-object p1, Lcom/android/server/display/SubLcdController;->TAG:Ljava/lang/String;

    const-string v0, "RemoteException: fail to drawSubDisplay"

    invoke-static {p1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 333
    return v1
.end method

.method public getSubDisplayInfo(Lcom/lge/display/SubDisplayInfo;)Z
    .registers 5

    .line 296
    new-instance v0, Landroid/util/MutableBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/util/MutableBoolean;-><init>(Z)V

    .line 297
    iget-object v2, p0, Lcom/android/server/display/SubLcdController;->mDualScreenHal:Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

    .line 298
    if-eqz v2, :cond_21

    if-nez p1, :cond_d

    goto :goto_21

    .line 302
    :cond_d
    :try_start_d
    new-instance v1, Lcom/android/server/display/SubLcdController$5;

    invoke-direct {v1, p0, p1, v0}, Lcom/android/server/display/SubLcdController$5;-><init>(Lcom/android/server/display/SubLcdController;Lcom/lge/display/SubDisplayInfo;Landroid/util/MutableBoolean;)V

    invoke-interface {v2, v1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;->getSubDisplayInfo(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getSubDisplayInfoCallback;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_15} :catch_16

    .line 315
    goto :goto_1e

    .line 313
    :catch_16
    move-exception p1

    .line 314
    sget-object p1, Lcom/android/server/display/SubLcdController;->TAG:Ljava/lang/String;

    const-string v1, "RemoteException: fail to getSubDisplayInfo"

    invoke-static {p1, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 316
    :goto_1e
    iget-boolean p1, v0, Landroid/util/MutableBoolean;->value:Z

    return p1

    .line 299
    :cond_21
    :goto_21
    return v1
.end method

.method public getSubDisplayPowerState()I
    .registers 6

    .line 249
    new-instance v0, Landroid/util/MutableInt;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/util/MutableInt;-><init>(I)V

    .line 250
    iget-object v1, p0, Lcom/android/server/display/SubLcdController;->mDualScreenHal:Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

    .line 251
    if-eqz v1, :cond_1b

    .line 253
    :try_start_a
    new-instance v2, Lcom/android/server/display/SubLcdController$4;

    invoke-direct {v2, p0, v0}, Lcom/android/server/display/SubLcdController$4;-><init>(Lcom/android/server/display/SubLcdController;Landroid/util/MutableInt;)V

    invoke-interface {v1, v2}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;->getSubDisplayPowerState(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getSubDisplayPowerStateCallback;)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_12} :catch_13

    .line 265
    goto :goto_1b

    .line 263
    :catch_13
    move-exception v1

    .line 264
    sget-object v2, Lcom/android/server/display/SubLcdController;->TAG:Ljava/lang/String;

    const-string v3, "Failed to read getSubDisplayStateImpl from hal"

    invoke-static {v2, v3, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 267
    :cond_1b
    :goto_1b
    sget-object v1, Lcom/android/server/display/SubLcdController;->TAG:Ljava/lang/String;

    iget v2, v0, Landroid/util/MutableInt;->value:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "received state of cover display during boot sequence is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 268
    iget v0, v0, Landroid/util/MutableInt;->value:I

    return v0
.end method

.method onDualScreenHalDied(J)V
    .registers 6

    .line 135
    sget-object v0, Lcom/android/server/display/SubLcdController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "LPWG hal service died cookie: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    iget-object p1, p0, Lcom/android/server/display/SubLcdController;->mLock:Ljava/lang/Object;

    monitor-enter p1

    .line 137
    const/4 p2, 0x0

    :try_start_1c
    iput-object p2, p0, Lcom/android/server/display/SubLcdController;->mDualScreenHal:Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

    .line 138
    monitor-exit p1

    .line 139
    return-void

    .line 138
    :catchall_20
    move-exception p2

    monitor-exit p1
    :try_end_22
    .catchall {:try_start_1c .. :try_end_22} :catchall_20

    throw p2
.end method

.method public registerSubDisplayCallback(Ljava/lang/String;Landroid/hardware/display/ISubDisplayCallback;)V
    .registers 9

    .line 272
    iget-object v0, p0, Lcom/android/server/display/SubLcdController;->mSubDisplayCallbackList:Ljava/util/HashMap;

    monitor-enter v0

    .line 273
    :try_start_3
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "@"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 274
    sget-object v2, Lcom/android/server/display/SubLcdController;->TAG:Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Register Sub Display State Callback "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " / package = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " / new = "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 275
    iget-object p1, p0, Lcom/android/server/display/SubLcdController;->mSubDisplayCallbackList:Ljava/util/HashMap;

    invoke-virtual {p1, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/display/ISubDisplayCallback;

    .line 276
    if-eqz p1, :cond_5d

    .line 277
    iget-object v2, p0, Lcom/android/server/display/SubLcdController;->mSubDisplayCallback:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 279
    :cond_5d
    iget-object p1, p0, Lcom/android/server/display/SubLcdController;->mSubDisplayCallback:Landroid/os/RemoteCallbackList;

    invoke-virtual {p1, p2, v1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;Ljava/lang/Object;)Z

    .line 280
    iget-object p1, p0, Lcom/android/server/display/SubLcdController;->mSubDisplayCallbackList:Ljava/util/HashMap;

    invoke-virtual {p1, v1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 281
    monitor-exit v0

    .line 282
    return-void

    .line 281
    :catchall_69
    move-exception p1

    monitor-exit v0
    :try_end_6b
    .catchall {:try_start_3 .. :try_end_6b} :catchall_69

    throw p1
.end method

.method public setSubDisplayBrightness(I)V
    .registers 4

    .line 192
    sget-object v0, Lcom/android/server/display/SubLcdController;->TAG:Ljava/lang/String;

    const-string v1, "send MSG_SET_BRIGHTNESS message"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    iget-object v0, p0, Lcom/android/server/display/SubLcdController;->mSubLcdHandler:Lcom/android/server/display/SubLcdController$SubLcdHandler;

    const/16 v1, 0x1f6

    invoke-virtual {v0, v1}, Lcom/android/server/display/SubLcdController$SubLcdHandler;->removeMessages(I)V

    .line 194
    iget-object v0, p0, Lcom/android/server/display/SubLcdController;->mSubLcdHandler:Lcom/android/server/display/SubLcdController$SubLcdHandler;

    invoke-virtual {v0, v1}, Lcom/android/server/display/SubLcdController$SubLcdHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 195
    iput p1, v0, Landroid/os/Message;->arg1:I

    .line 196
    iget-object p1, p0, Lcom/android/server/display/SubLcdController;->mSubLcdHandler:Lcom/android/server/display/SubLcdController$SubLcdHandler;

    invoke-virtual {p1, v0}, Lcom/android/server/display/SubLcdController$SubLcdHandler;->sendMessage(Landroid/os/Message;)Z

    .line 197
    return-void
.end method

.method public setSubDisplayBrightnessImpl(I)V
    .registers 6

    .line 201
    iget-object v0, p0, Lcom/android/server/display/SubLcdController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 202
    :try_start_3
    iget-object v1, p0, Lcom/android/server/display/SubLcdController;->mDualScreenHal:Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

    if-nez v1, :cond_9

    .line 203
    monitor-exit v0

    return-void

    .line 205
    :cond_9
    iput p1, p0, Lcom/android/server/display/SubLcdController;->mCurrentSubLcdBrightness:I

    .line 206
    sget-object v1, Lcom/android/server/display/SubLcdController;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Set SubLcd brightness = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_35

    .line 208
    :try_start_23
    iget-object p1, p0, Lcom/android/server/display/SubLcdController;->mDualScreenHal:Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

    iget v1, p0, Lcom/android/server/display/SubLcdController;->mCurrentSubLcdBrightness:I

    invoke-interface {p1, v1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;->setSubDisplayBrightness(I)I
    :try_end_2a
    .catch Landroid/os/RemoteException; {:try_start_23 .. :try_end_2a} :catch_2b
    .catchall {:try_start_23 .. :try_end_2a} :catchall_35

    .line 211
    goto :goto_33

    .line 209
    :catch_2b
    move-exception p1

    .line 210
    :try_start_2c
    sget-object p1, Lcom/android/server/display/SubLcdController;->TAG:Ljava/lang/String;

    const-string v1, "fail to set status"

    invoke-static {p1, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    :goto_33
    monitor-exit v0

    .line 213
    return-void

    .line 212
    :catchall_35
    move-exception p1

    monitor-exit v0
    :try_end_37
    .catchall {:try_start_2c .. :try_end_37} :catchall_35

    throw p1
.end method

.method public setSubDisplayPowerState(Z)Z
    .registers 4

    .line 216
    const/4 v0, 0x1

    if-eqz p1, :cond_1d

    .line 217
    sget-object p1, Lcom/android/server/display/SubLcdController;->TAG:Ljava/lang/String;

    const-string v1, "sent MSG_STATE_TO_ON message"

    invoke-static {p1, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    iget-object p1, p0, Lcom/android/server/display/SubLcdController;->mSubLcdHandler:Lcom/android/server/display/SubLcdController$SubLcdHandler;

    const/16 v1, 0x1f4

    invoke-virtual {p1, v1}, Lcom/android/server/display/SubLcdController$SubLcdHandler;->removeMessages(I)V

    .line 219
    iget-object p1, p0, Lcom/android/server/display/SubLcdController;->mSubLcdHandler:Lcom/android/server/display/SubLcdController$SubLcdHandler;

    invoke-virtual {p1, v1}, Lcom/android/server/display/SubLcdController$SubLcdHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    .line 220
    iget-object v1, p0, Lcom/android/server/display/SubLcdController;->mSubLcdHandler:Lcom/android/server/display/SubLcdController$SubLcdHandler;

    invoke-virtual {v1, p1}, Lcom/android/server/display/SubLcdController$SubLcdHandler;->sendMessage(Landroid/os/Message;)Z

    .line 221
    return v0

    .line 223
    :cond_1d
    sget-object p1, Lcom/android/server/display/SubLcdController;->TAG:Ljava/lang/String;

    const-string v1, "sent MSG_STATE_TO_OFF message"

    invoke-static {p1, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    iget-object p1, p0, Lcom/android/server/display/SubLcdController;->mSubLcdHandler:Lcom/android/server/display/SubLcdController$SubLcdHandler;

    const/16 v1, 0x1f5

    invoke-virtual {p1, v1}, Lcom/android/server/display/SubLcdController$SubLcdHandler;->removeMessages(I)V

    .line 225
    iget-object p1, p0, Lcom/android/server/display/SubLcdController;->mSubLcdHandler:Lcom/android/server/display/SubLcdController$SubLcdHandler;

    invoke-virtual {p1, v1}, Lcom/android/server/display/SubLcdController$SubLcdHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    .line 226
    iget-object v1, p0, Lcom/android/server/display/SubLcdController;->mSubLcdHandler:Lcom/android/server/display/SubLcdController$SubLcdHandler;

    invoke-virtual {v1, p1}, Lcom/android/server/display/SubLcdController$SubLcdHandler;->sendMessage(Landroid/os/Message;)Z

    .line 227
    return v0
.end method

.method public setSubDisplayPowerStateImpl(Z)Z
    .registers 7

    .line 232
    iget-object v0, p0, Lcom/android/server/display/SubLcdController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 233
    :try_start_3
    iget-object v1, p0, Lcom/android/server/display/SubLcdController;->mDualScreenHal:Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    .line 234
    monitor-exit v0

    return v2

    .line 236
    :cond_a
    sget-object v1, Lcom/android/server/display/SubLcdController;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SET SubLcd Power state = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_22
    .catchall {:try_start_3 .. :try_end_22} :catchall_3b

    .line 238
    :try_start_22
    iget-object v1, p0, Lcom/android/server/display/SubLcdController;->mDualScreenHal:Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

    invoke-interface {v1, p1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;->setSubDisplayPowerState(Z)I

    .line 239
    iget-object p1, p0, Lcom/android/server/display/SubLcdController;->mDualScreenHal:Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

    iget v1, p0, Lcom/android/server/display/SubLcdController;->mCurrentSubLcdBrightness:I

    invoke-interface {p1, v1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;->setSubDisplayBrightness(I)I
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_22 .. :try_end_2e} :catch_31
    .catchall {:try_start_22 .. :try_end_2e} :catchall_3b

    .line 240
    :try_start_2e
    monitor-exit v0

    const/4 p1, 0x1

    return p1

    .line 241
    :catch_31
    move-exception p1

    .line 242
    sget-object p1, Lcom/android/server/display/SubLcdController;->TAG:Ljava/lang/String;

    const-string v1, "fail to set status"

    invoke-static {p1, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 243
    monitor-exit v0

    return v2

    .line 245
    :catchall_3b
    move-exception p1

    monitor-exit v0
    :try_end_3d
    .catchall {:try_start_2e .. :try_end_3d} :catchall_3b

    throw p1
.end method

.method public unregisterSubDisplayCallback(Ljava/lang/String;)V
    .registers 7

    .line 285
    iget-object v0, p0, Lcom/android/server/display/SubLcdController;->mSubDisplayCallbackList:Ljava/util/HashMap;

    monitor-enter v0

    .line 286
    :try_start_3
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "@"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 287
    sget-object v2, Lcom/android/server/display/SubLcdController;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unregister Sub Display State package = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " / new = "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 288
    iget-object p1, p0, Lcom/android/server/display/SubLcdController;->mSubDisplayCallbackList:Ljava/util/HashMap;

    invoke-virtual {p1, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/display/ISubDisplayCallback;

    .line 289
    if-eqz p1, :cond_4f

    .line 290
    iget-object v1, p0, Lcom/android/server/display/SubLcdController;->mSubDisplayCallback:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 292
    :cond_4f
    monitor-exit v0

    .line 293
    return-void

    .line 292
    :catchall_51
    move-exception p1

    monitor-exit v0
    :try_end_53
    .catchall {:try_start_3 .. :try_end_53} :catchall_51

    throw p1
.end method
