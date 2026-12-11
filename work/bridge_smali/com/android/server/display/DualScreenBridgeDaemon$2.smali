.class Lcom/android/server/display/DualScreenBridgeDaemon$2;
.super Ljava/lang/Object;
.source "DualScreenBridgeDaemon.java"

# interfaces
.implements Lcom/android/server/display/CoverDisplayPowerBridge$CoverDisplayAttachListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/display/DualScreenBridgeDaemon;->main([Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCoverDisplayAttached()V
    .registers 4

    .line 96
    invoke-static {}, Lcom/android/server/display/TouchEnabler;->enableTouchReporting()Z

    move-result v0

    .line 97
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DS2 attached: enableTouchReporting -> "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DualScreenBridgeDaemon"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    invoke-static {}, Lcom/android/server/display/BrightnessSync;->resync()V

    .line 100
    return-void
.end method
