.class public final Lcom/android/server/display/ScreenshotMirror;
.super Ljava/lang/Object;
.source "ScreenshotMirror.java"


# static fields
.field private static final BACKDROP:I = -0xededee

.field private static final DIR:Ljava/lang/String; = "/sdcard/Pictures/Screenshots"

.field private static final GAP:I = 0x18

.field private static final TAG:Ljava/lang/String; = "ScreenshotMirror"

.field private static final TMP_DS2:Ljava/lang/String; = "/data/local/tmp/_ds2_shot.png"

.field private static sObserver:Landroid/os/FileObserver;

.field private static final sSuppress:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetsSuppress()Ljava/util/Set;
    .registers 1

    sget-object v0, Lcom/android/server/display/ScreenshotMirror;->sSuppress:Ljava/util/Set;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smhandle(Ljava/io/File;)V
    .registers 1

    invoke-static {p0}, Lcom/android/server/display/ScreenshotMirror;->handle(Ljava/io/File;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 50
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 51
    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/android/server/display/ScreenshotMirror;->sSuppress:Ljava/util/Set;

    .line 50
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    return-void
.end method

.method private static compressPng(Landroid/graphics/Bitmap;Ljava/io/OutputStream;)Z
    .registers 11

    .line 167
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "android.graphics.Bitmap$CompressFormat"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 168
    const-string v2, "PNG"

    invoke-static {v1, v2}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v2

    .line 169
    const-class v3, Landroid/graphics/Bitmap;

    const-string v4, "compress"

    const/4 v5, 0x3

    new-array v6, v5, [Ljava/lang/Class;

    aput-object v1, v6, v0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x1

    aput-object v1, v6, v7

    const-class v1, Ljava/io/OutputStream;

    const/4 v8, 0x2

    aput-object v1, v6, v8

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 170
    const/16 v3, 0x64

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-array v4, v5, [Ljava/lang/Object;

    aput-object v2, v4, v0

    aput-object v3, v4, v7

    aput-object p1, v4, v8

    invoke-virtual {v1, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 171
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_3c
    .catchall {:try_start_1 .. :try_end_3c} :catchall_3d

    return p0

    .line 172
    :catchall_3d
    move-exception p0

    .line 173
    const-string p1, "ScreenshotMirror"

    const-string v1, "compress failed"

    invoke-static {p1, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 174
    return v0
.end method

.method private static findSecondDisplayId()Ljava/lang/String;
    .registers 7

    .line 193
    nop

    .line 195
    const/4 v0, 0x0

    :try_start_2
    new-instance v1, Ljava/lang/ProcessBuilder;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "dumpsys"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "SurfaceFlinger"

    const/4 v4, 0x1

    aput-object v3, v2, v4

    const-string v3, "--display-id"

    const/4 v5, 0x2

    aput-object v3, v2, v5

    invoke-direct {v1, v2}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 196
    invoke-virtual {v1, v4}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v1
    :try_end_21
    .catchall {:try_start_2 .. :try_end_21} :catchall_6b

    .line 197
    :try_start_21
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v6

    invoke-direct {v3, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_2f
    .catchall {:try_start_21 .. :try_end_2f} :catchall_69

    .line 199
    :cond_2f
    :goto_2f
    :try_start_2f
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_56

    .line 201
    const-string v6, "HWC display 1"

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_2f

    .line 202
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    const-string v6, "\\s+"

    invoke-virtual {v3, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 203
    array-length v6, v3

    if-lt v6, v5, :cond_55

    .line 204
    aget-object v3, v3, v4
    :try_end_4c
    .catchall {:try_start_2f .. :try_end_4c} :catchall_5f

    .line 208
    :try_start_4c
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_4f
    .catchall {:try_start_4c .. :try_end_4f} :catchall_69

    .line 213
    if-eqz v1, :cond_54

    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    .line 204
    :cond_54
    return-object v3

    .line 206
    :cond_55
    goto :goto_2f

    .line 208
    :cond_56
    :try_start_56
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 209
    invoke-virtual {v1}, Ljava/lang/Process;->waitFor()I
    :try_end_5c
    .catchall {:try_start_56 .. :try_end_5c} :catchall_69

    .line 213
    if-eqz v1, :cond_79

    goto :goto_76

    .line 197
    :catchall_5f
    move-exception v3

    :try_start_60
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_63
    .catchall {:try_start_60 .. :try_end_63} :catchall_64

    goto :goto_68

    :catchall_64
    move-exception v2

    :try_start_65
    invoke-static {v3, v2}, Lcom/android/server/display/AppSwitchServer$$ExternalSyntheticBackport0;->m(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_68
    throw v3
    :try_end_69
    .catchall {:try_start_65 .. :try_end_69} :catchall_69

    .line 210
    :catchall_69
    move-exception v2

    goto :goto_6d

    :catchall_6b
    move-exception v2

    move-object v1, v0

    .line 211
    :goto_6d
    :try_start_6d
    const-string v3, "ScreenshotMirror"

    const-string v4, "could not resolve second display id"

    invoke-static {v3, v4, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_74
    .catchall {:try_start_6d .. :try_end_74} :catchall_7a

    .line 213
    if-eqz v1, :cond_79

    :goto_76
    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    .line 215
    :cond_79
    return-object v0

    .line 213
    :catchall_7a
    move-exception v0

    if-eqz v1, :cond_80

    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    .line 214
    :cond_80
    goto :goto_82

    :goto_81
    throw v0

    :goto_82
    goto :goto_81
.end method

.method private static handle(Ljava/io/File;)V
    .registers 18

    .line 81
    const-string v0, "\' 2>/dev/null"

    const-string v1, "-c"

    const-string v2, "sh"

    const-string v3, "ScreenshotMirror"

    .line 82
    new-instance v4, Ljava/io/File;

    const-string v5, "/data/local/tmp/_ds2_shot.png"

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 84
    const/4 v6, 0x0

    :try_start_10
    invoke-static {}, Lcom/android/server/display/ScreenshotMirror;->findSecondDisplayId()Ljava/lang/String;

    move-result-object v7
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_1bd

    .line 85
    if-nez v7, :cond_23

    .line 134
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 135
    invoke-static {v6}, Lcom/android/server/display/ScreenshotMirror;->recycle(Landroid/graphics/Bitmap;)V

    .line 136
    invoke-static {v6}, Lcom/android/server/display/ScreenshotMirror;->recycle(Landroid/graphics/Bitmap;)V

    .line 137
    invoke-static {v6}, Lcom/android/server/display/ScreenshotMirror;->recycle(Landroid/graphics/Bitmap;)V

    .line 86
    return-void

    .line 89
    :cond_23
    :try_start_23
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 91
    const/4 v8, 0x5

    new-array v8, v8, [Ljava/lang/String;

    const-string v9, "screencap"

    const/4 v10, 0x0

    aput-object v9, v8, v10

    const-string v9, "-p"

    const/4 v11, 0x1

    aput-object v9, v8, v11

    const-string v9, "-d"

    const/4 v12, 0x2

    aput-object v9, v8, v12

    const/4 v9, 0x3

    aput-object v7, v8, v9

    const/4 v13, 0x4

    aput-object v5, v8, v13

    invoke-static {v8}, Lcom/android/server/display/ScreenshotMirror;->run([Ljava/lang/String;)I

    move-result v8

    if-nez v8, :cond_194

    .line 92
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_194

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v13

    const-wide/16 v15, 0x0

    cmp-long v8, v13, v15

    if-nez v8, :cond_56

    goto/16 :goto_194

    .line 97
    :cond_56
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v7
    :try_end_5e
    .catchall {:try_start_23 .. :try_end_5e} :catchall_1bd

    .line 98
    :try_start_5e
    invoke-static {v5}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v5
    :try_end_62
    .catchall {:try_start_5e .. :try_end_62} :catchall_18f

    .line 99
    if-eqz v7, :cond_17a

    if-nez v5, :cond_68

    goto/16 :goto_17a

    .line 104
    :cond_68
    :try_start_68
    invoke-static {v5, v7}, Lcom/android/server/display/ScreenshotMirror;->join(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v6
    :try_end_6c
    .catchall {:try_start_68 .. :try_end_6c} :catchall_18c

    .line 105
    if-nez v6, :cond_7b

    .line 134
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 135
    invoke-static {v7}, Lcom/android/server/display/ScreenshotMirror;->recycle(Landroid/graphics/Bitmap;)V

    .line 136
    invoke-static {v5}, Lcom/android/server/display/ScreenshotMirror;->recycle(Landroid/graphics/Bitmap;)V

    .line 137
    invoke-static {v6}, Lcom/android/server/display/ScreenshotMirror;->recycle(Landroid/graphics/Bitmap;)V

    .line 106
    return-void

    .line 111
    :cond_7b
    :try_start_7b
    sget-object v8, Lcom/android/server/display/ScreenshotMirror;->sSuppress:Ljava/util/Set;

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v8, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 112
    nop

    .line 113
    new-instance v8, Ljava/io/FileOutputStream;

    move-object/from16 v13, p0

    invoke-direct {v8, v13}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_8c
    .catchall {:try_start_7b .. :try_end_8c} :catchall_18c

    .line 114
    :try_start_8c
    invoke-static {v6, v8}, Lcom/android/server/display/ScreenshotMirror;->compressPng(Landroid/graphics/Bitmap;Ljava/io/OutputStream;)Z

    move-result v14
    :try_end_90
    .catchall {:try_start_8c .. :try_end_90} :catchall_16f

    .line 115
    :try_start_90
    invoke-virtual {v8}, Ljava/io/OutputStream;->close()V

    .line 116
    if-nez v14, :cond_b0

    .line 117
    sget-object v0, Lcom/android/server/display/ScreenshotMirror;->sSuppress:Ljava/util/Set;

    invoke-virtual {v13}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 118
    const-string v0, "failed to write combined image"

    invoke-static {v3, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a3
    .catchall {:try_start_90 .. :try_end_a3} :catchall_18c

    .line 134
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 135
    invoke-static {v7}, Lcom/android/server/display/ScreenshotMirror;->recycle(Landroid/graphics/Bitmap;)V

    .line 136
    invoke-static {v5}, Lcom/android/server/display/ScreenshotMirror;->recycle(Landroid/graphics/Bitmap;)V

    .line 137
    invoke-static {v6}, Lcom/android/server/display/ScreenshotMirror;->recycle(Landroid/graphics/Bitmap;)V

    .line 119
    return-void

    .line 124
    :cond_b0
    :try_start_b0
    new-array v8, v9, [Ljava/lang/String;

    aput-object v2, v8, v10

    aput-object v1, v8, v11

    invoke-virtual {v13}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v14

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v16, 0x0

    const-string v10, "chown media_rw:media_rw \'"

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v12

    invoke-static {v8}, Lcom/android/server/display/ScreenshotMirror;->run([Ljava/lang/String;)I

    .line 125
    new-array v8, v9, [Ljava/lang/String;

    aput-object v2, v8, v16

    aput-object v1, v8, v11

    invoke-virtual {v13}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v10

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "chmod 660 \'"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v8, v12

    invoke-static {v8}, Lcom/android/server/display/ScreenshotMirror;->run([Ljava/lang/String;)I

    .line 126
    new-array v0, v9, [Ljava/lang/String;

    aput-object v2, v0, v16

    aput-object v1, v0, v11

    .line 127
    invoke-virtual {v13}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "am broadcast -a android.intent.action.MEDIA_SCANNER_SCAN_FILE -d file://"

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " >/dev/null 2>&1"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v12

    .line 126
    invoke-static {v0}, Lcom/android/server/display/ScreenshotMirror;->run([Ljava/lang/String;)I

    .line 129
    invoke-virtual {v13}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    .line 130
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "combined both panels into "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, " ("

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 129
    invoke-static {v3, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_162
    .catchall {:try_start_b0 .. :try_end_162} :catchall_18c

    .line 134
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 135
    invoke-static {v7}, Lcom/android/server/display/ScreenshotMirror;->recycle(Landroid/graphics/Bitmap;)V

    .line 136
    invoke-static {v5}, Lcom/android/server/display/ScreenshotMirror;->recycle(Landroid/graphics/Bitmap;)V

    .line 137
    invoke-static {v6}, Lcom/android/server/display/ScreenshotMirror;->recycle(Landroid/graphics/Bitmap;)V

    goto :goto_1d1

    .line 113
    :catchall_16f
    move-exception v0

    move-object v1, v0

    :try_start_171
    invoke-virtual {v8}, Ljava/io/OutputStream;->close()V
    :try_end_174
    .catchall {:try_start_171 .. :try_end_174} :catchall_175

    goto :goto_179

    :catchall_175
    move-exception v0

    :try_start_176
    invoke-static {v1, v0}, Lcom/android/server/display/AppSwitchServer$$ExternalSyntheticBackport0;->m(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_179
    throw v1

    .line 100
    :cond_17a
    :goto_17a
    const-string v0, "could not decode one of the captures; leaving original"

    invoke-static {v3, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_17f
    .catchall {:try_start_176 .. :try_end_17f} :catchall_18c

    .line 134
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 135
    invoke-static {v7}, Lcom/android/server/display/ScreenshotMirror;->recycle(Landroid/graphics/Bitmap;)V

    .line 136
    invoke-static {v5}, Lcom/android/server/display/ScreenshotMirror;->recycle(Landroid/graphics/Bitmap;)V

    .line 137
    invoke-static {v6}, Lcom/android/server/display/ScreenshotMirror;->recycle(Landroid/graphics/Bitmap;)V

    .line 101
    return-void

    .line 131
    :catchall_18c
    move-exception v0

    move-object v1, v6

    goto :goto_192

    :catchall_18f
    move-exception v0

    move-object v1, v6

    move-object v5, v1

    :goto_192
    move-object v6, v7

    goto :goto_1c0

    .line 93
    :cond_194
    :goto_194
    :try_start_194
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "screencap of display "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " failed; leaving original"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1b0
    .catchall {:try_start_194 .. :try_end_1b0} :catchall_1bd

    .line 134
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 135
    invoke-static {v6}, Lcom/android/server/display/ScreenshotMirror;->recycle(Landroid/graphics/Bitmap;)V

    .line 136
    invoke-static {v6}, Lcom/android/server/display/ScreenshotMirror;->recycle(Landroid/graphics/Bitmap;)V

    .line 137
    invoke-static {v6}, Lcom/android/server/display/ScreenshotMirror;->recycle(Landroid/graphics/Bitmap;)V

    .line 94
    return-void

    .line 131
    :catchall_1bd
    move-exception v0

    move-object v1, v6

    move-object v5, v1

    .line 132
    :goto_1c0
    :try_start_1c0
    const-string v2, "failed to combine screenshot"

    invoke-static {v3, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1c5
    .catchall {:try_start_1c0 .. :try_end_1c5} :catchall_1d3

    .line 134
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 135
    invoke-static {v6}, Lcom/android/server/display/ScreenshotMirror;->recycle(Landroid/graphics/Bitmap;)V

    .line 136
    invoke-static {v5}, Lcom/android/server/display/ScreenshotMirror;->recycle(Landroid/graphics/Bitmap;)V

    .line 137
    invoke-static {v1}, Lcom/android/server/display/ScreenshotMirror;->recycle(Landroid/graphics/Bitmap;)V

    .line 138
    :goto_1d1
    nop

    .line 139
    return-void

    .line 134
    :catchall_1d3
    move-exception v0

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 135
    invoke-static {v6}, Lcom/android/server/display/ScreenshotMirror;->recycle(Landroid/graphics/Bitmap;)V

    .line 136
    invoke-static {v5}, Lcom/android/server/display/ScreenshotMirror;->recycle(Landroid/graphics/Bitmap;)V

    .line 137
    invoke-static {v1}, Lcom/android/server/display/ScreenshotMirror;->recycle(Landroid/graphics/Bitmap;)V

    .line 138
    throw v0
.end method

.method private static join(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 12

    .line 145
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "android.graphics.Bitmap$Config"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 146
    const-string v2, "ARGB_8888"

    invoke-static {v1, v2}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v2

    .line 147
    const-class v3, Landroid/graphics/Bitmap;

    const-string v4, "createBitmap"

    const/4 v5, 0x3

    new-array v6, v5, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x0

    aput-object v7, v6, v8

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v9, 0x1

    aput-object v7, v6, v9

    const/4 v7, 0x2

    aput-object v1, v6, v7

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 149
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    add-int/lit8 v3, v3, 0x18

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    add-int/2addr v3, v4

    .line 150
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 151
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v3, v5, v8

    aput-object v4, v5, v9

    aput-object v2, v5, v7

    invoke-virtual {v1, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    .line 153
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 154
    const v3, -0xededee

    invoke-virtual {v2, v3}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 155
    const/4 v3, 0x0

    invoke-virtual {v2, p0, v3, v3, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 156
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    add-int/lit8 p0, p0, 0x18

    int-to-float p0, p0

    invoke-virtual {v2, p1, p0, v3, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
    :try_end_6b
    .catchall {:try_start_1 .. :try_end_6b} :catchall_6c

    .line 157
    return-object v1

    .line 158
    :catchall_6c
    move-exception p0

    .line 159
    const-string p1, "ScreenshotMirror"

    const-string v1, "join failed"

    invoke-static {p1, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 160
    return-object v0
.end method

.method private static recycle(Landroid/graphics/Bitmap;)V
    .registers 2

    .line 180
    if-eqz p0, :cond_e

    :try_start_2
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_e

    .line 181
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_b
    .catchall {:try_start_2 .. :try_end_b} :catchall_c

    goto :goto_e

    .line 183
    :catchall_c
    move-exception p0

    goto :goto_f

    .line 184
    :cond_e
    :goto_e
    nop

    .line 185
    :goto_f
    return-void
.end method

.method private static varargs run([Ljava/lang/String;)I
    .registers 3

    .line 219
    nop

    .line 221
    const/4 v0, 0x0

    :try_start_2
    new-instance v1, Ljava/lang/ProcessBuilder;

    invoke-direct {v1, p0}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-virtual {v1, p0}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    .line 222
    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 223
    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I

    move-result p0
    :try_end_1b
    .catchall {:try_start_2 .. :try_end_1b} :catchall_21

    .line 227
    if-eqz v0, :cond_20

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    .line 223
    :cond_20
    return p0

    .line 224
    :catchall_21
    move-exception p0

    .line 225
    nop

    .line 227
    if-eqz v0, :cond_28

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    .line 225
    :cond_28
    const/4 p0, -0x1

    return p0
.end method

.method public static start()V
    .registers 4

    .line 57
    new-instance v0, Ljava/io/File;

    const-string v1, "/sdcard/Pictures/Screenshots"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 58
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    const-string v2, "ScreenshotMirror"

    if-nez v0, :cond_15

    .line 59
    const-string v0, "/sdcard/Pictures/Screenshots does not exist; not watching for screenshots"

    invoke-static {v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    return-void

    .line 64
    :cond_15
    new-instance v0, Lcom/android/server/display/ScreenshotMirror$1;

    const/16 v3, 0x88

    invoke-direct {v0, v1, v3}, Lcom/android/server/display/ScreenshotMirror$1;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/display/ScreenshotMirror;->sObserver:Landroid/os/FileObserver;

    .line 76
    sget-object v0, Lcom/android/server/display/ScreenshotMirror;->sObserver:Landroid/os/FileObserver;

    invoke-virtual {v0}, Landroid/os/FileObserver;->startWatching()V

    .line 77
    const-string v0, "watching /sdcard/Pictures/Screenshots; screenshots will include the DS2 when attached"

    invoke-static {v2, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    return-void
.end method
