.class final Lcom/android/server/display/SubLcdController$SubLcdHandler;
.super Landroid/os/Handler;
.source "SubLcdController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/display/SubLcdController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "SubLcdHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/display/SubLcdController;


# direct methods
.method public constructor <init>(Lcom/android/server/display/SubLcdController;Landroid/os/Looper;)V
    .registers 3

    .line 148
    iput-object p1, p0, Lcom/android/server/display/SubLcdController$SubLcdHandler;->this$0:Lcom/android/server/display/SubLcdController;

    .line 149
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 151
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 11

    .line 155
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_c8

    .line 186
    return-void

    .line 169
    :pswitch_7
    invoke-static {}, Lcom/android/server/display/SubLcdController;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v2, "CallBack Sub LCD State"

    invoke-static {v0, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 170
    iget-object v0, p0, Lcom/android/server/display/SubLcdController$SubLcdHandler;->this$0:Lcom/android/server/display/SubLcdController;

    invoke-static {v0}, Lcom/android/server/display/SubLcdController;->-$$Nest$fgetmSubDisplayCallbackList(Lcom/android/server/display/SubLcdController;)Ljava/util/HashMap;

    move-result-object v0

    monitor-enter v0

    .line 171
    :try_start_17
    iget p1, p1, Landroid/os/Message;->arg1:I

    .line 172
    iget-object v2, p0, Lcom/android/server/display/SubLcdController$SubLcdHandler;->this$0:Lcom/android/server/display/SubLcdController;

    invoke-static {v2}, Lcom/android/server/display/SubLcdController;->-$$Nest$fgetmSubDisplayCallbackList(Lcom/android/server/display/SubLcdController;)Ljava/util/HashMap;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/HashMap;->size()I

    move-result v2

    new-array v3, v2, [Ljava/lang/String;

    .line 173
    iget-object v4, p0, Lcom/android/server/display/SubLcdController$SubLcdHandler;->this$0:Lcom/android/server/display/SubLcdController;

    invoke-static {v4}, Lcom/android/server/display/SubLcdController;->-$$Nest$fgetmSubDisplayCallbackList(Lcom/android/server/display/SubLcdController;)Ljava/util/HashMap;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v4

    .line 174
    invoke-interface {v4, v3}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 175
    nop

    :goto_33
    if-ge v1, v2, :cond_93

    aget-object v4, v3, v1
    :try_end_37
    .catchall {:try_start_17 .. :try_end_37} :catchall_95

    .line 177
    :try_start_37
    invoke-static {}, Lcom/android/server/display/SubLcdController;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Send onDualScreenSubDisplayCallback callback to "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", state : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    iget-object v5, p0, Lcom/android/server/display/SubLcdController$SubLcdHandler;->this$0:Lcom/android/server/display/SubLcdController;

    invoke-static {v5}, Lcom/android/server/display/SubLcdController;->-$$Nest$fgetmSubDisplayCallbackList(Lcom/android/server/display/SubLcdController;)Ljava/util/HashMap;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/hardware/display/ISubDisplayCallback;

    invoke-interface {v5, p1}, Landroid/hardware/display/ISubDisplayCallback;->onSubDisplayCallback(I)V
    :try_end_6a
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_6a} :catch_6b
    .catchall {:try_start_37 .. :try_end_6a} :catchall_95

    .line 181
    goto :goto_90

    .line 179
    :catch_6b
    move-exception v5

    .line 180
    :try_start_6c
    invoke-static {}, Lcom/android/server/display/SubLcdController;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Fail to send onDualScreenSubDisplayCallback callback to "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, ", state : "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v4, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 175
    :goto_90
    add-int/lit8 v1, v1, 0x1

    goto :goto_33

    .line 183
    :cond_93
    monitor-exit v0

    .line 188
    return-void

    .line 184
    :catchall_95
    move-exception p1

    monitor-exit v0
    :try_end_97
    .catchall {:try_start_6c .. :try_end_97} :catchall_95

    throw p1

    .line 165
    :pswitch_98
    invoke-static {}, Lcom/android/server/display/SubLcdController;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Sub LCD Set Brightness"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    iget-object v0, p0, Lcom/android/server/display/SubLcdController$SubLcdHandler;->this$0:Lcom/android/server/display/SubLcdController;

    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v0, p1}, Lcom/android/server/display/SubLcdController;->setSubDisplayBrightnessImpl(I)V

    .line 167
    return-void

    .line 161
    :pswitch_a9
    invoke-static {}, Lcom/android/server/display/SubLcdController;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Sub LCD State OFF"

    invoke-static {p1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 162
    iget-object p1, p0, Lcom/android/server/display/SubLcdController$SubLcdHandler;->this$0:Lcom/android/server/display/SubLcdController;

    invoke-virtual {p1, v1}, Lcom/android/server/display/SubLcdController;->setSubDisplayPowerStateImpl(Z)Z

    .line 163
    return-void

    .line 157
    :pswitch_b8
    invoke-static {}, Lcom/android/server/display/SubLcdController;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Sub LCD State ON"

    invoke-static {p1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    iget-object p1, p0, Lcom/android/server/display/SubLcdController$SubLcdHandler;->this$0:Lcom/android/server/display/SubLcdController;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/android/server/display/SubLcdController;->setSubDisplayPowerStateImpl(Z)Z

    .line 159
    return-void

    :pswitch_data_c8
    .packed-switch 0x1f4
        :pswitch_b8
        :pswitch_a9
        :pswitch_98
        :pswitch_7
    .end packed-switch
.end method
