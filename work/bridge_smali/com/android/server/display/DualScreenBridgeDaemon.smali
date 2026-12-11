.class public Lcom/android/server/display/DualScreenBridgeDaemon;
.super Ljava/lang/Object;
.source "DualScreenBridgeDaemon.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/display/DualScreenBridgeDaemon$BinderServiceEx;
    }
.end annotation


# static fields
.field private static final SERVICE_NAME:Ljava/lang/String; = "dualscreen_ex"

.field private static final TAG:Ljava/lang/String; = "DualScreenBridgeDaemon"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static main([Ljava/lang/String;)V
    .registers 7

    .line 37
    const-string p0, "starting"

    const-string v0, "DualScreenBridgeDaemon"

    invoke-static {v0, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 38
    invoke-static {}, Landroid/os/Looper;->prepareMainLooper()V

    .line 43
    new-instance p0, Lcom/android/server/display/SubLcdController;

    const/4 v1, 0x0

    move-object v2, v1

    check-cast v2, Landroid/content/Context;

    invoke-direct {p0, v1}, Lcom/android/server/display/SubLcdController;-><init>(Landroid/content/Context;)V

    .line 45
    new-instance v1, Lcom/android/server/display/DualScreenBridgeDaemon$BinderServiceEx;

    invoke-direct {v1, p0}, Lcom/android/server/display/DualScreenBridgeDaemon$BinderServiceEx;-><init>(Lcom/android/server/display/SubLcdController;)V

    const-string v2, "dualscreen_ex"

    invoke-static {v2, v1}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 46
    const-string v1, "registered \'dualscreen_ex\'"

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 52
    invoke-static {}, Landroid/app/ActivityThread;->systemMain()Landroid/app/ActivityThread;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/ActivityThread;->getSystemContext()Landroid/app/ContextImpl;

    move-result-object v1

    .line 57
    new-instance v2, Lcom/android/server/display/CoverDisplayPowerBridge;

    invoke-direct {v2}, Lcom/android/server/display/CoverDisplayPowerBridge;-><init>()V

    .line 58
    invoke-virtual {v2}, Lcom/android/server/display/CoverDisplayPowerBridge;->start()Z

    move-result v3

    if-eqz v3, :cond_51

    .line 59
    nop

    .line 60
    invoke-virtual {v2}, Lcom/android/server/display/CoverDisplayPowerBridge;->getCoverDisplayCableStatus()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "cover display power bridge started, cable status="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 59
    invoke-static {v0, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_56

    .line 62
    :cond_51
    const-string v3, "cover display power bridge unavailable; DS2 will not auto-power (cover window still works)"

    invoke-static {v0, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    :goto_56
    new-instance v3, Lcom/android/server/display/CoverWindowRenderer;

    new-instance v4, Landroid/os/Handler;

    .line 70
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v3, p0, v4}, Lcom/android/server/display/CoverWindowRenderer;-><init>(Lcom/android/server/display/SubLcdController;Landroid/os/Handler;)V

    .line 71
    invoke-virtual {v3}, Lcom/android/server/display/CoverWindowRenderer;->start()V

    .line 78
    new-instance p0, Lcom/android/server/display/DualScreenBridgeDaemon$1;

    invoke-direct {p0, v3, v1}, Lcom/android/server/display/DualScreenBridgeDaemon$1;-><init>(Lcom/android/server/display/CoverWindowRenderer;Landroid/content/Context;)V

    invoke-virtual {v2, p0}, Lcom/android/server/display/CoverDisplayPowerBridge;->setCoverStateListener(Lcom/android/server/display/CoverDisplayPowerBridge$CoverStateListener;)V

    .line 92
    new-instance p0, Lcom/android/server/display/DualScreenBridgeDaemon$2;

    invoke-direct {p0}, Lcom/android/server/display/DualScreenBridgeDaemon$2;-><init>()V

    invoke-virtual {v2, p0}, Lcom/android/server/display/CoverDisplayPowerBridge;->setCoverDisplayAttachListener(Lcom/android/server/display/CoverDisplayPowerBridge$CoverDisplayAttachListener;)V

    .line 105
    invoke-static {}, Lcom/android/server/display/TouchEnabler;->enableTouchReporting()Z

    .line 111
    invoke-static {v1}, Lcom/android/server/display/DisplayRotationFix;->watch(Landroid/content/Context;)V

    .line 122
    invoke-static {v1, v2}, Lcom/android/server/display/ScreenWakeWatcher;->start(Landroid/content/Context;Lcom/android/server/display/CoverDisplayPowerBridge;)V

    .line 130
    invoke-static {}, Lcom/android/server/display/BrightnessSync;->start()V

    .line 134
    invoke-static {}, Lcom/android/server/display/ScreenshotMirror;->start()V

    invoke-static {v1}, Lcom/android/server/display/Ds2TouchSync;->start(Landroid/content/Context;)V

    .line 136
    const-string p0, "entering loop"

    invoke-static {v0, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    invoke-static {}, Landroid/os/Looper;->loop()V

    .line 138
    return-void
.end method
