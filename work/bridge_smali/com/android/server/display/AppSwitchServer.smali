.class public final Lcom/android/server/display/AppSwitchServer;
.super Ljava/lang/Object;
.source "AppSwitchServer.java"


# static fields
.field private static final DS2_UNIQUE_ID:Ljava/lang/String; = "local:4"

.field private static final PORT:I = 0xa3a1

.field private static final TAG:Ljava/lang/String; = "AppSwitchServer"

.field private static sAtm:Ljava/lang/Object;


# instance fields
.field private final mSystemContext:Landroid/content/Context;


# direct methods
.method public static synthetic $r8$lambda$S7g98YiDWbzSn2ZG5ZRNAfSas6w(Lcom/android/server/display/AppSwitchServer;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/display/AppSwitchServer;->acceptLoop()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Lcom/android/server/display/AppSwitchServer;->mSystemContext:Landroid/content/Context;

    .line 55
    return-void
.end method

.method private acceptLoop()V
    .registers 6

    .line 68
    const-string v0, "AppSwitchServer"

    :try_start_2
    new-instance v1, Ljava/net/ServerSocket;

    invoke-static {}, Ljava/net/InetAddress;->getLoopbackAddress()Ljava/net/InetAddress;

    move-result-object v2

    const v3, 0xa3a1

    const/4 v4, 0x4

    invoke-direct {v1, v3, v4, v2}, Ljava/net/ServerSocket;-><init>(IILjava/net/InetAddress;)V
    :try_end_f
    .catchall {:try_start_2 .. :try_end_f} :catchall_42

    .line 72
    nop

    .line 73
    const-string v2, "listening on 127.0.0.1:41889"

    invoke-static {v0, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    :goto_15
    :try_start_15
    invoke-virtual {v1}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v2
    :try_end_19
    .catchall {:try_start_15 .. :try_end_19} :catchall_3b

    .line 76
    :try_start_19
    new-instance v3, Ljava/io/DataInputStream;

    invoke-virtual {v2}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v3}, Ljava/io/DataInputStream;->readInt()I

    move-result v3

    .line 77
    invoke-direct {p0, v3}, Lcom/android/server/display/AppSwitchServer;->switchAwayFrom(I)V
    :try_end_29
    .catchall {:try_start_19 .. :try_end_29} :catchall_2f

    .line 78
    if-eqz v2, :cond_41

    :try_start_2b
    invoke-virtual {v2}, Ljava/net/Socket;->close()V
    :try_end_2e
    .catchall {:try_start_2b .. :try_end_2e} :catchall_3b

    goto :goto_41

    .line 75
    :catchall_2f
    move-exception v3

    if-eqz v2, :cond_3a

    :try_start_32
    invoke-virtual {v2}, Ljava/net/Socket;->close()V
    :try_end_35
    .catchall {:try_start_32 .. :try_end_35} :catchall_36

    goto :goto_3a

    :catchall_36
    move-exception v2

    :try_start_37
    invoke-static {v3, v2}, Lcom/android/server/display/AppSwitchServer$$ExternalSyntheticBackport0;->m(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :cond_3a
    :goto_3a
    throw v3
    :try_end_3b
    .catchall {:try_start_37 .. :try_end_3b} :catchall_3b

    .line 78
    :catchall_3b
    move-exception v2

    .line 79
    const-string v3, "connection handling failed"

    invoke-static {v0, v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 80
    :cond_41
    :goto_41
    goto :goto_15

    .line 69
    :catchall_42
    move-exception v1

    .line 70
    const-string v2, "could not open loopback socket on port 41889"

    invoke-static {v0, v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 71
    return-void
.end method

.method private static activityTaskManagerService()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 159
    sget-object v0, Lcom/android/server/display/AppSwitchServer;->sAtm:Ljava/lang/Object;

    if-nez v0, :cond_1c

    .line 160
    const-string v0, "android.app.ActivityTaskManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 161
    const-string v1, "getService"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Lcom/android/server/display/AppSwitchServer;->sAtm:Ljava/lang/Object;

    .line 163
    :cond_1c
    sget-object v0, Lcom/android/server/display/AppSwitchServer;->sAtm:Ljava/lang/Object;

    return-object v0
.end method

.method private findDs2DisplayIdOrWarn()I
    .registers 12

    .line 138
    const-string v0, "AppSwitchServer"

    const/4 v1, -0x1

    :try_start_3
    iget-object v2, p0, Lcom/android/server/display/AppSwitchServer;->mSystemContext:Landroid/content/Context;

    const-class v3, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/display/DisplayManager;

    .line 139
    const-class v3, Landroid/view/Display;

    const-string v4, "getUniqueId"

    const/4 v5, 0x0

    new-array v6, v5, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 140
    const-class v4, Landroid/hardware/display/DisplayManager;

    const-string v6, "DISPLAY_CATEGORY_ALL_INCLUDING_DISABLED"

    .line 141
    invoke-virtual {v4, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 142
    const-class v6, Landroid/hardware/display/DisplayManager;

    const-string v7, "getDisplays"

    const/4 v8, 0x1

    new-array v9, v8, [Ljava/lang/Class;

    const-class v10, Ljava/lang/String;

    aput-object v10, v9, v5

    invoke-virtual {v6, v7, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    .line 143
    new-array v7, v8, [Ljava/lang/Object;

    aput-object v4, v7, v5

    invoke-virtual {v6, v2, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/view/Display;

    array-length v4, v2

    const/4 v6, 0x0

    :goto_42
    if-ge v6, v4, :cond_5c

    aget-object v7, v2, v6

    .line 144
    const-string v8, "local:4"

    new-array v9, v5, [Ljava/lang/Object;

    invoke-virtual {v3, v7, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_59

    .line 145
    invoke-virtual {v7}, Landroid/view/Display;->getDisplayId()I

    move-result v0

    return v0

    .line 143
    :cond_59
    add-int/lit8 v6, v6, 0x1

    goto :goto_42

    .line 148
    :cond_5c
    const-string v2, "DS2 not attached; nothing to switch to"

    invoke-static {v0, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_61
    .catchall {:try_start_3 .. :try_end_61} :catchall_62

    .line 149
    return v1

    .line 150
    :catchall_62
    move-exception v2

    .line 151
    const-string v3, "findDs2DisplayIdOrWarn failed"

    invoke-static {v0, v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 152
    return v1
.end method

.method private switchAwayFrom(I)V
    .registers 16

    .line 87
    const-string v0, "AppSwitchServer"

    const/4 v1, 0x0

    if-nez p1, :cond_d

    .line 88
    :try_start_5
    invoke-direct {p0}, Lcom/android/server/display/AppSwitchServer;->findDs2DisplayIdOrWarn()I

    move-result v2

    goto :goto_e

    .line 131
    :catchall_a
    move-exception v1

    goto/16 :goto_e2

    .line 89
    :cond_d
    const/4 v2, 0x0

    .line 90
    :goto_e
    if-gez v2, :cond_11

    .line 91
    return-void

    .line 94
    :cond_11
    invoke-static {}, Lcom/android/server/display/AppSwitchServer;->activityTaskManagerService()Ljava/lang/Object;

    move-result-object v3

    .line 95
    const-string v4, "android.app.IActivityTaskManager"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 97
    const-string v5, "getAllRootTaskInfosOnDisplay"

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Class;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v1

    .line 98
    invoke-virtual {v4, v5, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 99
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    new-array v8, v6, [Ljava/lang/Object;

    aput-object v7, v8, v1

    invoke-virtual {v5, v3, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 104
    const-string v7, "android.app.ActivityTaskManager$RootTaskInfo"

    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    .line 105
    const-string v8, "visible"

    invoke-virtual {v7, v8}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v8

    .line 106
    const-string v9, "position"

    invoke-virtual {v7, v9}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v9

    .line 107
    const-string v10, "taskId"

    invoke-virtual {v7, v10}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    .line 109
    nop

    .line 110
    nop

    .line 111
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v10, 0x0

    const/high16 v11, -0x80000000

    :goto_57
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_72

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 112
    invoke-virtual {v8, v12}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_68

    .line 113
    goto :goto_57

    .line 115
    :cond_68
    invoke-virtual {v9, v12}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v13

    .line 116
    if-lt v13, v11, :cond_71

    .line 117
    nop

    .line 118
    move-object v10, v12

    move v11, v13

    .line 120
    :cond_71
    goto :goto_57

    .line 121
    :cond_72
    if-nez v10, :cond_91

    .line 122
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "no visible task on display "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "; nothing to switch"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    return-void

    .line 125
    :cond_91
    invoke-virtual {v7, v10}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v5

    .line 127
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "moving task "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " from display "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " to display "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    const-string v7, "moveRootTaskToDisplay"

    const/4 v8, 0x2

    new-array v9, v8, [Ljava/lang/Class;

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v9, v1

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v9, v6

    invoke-virtual {v4, v7, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 130
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-array v7, v8, [Ljava/lang/Object;

    aput-object v5, v7, v1

    aput-object v2, v7, v6

    invoke-virtual {v4, v3, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_e1
    .catchall {:try_start_5 .. :try_end_e1} :catchall_a

    .line 133
    goto :goto_fe

    .line 132
    :goto_e2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "switchAwayFrom("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ") failed"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 134
    :goto_fe
    return-void
.end method


# virtual methods
.method public start()V
    .registers 4

    .line 58
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/android/server/display/AppSwitchServer$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/server/display/AppSwitchServer$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/display/AppSwitchServer;)V

    const-string v2, "ds2-appswitch-server"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 59
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 60
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 61
    return-void
.end method
