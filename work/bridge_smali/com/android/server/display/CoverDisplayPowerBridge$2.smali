.class Lcom/android/server/display/CoverDisplayPowerBridge$2;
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

    .line 125
    iput-object p1, p0, Lcom/android/server/display/CoverDisplayPowerBridge$2;->this$0:Lcom/android/server/display/CoverDisplayPowerBridge;

    invoke-direct {p0}, Lvendor/lge/hardware/accessory/uevent/V1_0/IAccessoryCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public notifyAccessoryChange(II)V
    .registers 9

    .line 128
    if-eqz p2, :cond_3

    .line 129
    return-void

    .line 131
    :cond_3
    iget-object p2, p0, Lcom/android/server/display/CoverDisplayPowerBridge$2;->this$0:Lcom/android/server/display/CoverDisplayPowerBridge;

    invoke-static {p2}, Lcom/android/server/display/CoverDisplayPowerBridge;->-$$Nest$fgetmLock(Lcom/android/server/display/CoverDisplayPowerBridge;)Ljava/lang/Object;

    move-result-object p2

    monitor-enter p2

    .line 132
    :try_start_a
    iget-object v0, p0, Lcom/android/server/display/CoverDisplayPowerBridge$2;->this$0:Lcom/android/server/display/CoverDisplayPowerBridge;

    invoke-static {v0}, Lcom/android/server/display/CoverDisplayPowerBridge;->-$$Nest$fgetmSmartCoverState(Lcom/android/server/display/CoverDisplayPowerBridge;)I

    move-result v0

    if-ne v0, p1, :cond_14

    .line 133
    monitor-exit p2

    return-void

    .line 135
    :cond_14
    iget-object v0, p0, Lcom/android/server/display/CoverDisplayPowerBridge$2;->this$0:Lcom/android/server/display/CoverDisplayPowerBridge;

    invoke-static {v0, p1}, Lcom/android/server/display/CoverDisplayPowerBridge;->-$$Nest$fputmSmartCoverState(Lcom/android/server/display/CoverDisplayPowerBridge;I)V

    .line 136
    monitor-exit p2
    :try_end_1a
    .catchall {:try_start_a .. :try_end_1a} :catchall_69

    .line 140
    const/4 p2, 0x1

    const/4 v0, 0x0

    if-nez p1, :cond_20

    const/4 v1, 0x1

    goto :goto_21

    :cond_20
    const/4 v1, 0x0

    .line 141
    :goto_21
    const-string v2, "CoverDisplayPowerBridge"

    .line 142
    if-eqz v1, :cond_28

    const-string v3, "open"

    goto :goto_2a

    :cond_28
    const-string v3, "closed"

    :goto_2a
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "smart cover (hinge) state changed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v4, " ("

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, ")"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 141
    invoke-static {v2, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    iget-object p1, p0, Lcom/android/server/display/CoverDisplayPowerBridge$2;->this$0:Lcom/android/server/display/CoverDisplayPowerBridge;

    invoke-static {p1}, Lcom/android/server/display/CoverDisplayPowerBridge;->-$$Nest$fgetmCoverStateListener(Lcom/android/server/display/CoverDisplayPowerBridge;)Lcom/android/server/display/CoverDisplayPowerBridge$CoverStateListener;

    move-result-object p1

    .line 153
    if-eqz p1, :cond_68

    .line 155
    if-nez v1, :cond_5b

    goto :goto_5c

    :cond_5b
    const/4 p2, 0x0

    :goto_5c
    :try_start_5c
    invoke-interface {p1, p2}, Lcom/android/server/display/CoverDisplayPowerBridge$CoverStateListener;->onCoverClosedChanged(Z)V
    :try_end_5f
    .catchall {:try_start_5c .. :try_end_5f} :catchall_60

    .line 158
    goto :goto_68

    .line 156
    :catchall_60
    move-exception p1

    .line 157
    const-string p2, "CoverDisplayPowerBridge"

    const-string v0, "cover state listener threw"

    invoke-static {p2, v0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 160
    :cond_68
    :goto_68
    return-void

    .line 136
    :catchall_69
    move-exception p1

    :try_start_6a
    monitor-exit p2
    :try_end_6b
    .catchall {:try_start_6a .. :try_end_6b} :catchall_69

    throw p1
.end method
