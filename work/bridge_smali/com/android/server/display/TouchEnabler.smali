.class public final Lcom/android/server/display/TouchEnabler;
.super Ljava/lang/Object;
.source "TouchEnabler.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "TouchEnabler"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    return-void
.end method

.method public static enableTouchReporting()Z
    .registers 6

    .line 48
    const-string v0, "TouchEnabler"

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_4
    invoke-static {v1}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$-CC;->getService(Z)Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

    move-result-object v3

    .line 49
    if-nez v3, :cond_10

    .line 50
    const-string v1, "IDualScreen@1.0 unavailable; cannot enable touch reporting"

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 51
    return v2

    .line 53
    :cond_10
    new-instance v4, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;

    invoke-direct {v4}, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;-><init>()V

    .line 54
    iput v2, v4, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;->lpwgMode:I

    .line 55
    iput v1, v4, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;->screenStatus:I

    .line 56
    invoke-interface {v3, v4}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;->setStatus(Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;)I

    move-result v3

    .line 57
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "setStatus(lpwg=DISABLE, screen=ON) -> "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_33} :catch_3f
    .catchall {:try_start_4 .. :try_end_33} :catchall_38

    .line 58
    if-nez v3, :cond_36

    goto :goto_37

    :cond_36
    const/4 v1, 0x0

    :goto_37
    return v1

    .line 62
    :catchall_38
    move-exception v1

    .line 63
    const-string v3, "enableTouchReporting threw"

    invoke-static {v0, v3, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 64
    return v2

    .line 59
    :catch_3f
    move-exception v1

    .line 60
    const-string v3, "enableTouchReporting failed"

    invoke-static {v0, v3, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 61
    return v2
.end method
