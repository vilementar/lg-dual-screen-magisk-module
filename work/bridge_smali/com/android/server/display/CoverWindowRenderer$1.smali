.class Lcom/android/server/display/CoverWindowRenderer$1;
.super Ljava/lang/Object;
.source "CoverWindowRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/display/CoverWindowRenderer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/display/CoverWindowRenderer;


# direct methods
.method constructor <init>(Lcom/android/server/display/CoverWindowRenderer;)V
    .registers 2

    .line 252
    iput-object p1, p0, Lcom/android/server/display/CoverWindowRenderer$1;->this$0:Lcom/android/server/display/CoverWindowRenderer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 255
    iget-object v0, p0, Lcom/android/server/display/CoverWindowRenderer$1;->this$0:Lcom/android/server/display/CoverWindowRenderer;

    invoke-static {v0}, Lcom/android/server/display/CoverWindowRenderer;->-$$Nest$fgetmRunning(Lcom/android/server/display/CoverWindowRenderer;)Z

    move-result v0

    if-eqz v0, :cond_2b

    iget-object v0, p0, Lcom/android/server/display/CoverWindowRenderer$1;->this$0:Lcom/android/server/display/CoverWindowRenderer;

    invoke-static {v0}, Lcom/android/server/display/CoverWindowRenderer;->-$$Nest$fgetmCoverClosed(Lcom/android/server/display/CoverWindowRenderer;)Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_2b

    .line 259
    :cond_11
    :try_start_11
    iget-object v0, p0, Lcom/android/server/display/CoverWindowRenderer$1;->this$0:Lcom/android/server/display/CoverWindowRenderer;

    invoke-virtual {v0}, Lcom/android/server/display/CoverWindowRenderer;->render()V
    :try_end_16
    .catchall {:try_start_11 .. :try_end_16} :catchall_17

    .line 262
    goto :goto_1f

    .line 260
    :catchall_17
    move-exception v0

    .line 261
    const-string v1, "CoverWindowRenderer"

    const-string v2, "render failed"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 263
    :goto_1f
    iget-object v0, p0, Lcom/android/server/display/CoverWindowRenderer$1;->this$0:Lcom/android/server/display/CoverWindowRenderer;

    invoke-static {v0}, Lcom/android/server/display/CoverWindowRenderer;->-$$Nest$fgetmHandler(Lcom/android/server/display/CoverWindowRenderer;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x4e20

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 264
    return-void

    .line 256
    :cond_2b
    :goto_2b
    return-void
.end method
