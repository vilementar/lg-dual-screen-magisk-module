.class final Lcom/android/server/display/SubLcdController$SubLcdHandlerThread;
.super Landroid/os/HandlerThread;
.source "SubLcdController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/display/SubLcdController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "SubLcdHandlerThread"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/display/SubLcdController;


# direct methods
.method public constructor <init>(Lcom/android/server/display/SubLcdController;)V
    .registers 3

    .line 142
    iput-object p1, p0, Lcom/android/server/display/SubLcdController$SubLcdHandlerThread;->this$0:Lcom/android/server/display/SubLcdController;

    .line 143
    invoke-static {}, Lcom/android/server/display/SubLcdController;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ":SubLcdHandlerThread"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, -0x4

    invoke-direct {p0, p1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 144
    return-void
.end method
