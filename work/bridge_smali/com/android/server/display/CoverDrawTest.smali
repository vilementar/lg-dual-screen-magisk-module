.class public Lcom/android/server/display/CoverDrawTest;
.super Ljava/lang/Object;
.source "CoverDrawTest.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static main([Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 18
    invoke-static {}, Landroid/os/Looper;->prepareMainLooper()V

    .line 20
    new-instance p0, Lcom/android/server/display/SubLcdController;

    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/android/server/display/SubLcdController;-><init>(Landroid/content/Context;)V

    .line 22
    const-wide/16 v0, 0x5dc

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 26
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/server/display/SubLcdController;->setSubDisplayPowerState(Z)Z

    .line 27
    const-wide/16 v0, 0x3e8

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 29
    new-instance v0, Lcom/android/server/display/CoverWindowRenderer;

    new-instance v1, Landroid/os/Handler;

    .line 30
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v0, p0, v1}, Lcom/android/server/display/CoverWindowRenderer;-><init>(Lcom/android/server/display/SubLcdController;Landroid/os/Handler;)V

    .line 31
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "rendering one frame..."

    invoke-virtual {p0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 32
    invoke-virtual {v0}, Lcom/android/server/display/CoverWindowRenderer;->render()V

    .line 33
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "done"

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 35
    const-wide/16 v0, 0x7d0

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 36
    return-void
.end method
