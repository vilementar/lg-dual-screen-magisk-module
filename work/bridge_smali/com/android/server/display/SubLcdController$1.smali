.class Lcom/android/server/display/SubLcdController$1;
.super Landroid/os/RemoteCallbackList;
.source "SubLcdController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/display/SubLcdController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/RemoteCallbackList<",
        "Landroid/hardware/display/ISubDisplayCallback;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/display/SubLcdController;


# direct methods
.method constructor <init>(Lcom/android/server/display/SubLcdController;)V
    .registers 2

    .line 51
    iput-object p1, p0, Lcom/android/server/display/SubLcdController$1;->this$0:Lcom/android/server/display/SubLcdController;

    invoke-direct {p0}, Landroid/os/RemoteCallbackList;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallbackDied(Landroid/hardware/display/ISubDisplayCallback;Ljava/lang/Object;)V
    .registers 7

    .line 54
    iget-object v0, p0, Lcom/android/server/display/SubLcdController$1;->this$0:Lcom/android/server/display/SubLcdController;

    invoke-static {v0}, Lcom/android/server/display/SubLcdController;->-$$Nest$fgetmSubDisplayCallbackList(Lcom/android/server/display/SubLcdController;)Ljava/util/HashMap;

    move-result-object v0

    monitor-enter v0

    .line 55
    :try_start_7
    check-cast p2, Ljava/lang/String;

    .line 56
    invoke-static {}, Lcom/android/server/display/SubLcdController;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "The remote callback died?? "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " / package = "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    iget-object p1, p0, Lcom/android/server/display/SubLcdController$1;->this$0:Lcom/android/server/display/SubLcdController;

    invoke-static {p1}, Lcom/android/server/display/SubLcdController;->-$$Nest$fgetmSubDisplayCallbackList(Lcom/android/server/display/SubLcdController;)Ljava/util/HashMap;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    monitor-exit v0

    .line 59
    return-void

    .line 58
    :catchall_3c
    move-exception p1

    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_7 .. :try_end_3e} :catchall_3c

    throw p1
.end method

.method public bridge synthetic onCallbackDied(Landroid/os/IInterface;Ljava/lang/Object;)V
    .registers 3

    .line 51
    check-cast p1, Landroid/hardware/display/ISubDisplayCallback;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/display/SubLcdController$1;->onCallbackDied(Landroid/hardware/display/ISubDisplayCallback;Ljava/lang/Object;)V

    return-void
.end method
