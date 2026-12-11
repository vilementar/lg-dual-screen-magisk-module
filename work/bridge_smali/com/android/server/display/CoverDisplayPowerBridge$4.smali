.class Lcom/android/server/display/CoverDisplayPowerBridge$4;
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

    .line 173
    iput-object p1, p0, Lcom/android/server/display/CoverDisplayPowerBridge$4;->this$0:Lcom/android/server/display/CoverDisplayPowerBridge;

    invoke-direct {p0}, Lvendor/lge/hardware/accessory/uevent/V1_0/IAccessoryCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public notifyAccessoryChange(II)V
    .registers 4

    .line 176
    const/16 v0, 0x8

    if-ne p2, v0, :cond_1c

    .line 177
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "HAL requested cover power recovery: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "CoverDisplayPowerBridge"

    invoke-static {p2, p1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    :cond_1c
    return-void
.end method
