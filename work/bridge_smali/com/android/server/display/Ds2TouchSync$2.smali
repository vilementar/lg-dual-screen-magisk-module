.class Lcom/android/server/display/Ds2TouchSync$2;
.super Ljava/lang/Object;
.source "Ds2TouchSync.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/display/Ds2TouchSync;->startBridgeCmdServer(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 72
    iput-object p1, p0, Lcom/android/server/display/Ds2TouchSync$2;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    .line 75
    const-string v0, "Ds2TouchSync"

    .line 77
    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Landroid/net/LocalServerSocket;

    const-string v3, "ds2bridge_cmd"

    invoke-direct {v2, v3}, Landroid/net/LocalServerSocket;-><init>(Ljava/lang/String;)V
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_8e

    .line 78
    :try_start_a
    const-string v3, "LocalServerSocket listening: ds2bridge_cmd"

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    :goto_f
    invoke-virtual {v2}, Landroid/net/LocalServerSocket;->accept()Landroid/net/LocalSocket;

    move-result-object v3
    :try_end_13
    .catchall {:try_start_a .. :try_end_13} :catchall_8c

    .line 82
    :try_start_13
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/InputStreamReader;

    invoke-virtual {v3}, Landroid/net/LocalSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 83
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    .line 84
    if-eqz v4, :cond_80

    .line 85
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 86
    const-string v5, "DS2_OFF"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_31
    .catchall {:try_start_13 .. :try_end_31} :catchall_84

    const-string v6, "com.android.server.display.Ds2PanelPower"

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eqz v5, :cond_58

    .line 87
    :try_start_37
    sput-boolean v8, Lcom/android/server/display/Ds2TouchSync;->sManualOff:Z

    .line 88
    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const-string v5, "powerOff"

    new-array v6, v8, [Ljava/lang/Class;

    const-class v9, Landroid/content/Context;

    aput-object v9, v6, v7

    .line 89
    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v5, v8, [Ljava/lang/Object;

    iget-object v6, p0, Lcom/android/server/display/Ds2TouchSync$2;->val$ctx:Landroid/content/Context;

    aput-object v6, v5, v7

    .line 90
    invoke-virtual {v4, v1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    const-string v4, "manual DS2_OFF"

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_80

    .line 92
    :cond_58
    const-string v5, "DS2_ON"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_80

    .line 93
    sput-boolean v7, Lcom/android/server/display/Ds2TouchSync;->sManualOff:Z

    .line 94
    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const-string v5, "powerOn"

    new-array v6, v8, [Ljava/lang/Class;

    const-class v9, Landroid/content/Context;

    aput-object v9, v6, v7

    .line 95
    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v5, v8, [Ljava/lang/Object;

    iget-object v6, p0, Lcom/android/server/display/Ds2TouchSync$2;->val$ctx:Landroid/content/Context;

    aput-object v6, v5, v7

    .line 96
    invoke-virtual {v4, v1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    const-string v4, "manual DS2_ON"

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_80
    .catchall {:try_start_37 .. :try_end_80} :catchall_84

    .line 102
    :cond_80
    :goto_80
    :try_start_80
    invoke-virtual {v3}, Landroid/net/LocalSocket;->close()V

    goto :goto_8b

    .line 100
    :catchall_84
    move-exception v4

    .line 102
    invoke-virtual {v3}, Landroid/net/LocalSocket;->close()V
    :try_end_88
    .catchall {:try_start_80 .. :try_end_88} :catchall_89

    goto :goto_8b

    :catchall_89
    move-exception v3

    .line 103
    nop

    .line 104
    :goto_8b
    goto :goto_f

    .line 105
    :catchall_8c
    move-exception v1

    goto :goto_92

    :catchall_8e
    move-exception v2

    move-object v10, v2

    move-object v2, v1

    move-object v1, v10

    .line 106
    :goto_92
    :try_start_92
    const-string v3, "bridge cmd server error"

    invoke-static {v0, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_97
    .catchall {:try_start_92 .. :try_end_97} :catchall_9f

    .line 108
    if-eqz v2, :cond_9e

    .line 109
    :try_start_99
    invoke-virtual {v2}, Landroid/net/LocalServerSocket;->close()V
    :try_end_9c
    .catchall {:try_start_99 .. :try_end_9c} :catchall_9d

    goto :goto_9e

    :catchall_9d
    move-exception v0

    .line 112
    :cond_9e
    :goto_9e
    return-void

    .line 108
    :catchall_9f
    move-exception v0

    if-eqz v2, :cond_a7

    .line 109
    :try_start_a2
    invoke-virtual {v2}, Landroid/net/LocalServerSocket;->close()V
    :try_end_a5
    .catchall {:try_start_a2 .. :try_end_a5} :catchall_a6

    goto :goto_a7

    :catchall_a6
    move-exception v1

    .line 111
    :cond_a7
    :goto_a7
    throw v0
.end method
