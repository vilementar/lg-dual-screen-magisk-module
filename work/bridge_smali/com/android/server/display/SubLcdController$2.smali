.class Lcom/android/server/display/SubLcdController$2;
.super Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenSubDisplayCallback$Stub;
.source "SubLcdController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/display/SubLcdController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/display/SubLcdController;


# direct methods
.method constructor <init>(Lcom/android/server/display/SubLcdController;)V
    .registers 2

    .line 61
    iput-object p1, p0, Lcom/android/server/display/SubLcdController$2;->this$0:Lcom/android/server/display/SubLcdController;

    invoke-direct {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenSubDisplayCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public notifyStateChanged(I)V
    .registers 5

    .line 64
    iget-object v0, p0, Lcom/android/server/display/SubLcdController$2;->this$0:Lcom/android/server/display/SubLcdController;

    invoke-static {v0, p1}, Lcom/android/server/display/SubLcdController;->-$$Nest$fputmReceivedSubDisplayState(Lcom/android/server/display/SubLcdController;I)V

    .line 65
    invoke-static {}, Lcom/android/server/display/SubLcdController;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/display/SubLcdController$2;->this$0:Lcom/android/server/display/SubLcdController;

    invoke-static {v0}, Lcom/android/server/display/SubLcdController;->-$$Nest$fgetmReceivedSubDisplayState(Lcom/android/server/display/SubLcdController;)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mReceivedSubDisplayState state : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    iget-object p1, p0, Lcom/android/server/display/SubLcdController$2;->this$0:Lcom/android/server/display/SubLcdController;

    invoke-static {p1}, Lcom/android/server/display/SubLcdController;->-$$Nest$fgetmSubLcdHandler(Lcom/android/server/display/SubLcdController;)Lcom/android/server/display/SubLcdController$SubLcdHandler;

    move-result-object p1

    const/16 v0, 0x1f7

    invoke-virtual {p1, v0}, Lcom/android/server/display/SubLcdController$SubLcdHandler;->removeMessages(I)V

    .line 67
    iget-object p1, p0, Lcom/android/server/display/SubLcdController$2;->this$0:Lcom/android/server/display/SubLcdController;

    invoke-static {p1}, Lcom/android/server/display/SubLcdController;->-$$Nest$fgetmSubLcdHandler(Lcom/android/server/display/SubLcdController;)Lcom/android/server/display/SubLcdController$SubLcdHandler;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/server/display/SubLcdController$SubLcdHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    .line 68
    iget-object v0, p0, Lcom/android/server/display/SubLcdController$2;->this$0:Lcom/android/server/display/SubLcdController;

    invoke-static {v0}, Lcom/android/server/display/SubLcdController;->-$$Nest$fgetmReceivedSubDisplayState(Lcom/android/server/display/SubLcdController;)I

    move-result v0

    iput v0, p1, Landroid/os/Message;->arg1:I

    .line 69
    iget-object v0, p0, Lcom/android/server/display/SubLcdController$2;->this$0:Lcom/android/server/display/SubLcdController;

    invoke-static {v0}, Lcom/android/server/display/SubLcdController;->-$$Nest$fgetmSubLcdHandler(Lcom/android/server/display/SubLcdController;)Lcom/android/server/display/SubLcdController$SubLcdHandler;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/server/display/SubLcdController$SubLcdHandler;->sendMessage(Landroid/os/Message;)Z

    .line 70
    return-void
.end method
