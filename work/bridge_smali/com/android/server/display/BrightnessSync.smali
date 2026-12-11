.class public final Lcom/android/server/display/BrightnessSync;
.super Ljava/lang/Object;
.source "BrightnessSync.java"


# static fields
.field private static final DEFAULT_GAMMA_PCT:I = 0x32

.field private static final DS2_MAX:I = 0xff

.field private static final DS2_MIN:I = 0x0

.field private static final MAIN_BACKLIGHT:Ljava/lang/String; = "/sys/class/backlight/panel0-backlight/brightness"

.field private static final MAIN_BACKLIGHT_MAX:Ljava/lang/String; = "/sys/class/backlight/panel0-backlight/max_brightness"

.field private static final MODE_TTL_MS:J = 0x1388L

.field private static final OWN_TTL_MS:J = 0x3e8L

.field private static final POLL_MS:J = 0x78L

.field private static final TAG:Ljava/lang/String; = "BrightnessSync"

.field private static volatile sForcePush:Z

.field private static volatile sHal:Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;


# direct methods
.method public static synthetic $r8$lambda$iiP6y_zR-MOC_XMyvRwJbkecZxc()V
    .registers 0

    invoke-static {}, Lcom/android/server/display/BrightnessSync;->loop()V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    return-void
.end method

.method private static clamp(I)I
    .registers 2

    .line 186
    const/16 v0, 0xff

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static curve(II)I
    .registers 8

    .line 191
    const/16 v0, 0x64

    if-eq p1, v0, :cond_34

    if-gtz p0, :cond_7

    goto :goto_34

    .line 194
    :cond_7
    int-to-double v0, p0

    const-wide v2, 0x406fe00000000000L    # 255.0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    .line 195
    int-to-double p0, p1

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr p0, v4

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p0

    .line 196
    mul-double p0, p0, v2

    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    long-to-int p1, p0

    invoke-static {p1}, Lcom/android/server/display/BrightnessSync;->clamp(I)I

    move-result p0

    return p0

    .line 192
    :cond_34
    :goto_34
    invoke-static {p0}, Lcom/android/server/display/BrightnessSync;->clamp(I)I

    move-result p0

    return p0
.end method

