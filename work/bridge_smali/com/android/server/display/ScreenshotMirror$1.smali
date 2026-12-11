.class Lcom/android/server/display/ScreenshotMirror$1;
.super Landroid/os/FileObserver;
.source "ScreenshotMirror.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/display/ScreenshotMirror;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 64
    invoke-direct {p0, p1, p2}, Landroid/os/FileObserver;-><init>(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public onEvent(ILjava/lang/String;)V
    .registers 4

    .line 67
    if-eqz p2, :cond_25

    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    const-string v0, ".png"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_f

    goto :goto_25

    .line 70
    :cond_f
    invoke-static {}, Lcom/android/server/display/ScreenshotMirror;->-$$Nest$sfgetsSuppress()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1a

    .line 71
    return-void

    .line 73
    :cond_1a
    new-instance p1, Ljava/io/File;

    const-string v0, "/sdcard/Pictures/Screenshots"

    invoke-direct {p1, v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/android/server/display/ScreenshotMirror;->-$$Nest$smhandle(Ljava/io/File;)V

    .line 74
    return-void

    .line 68
    :cond_25
    :goto_25
    return-void
.end method
