.class public final Lcom/android/server/display/ScreenWakeWatcher;
.super Ljava/lang/Object;
.source "ScreenWakeWatcher.java"


# static fields
.field private static final DS2_UNIQUE_ID:Ljava/lang/String; = "local:4"

.field private static final POLL_MS:J = 0x1f4L

.field private static final TAG:Ljava/lang/String; = "ScreenWakeWatcher"

.field private static final USER_ACTIVITY_EVENT_OTHER:I = 0x0

.field private static final WAKE_REASON_DISPLAY_GROUP_TURNED_ON:I = 0xb


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    return-void
.end method

.method private static varargs exec([Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 194
    nop

    .line 196
    const/4 v0, 0x0

    :try_start_2
    new-instance v1, Ljava/lang/ProcessBuilder;

    invoke-direct {v1, p0}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-virtual {v1, p0}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p0
    :try_end_10
    .catchall {:try_start_2 .. :try_end_10} :catchall_4f

    .line 197
    :try_start_10
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 198
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_23
    .catchall {:try_start_10 .. :try_end_23} :catchall_4d

    .line 200
    :goto_23
    :try_start_23
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_33

    .line 201
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_32
    .catchall {:try_start_23 .. :try_end_32} :catchall_43

    goto :goto_23

    .line 203
    :cond_33
    :try_start_33
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 204
    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I

    .line 205
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_3d
    .catchall {:try_start_33 .. :try_end_3d} :catchall_4d

    .line 209
    if-eqz p0, :cond_42

    invoke-virtual {p0}, Ljava/lang/Process;->destroy()V

    .line 205
    :cond_42
    return-object v0

    .line 198
    :catchall_43
    move-exception v1

    :try_start_44
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_47
    .catchall {:try_start_44 .. :try_end_47} :catchall_48

    goto :goto_4c

    :catchall_48
    move-exception v2

    :try_start_49
    invoke-static {v1, v2}, Lcom/android/server/display/AppSwitchServer$$ExternalSyntheticBackport0;->m(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_4c
    throw v1
    :try_end_4d
    .catchall {:try_start_49 .. :try_end_4d} :catchall_4d

    .line 206
    :catchall_4d
    move-exception v1

    goto :goto_51

    :catchall_4f
    move-exception p0

    move-object p0, v0

    .line 207
    :goto_51
    nop

    .line 209
    if-eqz p0, :cond_57

    invoke-virtual {p0}, Ljava/lang/Process;->destroy()V

    .line 207
    :cond_57
    return-object v0
.end method

.method private static isInteractive(Landroid/content/Context;)Z
    .registers 2

    const-class v0, Landroid/os/PowerManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/PowerManager;

    if-eqz p0, :cond_false

    invoke-virtual {p0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result p0

    return p0

    :cond_false
    const/4 p0, 0x0

    return p0
.end method

.method private static isAwake()Z
    .registers 4

    .line 188
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "dumpsys"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "power"

    const/4 v3, 0x1

    aput-object v1, v0, v3

    invoke-static {v0}, Lcom/android/server/display/ScreenWakeWatcher;->exec([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 190
    if-eqz v0, :cond_1c

    const-string v1, "mWakefulness=Awake"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1c

    const/4 v2, 0x1

    :cond_1c
    return v2
.end method

.method static synthetic lambda$start$0(Landroid/content/Context;Lcom/android/server/display/CoverDisplayPowerBridge;)V
    .registers 2

    .line 87
    invoke-static {p0, p1}, Lcom/android/server/display/ScreenWakeWatcher;->loop(Landroid/content/Context;Lcom/android/server/display/CoverDisplayPowerBridge;)V

    return-void
.end method

.method private static loop(Landroid/content/Context;Lcom/android/server/display/CoverDisplayPowerBridge;)V
    .registers 10

    const-string v1, "ScreenWakeWatcher"

    const/4 v5, 0x0

    const/4 v0, 0x1

    :goto_8
    :try_start_8
    invoke-virtual {p1}, Lcom/android/server/display/CoverDisplayPowerBridge;->syncCoverDisplayFromSysfs()V

    invoke-static {p0}, Lcom/android/server/display/ScreenWakeWatcher;->isInteractive(Landroid/content/Context;)Z

    move-result v2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    sget-wide v6, Lcom/android/server/display/Ds2PanelPower;->sLastHingeOpenMs:J

    sub-long/2addr v3, v6

    const-wide/16 v6, 0xbb8

    cmp-long v3, v3, v6

    if-nez v2, :cond_awake

    if-lez v3, :cond_grace_keep

    if-eqz v0, :cond_24

    invoke-static {p0}, Lcom/android/server/display/Ds2PanelPower;->powerOff(Landroid/content/Context;)V

    goto :goto_24

    :cond_grace_keep
    const-wide/16 v3, 0x1f4

    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_8

    :cond_awake
    invoke-virtual {p1}, Lcom/android/server/display/CoverDisplayPowerBridge;->isCaseOpen()Z

    move-result v4

    if-eqz v4, :cond_24

    sget-boolean v4, Lcom/android/server/display/Ds2TouchSync;->sManualOff:Z

    if-nez v4, :cond_24

    if-ltz v3, :cond_20

    if-eqz v0, :cond_20

    add-int/lit8 v5, v5, -0x1

    if-gtz v5, :cond_24

    :cond_20
    const/4 v5, 0x7

    invoke-static {p0}, Lcom/android/server/display/ScreenWakeWatcher;->onWake(Landroid/content/Context;)V
    :try_end_24
    .catch Ljava/lang/InterruptedException; {:try_start_8 .. :try_end_24} :catch_40
    .catchall {:try_start_8 .. :try_end_24} :catchall_31

    :cond_24
    :goto_24
    const-wide/16 v3, 0x1f4

    :try_start_27
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2a
    .catch Ljava/lang/InterruptedException; {:try_start_27 .. :try_end_2a} :catch_40
    .catchall {:try_start_27 .. :try_end_2a} :catchall_31

    move v0, v2

    goto :goto_8

    :catchall_31
    move-exception v2

    :goto_32
    const-string v3, "watch loop error"

    invoke-static {v1, v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-wide/16 v2, 0x1388

    :try_start_39
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3c
    .catch Ljava/lang/InterruptedException; {:try_start_39 .. :try_end_3c} :catch_3e

    goto :goto_8

    :catch_3e
    move-exception p0

    return-void

    :catch_40
    move-exception p0

    return-void
.end method

.method private static onWake(Landroid/content/Context;)V
    .registers 15

    .line 138
    const-string v0, "ScreenWakeWatcher"

    :try_start_2
    const-class v1, Landroid/hardware/display/DisplayManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/display/DisplayManager;

    .line 139
    const-class v2, Landroid/view/Display;

    const-string v3, "getUniqueId"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 143
    const-class v3, Landroid/hardware/display/DisplayManager;

    const-string v5, "DISPLAY_CATEGORY_ALL_INCLUDING_DISABLED"

    .line 144
    invoke-virtual {v3, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 145
    const-class v6, Landroid/hardware/display/DisplayManager;

    const-string v7, "getDisplays"

    const/4 v8, 0x1

    new-array v9, v8, [Ljava/lang/Class;

    const-class v10, Ljava/lang/String;

    aput-object v10, v9, v4

    invoke-virtual {v6, v7, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    .line 146
    nop

    .line 149
    new-array v7, v8, [Ljava/lang/Object;

    aput-object v3, v7, v4

    invoke-virtual {v6, v1, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/view/Display;

    array-length v3, v1

    const/4 v6, 0x0

    :goto_40
    if-ge v6, v3, :cond_57

    aget-object v7, v1, v6

    .line 150
    const-string v9, "local:4"

    new-array v10, v4, [Ljava/lang/Object;

    invoke-virtual {v2, v7, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_54

    .line 151
    nop

    .line 152
    goto :goto_58

    .line 149
    :cond_54
    add-int/lit8 v6, v6, 0x1

    goto :goto_40

    :cond_57
    move-object v7, v5

    .line 155
    :goto_58
    if-nez v7, :cond_60

    .line 156
    const-string p0, "DS2 not currently enumerated; nothing to wake"

    nop

    nop

    nop

    .line 157
    return-void

    .line 159
    :cond_60
    invoke-virtual {v7}, Landroid/view/Display;->getState()I

    move-result v1

    if-eq v1, v8, :cond_6b

    .line 160
    const/4 v3, 0x4

    .line 162
    const/4 v10, 0x2

    const/4 v11, 0x3

    goto :goto_d1

    nop

    :cond_6b
    const-string v1, ") left OFF after wake; waking it"

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_87

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    .line 163
    :goto_87
    const-class v1, Landroid/os/PowerManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/PowerManager;

    .line 164
    const-class v1, Landroid/os/PowerManager;

    const-string v2, "wakeUp"

    const/4 v3, 0x4

    new-array v6, v3, [Ljava/lang/Class;

    sget-object v9, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v9, v6, v4

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v9, v6, v8

    const-class v9, Ljava/lang/String;

    const/4 v10, 0x2

    aput-object v9, v6, v10

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v11, 0x3

    aput-object v9, v6, v11

    invoke-virtual {v1, v2, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 166
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/16 v6, 0xb

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 167
    invoke-virtual {v7}, Landroid/view/Display;->getDisplayId()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    new-array v12, v3, [Ljava/lang/Object;

    aput-object v2, v12, v4

    aput-object v6, v12, v8

    const-string v2, "ds2-wake-watcher"

    aput-object v2, v12, v10

    aput-object v9, v12, v11

    .line 166
    invoke-virtual {v1, p0, v12}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 173
    :goto_d1
    const-string p0, "power"

    invoke-static {p0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object p0

    .line 174
    const-string v1, "android.os.IPowerManager"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 175
    const-string v2, "android.os.IPowerManager$Stub"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 176
    const-string v6, "asInterface"

    new-array v9, v8, [Ljava/lang/Class;

    const-class v12, Landroid/os/IBinder;

    aput-object v12, v9, v4

    invoke-virtual {v2, v6, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v6, v8, [Ljava/lang/Object;

    aput-object p0, v6, v4

    .line 177
    invoke-virtual {v2, v5, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 178
    const-string v2, "userActivity"

    new-array v5, v3, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v4

    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v8

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v10

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v11

    invoke-virtual {v1, v2, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 180
    invoke-virtual {v7}, Landroid/view/Display;->getDisplayId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    .line 181
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v2, v3, v4

    aput-object v5, v3, v8

    aput-object v6, v3, v10

    aput-object v7, v3, v11

    .line 180
    invoke-virtual {v1, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_134
    .catchall {:try_start_2 .. :try_end_134} :catchall_135

    .line 184
    goto :goto_13b

    .line 182
    :catchall_135
    move-exception p0

    .line 183
    const-string v1, "onWake failed"

    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 185
    :goto_13b
    return-void
.end method

.method public static start(Landroid/content/Context;Lcom/android/server/display/CoverDisplayPowerBridge;)V
    .registers 4

    .line 87
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/android/server/display/ScreenWakeWatcher$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/display/ScreenWakeWatcher$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Lcom/android/server/display/CoverDisplayPowerBridge;)V

    const-string p0, "ds2-wake-watcher"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 88
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 89
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 90
    return-void
.end method
