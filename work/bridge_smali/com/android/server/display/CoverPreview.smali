.class public Lcom/android/server/display/CoverPreview;
.super Ljava/lang/Object;
.source "CoverPreview.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static main([Ljava/lang/String;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 12
    invoke-static {}, Landroid/os/Looper;->prepareMainLooper()V

    .line 13
    new-instance p0, Lcom/android/server/display/CoverWindowRenderer;

    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Lcom/android/server/display/CoverWindowRenderer;-><init>(Lcom/android/server/display/SubLcdController;Landroid/os/Handler;)V

    .line 14
    invoke-virtual {p0}, Lcom/android/server/display/CoverWindowRenderer;->drawFrame()Z

    .line 15
    invoke-virtual {p0}, Lcom/android/server/display/CoverWindowRenderer;->frameBitmap()Landroid/graphics/Bitmap;

    move-result-object p0

    .line 16
    const-string v0, "android.graphics.Bitmap$CompressFormat"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 17
    const-string v1, "PNG"

    invoke-static {v0, v1}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v1

    .line 18
    const-class v2, Landroid/graphics/Bitmap;

    const/4 v3, 0x3

    new-array v4, v3, [Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x1

    aput-object v0, v4, v6

    const-class v0, Ljava/io/OutputStream;

    const/4 v7, 0x2

    aput-object v0, v4, v7

    const-string v0, "compress"

    invoke-virtual {v2, v0, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 19
    new-instance v2, Ljava/io/FileOutputStream;

    const-string v4, "/data/local/tmp/cover.png"

    invoke-direct {v2, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 20
    :try_start_3b
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const/16 v8, 0x64

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v1, v3, v5

    aput-object v8, v3, v6

    aput-object v2, v3, v7

    invoke-virtual {v0, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ok="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_69
    .catchall {:try_start_3b .. :try_end_69} :catchall_6d

    .line 21
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 22
    return-void

    .line 19
    :catchall_6d
    move-exception p0

    :try_start_6e
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_71
    .catchall {:try_start_6e .. :try_end_71} :catchall_72

    goto :goto_76

    :catchall_72
    move-exception v0

    invoke-static {p0, v0}, Lcom/android/server/display/AppSwitchServer$$ExternalSyntheticBackport0;->m(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_76
    throw p0
.end method
