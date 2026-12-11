.class final Lcom/android/server/display/SubLcdController$ServiceNotification;
.super Landroid/hidl/manager/V1_0/IServiceNotification$Stub;
.source "SubLcdController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/display/SubLcdController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "ServiceNotification"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/display/SubLcdController;


# direct methods
.method constructor <init>(Lcom/android/server/display/SubLcdController;)V
    .registers 2

    .line 74
    iput-object p1, p0, Lcom/android/server/display/SubLcdController$ServiceNotification;->this$0:Lcom/android/server/display/SubLcdController;

    invoke-direct {p0}, Landroid/hidl/manager/V1_0/IServiceNotification$Stub;-><init>()V

    .line 75
    return-void
.end method


# virtual methods
.method public onRegistration(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 79
    const-string p2, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d

    .line 80
    iget-object p1, p0, Lcom/android/server/display/SubLcdController$ServiceNotification;->this$0:Lcom/android/server/display/SubLcdController;

    invoke-virtual {p1}, Lcom/android/server/display/SubLcdController;->connectToIDualScreenProxy()V

    .line 82
    :cond_d
    return-void
.end method