.method private static varargs exec([Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 245
    nop

    .line 247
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
    .catchall {:try_start_2 .. :try_end_10} :catchall_3b

    .line 249
    :try_start_10
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1e
    .catchall {:try_start_10 .. :try_end_1e} :catchall_39

    .line 250
    :try_start_1e
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2
    :try_end_22
    .catchall {:try_start_1e .. :try_end_22} :catchall_2f

    .line 251
    :try_start_22
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 252
    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I
    :try_end_28
    .catchall {:try_start_22 .. :try_end_28} :catchall_39

    .line 253
    nop

    .line 257
    if-eqz p0, :cond_2e

    invoke-virtual {p0}, Ljava/lang/Process;->destroy()V

    .line 253
    :cond_2e
    return-object v2

    .line 249
    :catchall_2f
    move-exception v2

    :try_start_30
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_33
    .catchall {:try_start_30 .. :try_end_33} :catchall_34

    goto :goto_38

    :catchall_34
    move-exception v1

    :try_start_35
    invoke-static {v2, v1}, Lcom/android/server/display/AppSwitchServer$$ExternalSyntheticBackport0;->m(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_38
    throw v2
    :try_end_39
    .catchall {:try_start_35 .. :try_end_39} :catchall_39

    .line 254
    :catchall_39
    move-exception v1

    goto :goto_3d

    :catchall_3b
    move-exception p0

    move-object p0, v0

    .line 255
    :goto_3d
    nop

    .line 257
    if-eqz p0, :cond_43

    invoke-virtual {p0}, Ljava/lang/Process;->destroy()V

    .line 255
    :cond_43
    return-object v0
.end method

.method private static loop()V
    .registers 27

    .line 98
    const-string v0, "started; DS2 range 0..255 (Stock clampAbsoluteBrightness)"

    const-string v1, "BrightnessSync"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    nop

    .line 102
    nop

    .line 103
    nop

    .line 104
    nop

    .line 105
    nop

    .line 106
    nop

    .line 107
    const-string v0, "/sys/class/backlight/panel0-backlight/max_brightness"

    const/16 v2, 0x16d

    invoke-static {v0, v2}, Lcom/android/server/display/BrightnessSync;->readInt(Ljava/lang/String;I)I

    move-result v0

    .line 108
    const/4 v3, -0x1

    const/4 v4, 0x1

    const/16 v5, 0x32

    const-wide/16 v6, 0x0

    if-gtz v0, :cond_24

    .line 109
    move-wide v8, v6

    const/4 v10, -0x1

    const/4 v11, -0x1

    const/4 v12, 0x1

    const/16 v13, 0x32

    goto :goto_2b

    .line 108
    :cond_24
    move v2, v0

    move-wide v8, v6

    const/4 v10, -0x1

    const/4 v11, -0x1

    const/4 v12, 0x1

    const/16 v13, 0x32

    .line 114
    :goto_2b
    const-wide/16 v14, 0x1388

    :try_start_2d
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v16
    :try_end_31
    .catch Ljava/lang/InterruptedException; {:try_start_2d .. :try_end_31} :catch_102
    .catchall {:try_start_2d .. :try_end_31} :catchall_ee

    .line 116
    sub-long v18, v16, v6

    const/16 v20, 0x0

    const-string v0, "secure"

    cmp-long v21, v18, v14

    if-ltz v21, :cond_57

    .line 117
    nop

    .line 120
    :try_start_3c
    const-string v6, "global_screen_brightness_mode"

    invoke-static {v0, v6, v4}, Lcom/android/server/display/BrightnessSync;->settingInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v6

    if-eqz v6, :cond_46

    const/4 v12, 0x1

    goto :goto_47

    :cond_46
    const/4 v12, 0x0

    .line 121
    :goto_47
    const-string v6, "coverdisplay_brightness_gamma"

    invoke-static {v0, v6, v5}, Lcom/android/server/display/BrightnessSync;->settingInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v13
    :try_end_4d
    .catch Ljava/lang/InterruptedException; {:try_start_3c .. :try_end_4d} :catch_102
    .catchall {:try_start_3c .. :try_end_4d} :catchall_50

    move-wide/from16 v6, v16

    goto :goto_57

    .line 173
    :catchall_50
    move-exception v0

    move-wide/from16 v23, v14

    move-wide/from16 v6, v16

    goto/16 :goto_f1

    .line 125
    :cond_57
    :goto_57
    :try_start_57
    const-string v4, "/sys/class/backlight/panel0-backlight/brightness"

    invoke-static {v4, v3}, Lcom/android/server/display/BrightnessSync;->readInt(Ljava/lang/String;I)I

    move-result v4
    :try_end_5d
    .catch Ljava/lang/InterruptedException; {:try_start_57 .. :try_end_5d} :catch_102
    .catchall {:try_start_57 .. :try_end_5d} :catchall_ee

    .line 126
    if-eq v4, v10, :cond_61

    const/4 v10, 0x1

    goto :goto_62

    :cond_61
    const/4 v10, 0x0

    .line 127
    :goto_62
    nop

    .line 130
    const-string v5, "screen_brightness_for_coverdisplay"

    const-wide/16 v21, 0x78

    if-eqz v12, :cond_9a

    .line 131
    if-nez v10, :cond_79

    :try_start_6b
    sget-boolean v10, Lcom/android/server/display/BrightnessSync;->sForcePush:Z

    if-nez v10, :cond_79

    if-ltz v11, :cond_79

    .line 132
    invoke-static/range {v21 .. v22}, Ljava/lang/Thread;->sleep(J)V

    .line 133
    goto :goto_ae

    .line 173
    :catchall_75
    move-exception v0

    move v10, v4

    goto/16 :goto_ef

    .line 135
    :cond_79
    if-gez v4, :cond_7f

    .line 136
    invoke-static/range {v21 .. v22}, Ljava/lang/Thread;->sleep(J)V
    :try_end_7e
    .catch Ljava/lang/InterruptedException; {:try_start_6b .. :try_end_7e} :catch_102
    .catchall {:try_start_6b .. :try_end_7e} :catchall_75

    .line 137
    goto :goto_ae

    .line 140
    :cond_7f
    int-to-float v10, v4

    const/high16 v16, 0x437f0000    # 255.0f

    mul-float v10, v10, v16

    move-wide/from16 v23, v14

    int-to-float v14, v2

    div-float/2addr v10, v14

    :try_start_88
    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v10}, Lcom/android/server/display/BrightnessSync;->clamp(I)I

    move-result v10

    .line 141
    invoke-static {v10, v13}, Lcom/android/server/display/BrightnessSync;->curve(II)I

    move-result v14

    .line 144
    if-eq v14, v11, :cond_99

    .line 145
    invoke-static {v0, v5, v10}, Lcom/android/server/display/BrightnessSync;->putSetting(Ljava/lang/String;Ljava/lang/String;I)V

    .line 147
    :cond_99
    goto :goto_cc

    .line 150
    :cond_9a
    move-wide/from16 v23, v14

    sget-boolean v10, Lcom/android/server/display/BrightnessSync;->sForcePush:Z

    if-nez v10, :cond_b4

    if-ltz v11, :cond_b4

    sub-long v14, v16, v8

    const-wide/16 v25, 0x3e8

    cmp-long v10, v14, v25

    if-gez v10, :cond_b4

    .line 151
    invoke-static/range {v21 .. v22}, Ljava/lang/Thread;->sleep(J)V
    :try_end_ad
    .catch Ljava/lang/InterruptedException; {:try_start_88 .. :try_end_ad} :catch_102
    .catchall {:try_start_88 .. :try_end_ad} :catchall_eb

    .line 152
    nop

    .line 114
    :goto_ae
    move v10, v4

    const/4 v4, 0x1

    const/16 v5, 0x32

    goto/16 :goto_2b

    .line 154
    :cond_b4
    nop

    .line 155
    :try_start_b5
    invoke-static {v0, v5, v3}, Lcom/android/server/display/BrightnessSync;->settingInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    .line 156
    if-gez v0, :cond_c6

    .line 157
    invoke-static/range {v21 .. v22}, Ljava/lang/Thread;->sleep(J)V

    .line 158
    move v10, v4

    move-wide/from16 v8, v16

    const/4 v4, 0x1

    const/16 v5, 0x32

    goto/16 :goto_2b

    .line 161
    :cond_c6
    invoke-static {v0}, Lcom/android/server/display/BrightnessSync;->clamp(I)I

    move-result v14
    :try_end_ca
    .catch Ljava/lang/InterruptedException; {:try_start_b5 .. :try_end_ca} :catch_102
    .catchall {:try_start_b5 .. :try_end_ca} :catchall_e6

    move-wide/from16 v8, v16

    .line 164
    :goto_cc
    if-ne v14, v11, :cond_d2

    :try_start_ce
    sget-boolean v0, Lcom/android/server/display/BrightnessSync;->sForcePush:Z

    if-eqz v0, :cond_e1

    .line 165
    :cond_d2
    invoke-static {v14}, Lcom/android/server/display/BrightnessSync;->push(I)Z

    move-result v0
    :try_end_d6
    .catch Ljava/lang/InterruptedException; {:try_start_ce .. :try_end_d6} :catch_102
    .catchall {:try_start_ce .. :try_end_d6} :catchall_eb

    if-eqz v0, :cond_e1

    .line 166
    nop

    .line 167
    :try_start_d9
    sput-boolean v20, Lcom/android/server/display/BrightnessSync;->sForcePush:Z
    :try_end_db
    .catch Ljava/lang/InterruptedException; {:try_start_d9 .. :try_end_db} :catch_102
    .catchall {:try_start_d9 .. :try_end_db} :catchall_dd

    move v11, v14

    goto :goto_e1

    .line 173
    :catchall_dd
    move-exception v0

    move v10, v4

    move v11, v14

    goto :goto_f1

    .line 170
    :cond_e1
    :goto_e1
    :try_start_e1
    invoke-static/range {v21 .. v22}, Ljava/lang/Thread;->sleep(J)V
    :try_end_e4
    .catch Ljava/lang/InterruptedException; {:try_start_e1 .. :try_end_e4} :catch_102
    .catchall {:try_start_e1 .. :try_end_e4} :catchall_eb

    .line 180
    move v10, v4

    goto :goto_fb

    .line 173
    :catchall_e6
    move-exception v0

    move v10, v4

    move-wide/from16 v8, v16

    goto :goto_f1

    :catchall_eb
    move-exception v0

    move v10, v4

    goto :goto_f1

    :catchall_ee
    move-exception v0

    :goto_ef
    move-wide/from16 v23, v14

    .line 174
    :goto_f1
    const-string v4, "sync loop error"

    invoke-static {v1, v4, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 176
    :try_start_f6
    invoke-static/range {v23 .. v24}, Ljava/lang/Thread;->sleep(J)V
    :try_end_f9
    .catch Ljava/lang/InterruptedException; {:try_start_f6 .. :try_end_f9} :catch_100

    .line 179
    nop

    .line 180
    nop

    :goto_fb
    const/4 v4, 0x1

    const/16 v5, 0x32

    goto/16 :goto_2b

    .line 177
    :catch_100
    move-exception v0

    .line 178
    return-void

    .line 171
    :catch_102
    move-exception v0

    .line 172
    return-void
.end method

.method private static push(I)Z
    .registers 7

    .line 201
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_2
    sget-object v2, Lcom/android/server/display/BrightnessSync;->sHal:Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

    .line 202
    const/4 v3, 0x1

    if-nez v2, :cond_d

    .line 203
    invoke-static {v3}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$-CC;->getService(Z)Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

    move-result-object v2

    .line 204
    sput-object v2, Lcom/android/server/display/BrightnessSync;->sHal:Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

    .line 206
    :cond_d
    if-nez v2, :cond_10

    .line 207
    return v1

    .line 209
    :cond_10
    invoke-interface {v2, p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;->setBrightness(I)I

    move-result v2

    .line 210
    if-eqz v2, :cond_39

    .line 211
    const-string v3, "BrightnessSync"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "setBrightness("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, ") -> "

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_38
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_38} :catch_3e
    .catchall {:try_start_2 .. :try_end_38} :catchall_3a

    .line 212
    return v1

    .line 214
    :cond_39
    return v3

    .line 218
    :catchall_3a
    move-exception p0

    .line 219
    sput-object v0, Lcom/android/server/display/BrightnessSync;->sHal:Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

    .line 220
    return v1

    .line 215
    :catch_3e
    move-exception p0

    .line 216
    sput-object v0, Lcom/android/server/display/BrightnessSync;->sHal:Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

    .line 217
    return v1
.end method

.method private static putSetting(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6

    .line 241
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "settings"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "put"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    aput-object p0, v0, v1

    const/4 p0, 0x3

    aput-object p1, v0, p0

    const/4 p0, 0x4

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, p0

    invoke-static {v0}, Lcom/android/server/display/BrightnessSync;->exec([Ljava/lang/String;)Ljava/lang/String;

    .line 242
    return-void
.end method

.method private static readInt(Ljava/lang/String;I)I
    .registers 4

    .line 262
    :try_start_0
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/FileReader;

    invoke-direct {v1, p0}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_28

    .line 263
    :try_start_a
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    .line 264
    if-nez p0, :cond_12

    move p0, p1

    goto :goto_1a

    :cond_12
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_1a
    .catchall {:try_start_a .. :try_end_1a} :catchall_1e

    .line 265
    :goto_1a
    :try_start_1a
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_1d
    .catchall {:try_start_1a .. :try_end_1d} :catchall_28

    .line 264
    return p0

    .line 262
    :catchall_1e
    move-exception p0

    :try_start_1f
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_22
    .catchall {:try_start_1f .. :try_end_22} :catchall_23

    goto :goto_27

    :catchall_23
    move-exception v0

    :try_start_24
    invoke-static {p0, v0}, Lcom/android/server/display/AppSwitchServer$$ExternalSyntheticBackport0;->m(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_27
    throw p0
    :try_end_28
    .catchall {:try_start_24 .. :try_end_28} :catchall_28

    .line 265
    :catchall_28
    move-exception p0

    .line 266
    return p1
.end method

.method public static resync()V
    .registers 1

    .line 85
    const/4 v0, 0x1

    sput-boolean v0, Lcom/android/server/display/BrightnessSync;->sForcePush:Z

    .line 86
    return-void
.end method

.method private static settingInt(Ljava/lang/String;Ljava/lang/String;I)I
    .registers 6

    .line 225
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "settings"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "get"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    aput-object p0, v0, v1

    const/4 p0, 0x3

    aput-object p1, v0, p0

    invoke-static {v0}, Lcom/android/server/display/BrightnessSync;->exec([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 226
    if-nez p0, :cond_1a

    .line 227
    return p2

    .line 229
    :cond_1a
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 230
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_34

    const-string p1, "null"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2d

    goto :goto_34

    .line 234
    :cond_2d
    :try_start_2d
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_31
    .catch Ljava/lang/NumberFormatException; {:try_start_2d .. :try_end_31} :catch_32

    return p0

    .line 235
    :catch_32
    move-exception p0

    .line 236
    return p2

    .line 231
    :cond_34
    :goto_34
    return p2
.end method

.method public static start()V
    .registers 3

    .line 92
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/android/server/display/BrightnessSync$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/server/display/BrightnessSync$$ExternalSyntheticLambda0;-><init>()V

    const-string v2, "ds2-brightness-sync"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 93
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 94
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 95
    return-void
.end method
