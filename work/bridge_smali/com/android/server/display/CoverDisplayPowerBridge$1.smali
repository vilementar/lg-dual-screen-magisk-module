.class Lcom/android/server/display/CoverDisplayPowerBridge$1;
.super Lvendor/lge/hardware/accessory/uevent/V1_0/IAccessoryCallback$Stub;
.source "CoverDisplayPowerBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/display/CoverDisplayPowerBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/display/CoverDisplayPowerBridge;


# direct methods
.method constructor <init>(Lcom/android/server/display/CoverDisplayPowerBridge;)V
    .registers 2

    .line 108
    iput-object p1, p0, Lcom/android/server/display/CoverDisplayPowerBridge$1;->this$0:Lcom/android/server/display/CoverDisplayPowerBridge;

    invoke-direct {p0}, Lvendor/lge/hardware/accessory/uevent/V1_0/IAccessoryCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public notifyAccessoryChange(II)V
    .registers 5

    .line 111
    const/4 v0, 0x5

    if-eq p2, v0, :cond_4

    .line 112
    return-void

    .line 114
    :cond_4
    iget-object p2, p0, Lcom/android/server/display/CoverDisplayPowerBridge$1;->this$0:Lcom/android/server/display/CoverDisplayPowerBridge;

    invoke-static {p2}, Lcom/android/server/display/CoverDisplayPowerBridge;->-$$Nest$fgetmLock(Lcom/android/server/display/CoverDisplayPowerBridge;)Ljava/lang/Object;

    move-result-object p2

    monitor-enter p2

    .line 115
    :try_start_b
    iget-object v0, p0, Lcom/android/server/display/CoverDisplayPowerBridge$1;->this$0:Lcom/android/server/display/CoverDisplayPowerBridge;

    invoke-static {v0}, Lcom/android/server/display/CoverDisplayPowerBridge;->-$$Nest$fgetmReceivedCoverHallICState(Lcom/android/server/display/CoverDisplayPowerBridge;)I

    move-result v0

    if-ne v0, p1, :cond_15

    .line 116
    monitor-exit p2

    return-void

    .line 118
    :cond_15
    iget-object v0, p0, Lcom/android/server/display/CoverDisplayPowerBridge$1;->this$0:Lcom/android/server/display/CoverDisplayPowerBridge;

    invoke-static {v0, p1}, Lcom/android/server/display/CoverDisplayPowerBridge;->-$$Nest$fputmReceivedCoverHallICState(Lcom/android/server/display/CoverDisplayPowerBridge;I)V

    .line 119
    monitor-exit p2
    :try_end_1b
    .catchall {:try_start_b .. :try_end_1b} :catchall_39

    .line 120
    const-string p2, "CoverDisplayPowerBridge"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "cover state changed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    iget-object p2, p0, Lcom/android/server/display/CoverDisplayPowerBridge$1;->this$0:Lcom/android/server/display/CoverDisplayPowerBridge;

    invoke-static {p2, p1}, Lcom/android/server/display/CoverDisplayPowerBridge;->-$$Nest$monCoverStateChanged(Lcom/android/server/display/CoverDisplayPowerBridge;I)V

    .line 122
    return-void

    .line 119
    :catchall_39
    move-exception p1

    :try_start_3a
    monitor-exit p2
    :try_end_3b
    .catchall {:try_start_3a .. :try_end_3b} :catchall_39

    throw p1
.end method
