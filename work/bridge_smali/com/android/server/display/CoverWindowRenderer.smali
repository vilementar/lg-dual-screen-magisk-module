.class public Lcom/android/server/display/CoverWindowRenderer;
.super Ljava/lang/Object;
.source "CoverWindowRenderer.java"


# static fields
.field private static final BATTERY_CAPACITY:Ljava/lang/String; = "/sys/class/power_supply/battery/capacity"

.field private static final BATTERY_STATUS:Ljava/lang/String; = "/sys/class/power_supply/battery/status"

.field private static final BATT_ICON_H:I = 0x12

.field private static final BATT_ICON_W:I = 0x12

.field private static final BLACK:I = -0x1000000

.field private static final DATE_BOTTOM_GAP:I = 0x3

.field private static final FONT_BATTERY:F = 13.0f

.field private static final FONT_DATE:F = 20.0f

.field private static final FONT_TIME:F = 48.0f

.field private static final HEIGHT:I = 0x40

.field private static final INTERVAL_MS:J = 0x4e20L

.field private static final LG_NUMBER_FONT:Ljava/lang/String; = "/data/adb/modules/lg_velvet_aio_ksu/fonts/font_lg_smart_ui_num00_regular.ttf"

.field private static final MARGIN_END:I = 0x2

.field private static final MARGIN_START:I = 0x2

.field private static final NOTIF_TTL_MS:J = 0xbb8L

.field private static final TAG:Ljava/lang/String; = "CoverWindowRenderer"

.field private static final WHITE:I = -0x1

.field private static final WIDTH:I = 0x100

.field private static sSimPropWarned:Z

.field private static sStyleFill:Ljava/lang/Object;

.field private static sStyleStroke:Ljava/lang/Object;


# instance fields
.field private mBattPaint:Landroid/graphics/Paint;

.field private mBitmap:Landroid/graphics/Bitmap;

.field private mCanvas:Landroid/graphics/Canvas;

.field private final mClockFmt:Ljava/text/SimpleDateFormat;

.field private mClockPaint:Landroid/graphics/Paint;

.field private final mController:Lcom/android/server/display/SubLcdController;

.field private volatile mCoverClosed:Z

.field private final mDateFmts:[Ljava/text/SimpleDateFormat;

.field private mDatePaint:Landroid/graphics/Paint;

.field private final mHandler:Landroid/os/Handler;

.field private mIconPaint:Landroid/graphics/Paint;

.field private mLastRendered:Ljava/lang/String;

.field private mNotifCheckedAt:J

.field private mNotifCount:I

.field private mPendingSignature:Ljava/lang/String;

.field private final mPixels:[I

.field private mRunning:Z

.field private final mTick:Ljava/lang/Runnable;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCoverClosed(Lcom/android/server/display/CoverWindowRenderer;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/server/display/CoverWindowRenderer;->mCoverClosed:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/android/server/display/CoverWindowRenderer;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcom/android/server/display/CoverWindowRenderer;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRunning(Lcom/android/server/display/CoverWindowRenderer;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/server/display/CoverWindowRenderer;->mRunning:Z

    return p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 395
    const/4 v0, 0x0

    sput-boolean v0, Lcom/android/server/display/CoverWindowRenderer;->sSimPropWarned:Z

    return-void
.end method

.method public constructor <init>(Lcom/android/server/display/SubLcdController;Landroid/os/Handler;)V
    .registers 9

    .line 194
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    const/16 v0, 0x4000

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mPixels:[I

    .line 170
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iput-object v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mClockFmt:Ljava/text/SimpleDateFormat;

    .line 178
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/text/SimpleDateFormat;

    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "EEE, MMM d"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v3, "EEE MMM d"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    const/4 v3, 0x1

    aput-object v1, v0, v3

    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v4, "MMM d"

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v4, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    const/4 v4, 0x2

    aput-object v1, v0, v4

    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v4, "M/d"

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v4, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    const/4 v4, 0x3

    aput-object v1, v0, v4

    iput-object v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mDateFmts:[Ljava/text/SimpleDateFormat;

    .line 192
    iput-boolean v3, p0, Lcom/android/server/display/CoverWindowRenderer;->mCoverClosed:Z

    .line 252
    new-instance v0, Lcom/android/server/display/CoverWindowRenderer$1;

    invoke-direct {v0, p0}, Lcom/android/server/display/CoverWindowRenderer$1;-><init>(Lcom/android/server/display/CoverWindowRenderer;)V

    iput-object v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mTick:Ljava/lang/Runnable;

    .line 405
    iput v2, p0, Lcom/android/server/display/CoverWindowRenderer;->mNotifCount:I

    .line 406
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mNotifCheckedAt:J

    .line 195
    iput-object p1, p0, Lcom/android/server/display/CoverWindowRenderer;->mController:Lcom/android/server/display/SubLcdController;

    .line 196
    iput-object p2, p0, Lcom/android/server/display/CoverWindowRenderer;->mHandler:Landroid/os/Handler;

    .line 197
    return-void
.end method

.method private activeNotifications()I
    .registers 8

    .line 410
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 411
    iget-wide v2, p0, Lcom/android/server/display/CoverWindowRenderer;->mNotifCheckedAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xbb8

    cmp-long v6, v2, v4

    if-gez v6, :cond_11

    .line 412
    iget v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mNotifCount:I

    return v0

    .line 414
    :cond_11
    iput-wide v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mNotifCheckedAt:J

    .line 415
    nop

    .line 417
    const/4 v0, 0x0

    :try_start_15
    new-instance v1, Ljava/lang/ProcessBuilder;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "sh"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "-c"

    const/4 v4, 0x1

    aput-object v3, v2, v4

    const-string v3, "dumpsys notification 2>/dev/null | grep -c \'^    NotificationRecord\'"

    const/4 v5, 0x2

    aput-object v3, v2, v5

    invoke-direct {v1, v2}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 419
    invoke-virtual {v1, v4}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    .line 420
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    .line 421
    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_42
    .catchall {:try_start_15 .. :try_end_42} :catchall_65

    .line 422
    :try_start_42
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    .line 423
    if-eqz v2, :cond_52

    .line 424
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/android/server/display/CoverWindowRenderer;->mNotifCount:I
    :try_end_52
    .catchall {:try_start_42 .. :try_end_52} :catchall_5b

    .line 426
    :cond_52
    :try_start_52
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 427
    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I
    :try_end_58
    .catchall {:try_start_52 .. :try_end_58} :catchall_65

    .line 431
    if-eqz v0, :cond_6b

    goto :goto_68

    .line 420
    :catchall_5b
    move-exception v2

    :try_start_5c
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_5f
    .catchall {:try_start_5c .. :try_end_5f} :catchall_60

    goto :goto_64

    :catchall_60
    move-exception v1

    :try_start_61
    invoke-static {v2, v1}, Lcom/android/server/display/AppSwitchServer$$ExternalSyntheticBackport0;->m(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_64
    throw v2
    :try_end_65
    .catchall {:try_start_61 .. :try_end_65} :catchall_65

    .line 428
    :catchall_65
    move-exception v1

    .line 431
    if-eqz v0, :cond_6b

    :goto_68
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    .line 433
    :cond_6b
    iget v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mNotifCount:I

    return v0
.end method

.method private blank()V
    .registers 4

    .line 244
    :try_start_0
    iget-object v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mPixels:[I

    const/high16 v1, -0x1000000

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    .line 245
    iget-object v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mController:Lcom/android/server/display/SubLcdController;

    iget-object v1, p0, Lcom/android/server/display/CoverWindowRenderer;->mPixels:[I

    invoke-virtual {v0, v1}, Lcom/android/server/display/SubLcdController;->drawSubDisplay([I)Z

    .line 246
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mLastRendered:Ljava/lang/String;
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_12

    .line 249
    goto :goto_1a

    .line 247
    :catchall_12
    move-exception v0

    .line 248
    const-string v1, "CoverWindowRenderer"

    const-string v2, "blank failed"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 250
    :goto_1a
    return-void
.end method

.method private static bootstrapTypeface()V
    .registers 4

    .line 77
    :try_start_0
    const-class v0, Landroid/graphics/Typeface;

    const-string v1, "loadPreinstalledSystemFontMap"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    .line 78
    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 79
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 80
    new-array v1, v2, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_15
    .catchall {:try_start_0 .. :try_end_15} :catchall_16

    .line 83
    goto :goto_1e

    .line 81
    :catchall_16
    move-exception v0

    .line 82
    const-string v1, "CoverWindowRenderer"

    const-string v2, "Typeface bootstrap failed; text rendering will not work"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 84
    :goto_1e
    return-void
.end method

.method private static createBitmap(II)Landroid/graphics/Bitmap;
    .registers 11

    .line 160
    :try_start_0
    const-string v0, "android.graphics.Bitmap$Config"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 161
    const-string v1, "ARGB_8888"

    invoke-static {v0, v1}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v1

    .line 162
    const-class v2, Landroid/graphics/Bitmap;

    const-string v3, "createBitmap"

    const/4 v4, 0x3

    new-array v5, v4, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x1

    aput-object v6, v5, v8

    const/4 v6, 0x2

    aput-object v0, v5, v6

    .line 163
    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 164
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array v2, v4, [Ljava/lang/Object;

    aput-object p0, v2, v7

    aput-object p1, v2, v8

    aput-object v1, v2, v6

    const/4 p0, 0x0

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Bitmap;
    :try_end_3b
    .catchall {:try_start_0 .. :try_end_3b} :catchall_3c

    return-object p0

    .line 165
    :catchall_3c
    move-exception p0

    .line 166
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "cannot create bitmap"

    invoke-direct {p1, v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method private drawBatteryIcon(FFFFI)V
    .registers 16

    .line 441
    const v0, 0x3f51eb85    # 0.82f

    mul-float v0, v0, p3

    .line 442
    sub-float/2addr p3, v0

    .line 443
    const v1, 0x3f0ccccd    # 0.55f

    mul-float v1, v1, p4

    .line 444
    sub-float/2addr p4, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr p4, v2

    add-float/2addr p2, p4

    .line 446
    iget-object p4, p0, Lcom/android/server/display/CoverWindowRenderer;->mIconPaint:Landroid/graphics/Paint;

    sget-object v3, Lcom/android/server/display/CoverWindowRenderer;->sStyleStroke:Ljava/lang/Object;

    invoke-direct {p0, p4, v3}, Lcom/android/server/display/CoverWindowRenderer;->setStyle(Landroid/graphics/Paint;Ljava/lang/Object;)V

    .line 447
    iget-object p4, p0, Lcom/android/server/display/CoverWindowRenderer;->mIconPaint:Landroid/graphics/Paint;

    const v3, 0x3fb33333    # 1.4f

    invoke-virtual {p4, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 448
    new-instance p4, Landroid/graphics/RectF;

    add-float v4, p1, v0

    add-float v9, p2, v1

    invoke-direct {p4, p1, p2, v4, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 449
    iget-object v3, p0, Lcom/android/server/display/CoverWindowRenderer;->mCanvas:Landroid/graphics/Canvas;

    iget-object v5, p0, Lcom/android/server/display/CoverWindowRenderer;->mIconPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, p4, v2, v2, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 451
    iget-object p4, p0, Lcom/android/server/display/CoverWindowRenderer;->mIconPaint:Landroid/graphics/Paint;

    sget-object v3, Lcom/android/server/display/CoverWindowRenderer;->sStyleFill:Ljava/lang/Object;

    invoke-direct {p0, p4, v3}, Lcom/android/server/display/CoverWindowRenderer;->setStyle(Landroid/graphics/Paint;Ljava/lang/Object;)V

    .line 453
    const p4, 0x3ee66666    # 0.45f

    mul-float p4, p4, v1

    .line 454
    iget-object v3, p0, Lcom/android/server/display/CoverWindowRenderer;->mCanvas:Landroid/graphics/Canvas;

    sub-float v5, v1, p4

    div-float/2addr v5, v2

    add-float/2addr v5, p2

    const v6, 0x3f333333    # 0.7f

    mul-float p3, p3, v6

    add-float v6, v4, p3

    add-float/2addr v1, p4

    div-float/2addr v1, v2

    add-float v7, p2, v1

    iget-object v8, p0, Lcom/android/server/display/CoverWindowRenderer;->mIconPaint:Landroid/graphics/Paint;

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 457
    if-lez p5, :cond_7c

    .line 458
    nop

    .line 459
    const p3, 0x408ccccd    # 4.4f

    sub-float/2addr v0, p3

    .line 460
    const/16 p3, 0x64

    invoke-static {p3, p5}, Ljava/lang/Math;->min(II)I

    move-result p3

    int-to-float p3, p3

    mul-float v0, v0, p3

    const/high16 p3, 0x42c80000    # 100.0f

    div-float/2addr v0, p3

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-static {p3, v0}, Ljava/lang/Math;->max(FF)F

    move-result p3

    .line 461
    iget-object v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mCanvas:Landroid/graphics/Canvas;

    const p4, 0x400ccccd    # 2.2f

    add-float v1, p1, p4

    add-float v2, p2, p4

    add-float v3, v1, p3

    sub-float v4, v9, p4

    iget-object v5, p0, Lcom/android/server/display/CoverWindowRenderer;->mIconPaint:Landroid/graphics/Paint;

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 464
    :cond_7c
    return-void
.end method

.method private drawBell(FFFF)V
    .registers 18

    .line 495
    iget-object v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mIconPaint:Landroid/graphics/Paint;

    sget-object v1, Lcom/android/server/display/CoverWindowRenderer;->sStyleFill:Ljava/lang/Object;

    invoke-direct {p0, v0, v1}, Lcom/android/server/display/CoverWindowRenderer;->setStyle(Landroid/graphics/Paint;Ljava/lang/Object;)V

    .line 497
    const/high16 v0, 0x40000000    # 2.0f

    div-float v0, p3, v0

    add-float/2addr v0, p1

    .line 498
    const v1, 0x3f3d70a4    # 0.74f

    mul-float v1, v1, p4

    add-float v4, p2, v1

    .line 499
    const v1, 0x3df5c28f    # 0.12f

    mul-float v1, v1, p4

    add-float v11, p2, v1

    .line 502
    const v1, 0x3db851ec    # 0.09f

    mul-float v1, v1, p3

    .line 503
    iget-object v2, p0, Lcom/android/server/display/CoverWindowRenderer;->mCanvas:Landroid/graphics/Canvas;

    add-float v3, p2, v1

    iget-object v5, p0, Lcom/android/server/display/CoverWindowRenderer;->mIconPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v0, v3, v1, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 506
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    .line 507
    const v1, 0x3e23d70a    # 0.16f

    mul-float v9, p3, v1

    sub-float v3, v0, v9

    invoke-virtual {v2, v3, v11}, Landroid/graphics/Path;->moveTo(FF)V

    .line 508
    const/high16 v3, 0x3f000000    # 0.5f

    mul-float v10, p3, v3

    sub-float v3, v0, v10

    const v5, 0x3e99999a    # 0.3f

    mul-float v5, v5, p4

    add-float/2addr p2, v5

    const v5, 0x3eeb851f    # 0.46f

    mul-float v12, p3, v5

    sub-float v5, v0, v12

    const v6, 0x3d75c28f    # 0.06f

    mul-float v6, v6, p4

    sub-float v6, v4, v6

    move v7, v3

    move v8, v4

    move v4, p2

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 511
    move v4, v8

    add-float v8, v0, v10

    invoke-virtual {v2, v8, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 512
    add-float/2addr v12, v0

    add-float v10, v0, v9

    move v9, p2

    move-object v5, v2

    move v7, v6

    move v6, v12

    invoke-virtual/range {v5 .. v11}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 515
    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 516
    iget-object p2, p0, Lcom/android/server/display/CoverWindowRenderer;->mCanvas:Landroid/graphics/Canvas;

    iget-object v3, p0, Lcom/android/server/display/CoverWindowRenderer;->mIconPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 519
    iget-object v2, p0, Lcom/android/server/display/CoverWindowRenderer;->mCanvas:Landroid/graphics/Canvas;

    const p2, 0x3d23d70a    # 0.04f

    mul-float p2, p2, p3

    sub-float v3, p1, p2

    const p2, 0x3f851eb8    # 1.04f

    mul-float p2, p2, p3

    add-float v5, p1, p2

    const p1, 0x3d8f5c29    # 0.07f

    mul-float p1, p1, p4

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    add-float v6, v4, p1

    iget-object v7, p0, Lcom/android/server/display/CoverWindowRenderer;->mIconPaint:Landroid/graphics/Paint;

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 523
    iget-object p1, p0, Lcom/android/server/display/CoverWindowRenderer;->mCanvas:Landroid/graphics/Canvas;

    mul-float v1, v1, p4

    add-float/2addr v4, v1

    const v1, 0x3e051eb8    # 0.13f

    mul-float v1, v1, p3

    invoke-static {p2, v1}, Ljava/lang/Math;->max(FF)F

    move-result p2

    iget-object v1, p0, Lcom/android/server/display/CoverWindowRenderer;->mIconPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v4, p2, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 524
    return-void
.end method

.method private drawNoSimIcon(FFFF)V
    .registers 14

    .line 468
    iget-object v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mIconPaint:Landroid/graphics/Paint;

    sget-object v1, Lcom/android/server/display/CoverWindowRenderer;->sStyleStroke:Ljava/lang/Object;

    invoke-direct {p0, v0, v1}, Lcom/android/server/display/CoverWindowRenderer;->setStyle(Landroid/graphics/Paint;Ljava/lang/Object;)V

    .line 469
    iget-object v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mIconPaint:Landroid/graphics/Paint;

    const v1, 0x3fa66666    # 1.3f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 472
    const v0, 0x3eae147b    # 0.34f

    mul-float v0, v0, p3

    .line 473
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 474
    invoke-virtual {v1, p1, p2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 475
    add-float/2addr p3, p1

    sub-float v2, p3, v0

    invoke-virtual {v1, v2, p2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 476
    add-float/2addr v0, p2

    invoke-virtual {v1, p3, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 477
    add-float/2addr p4, p2

    invoke-virtual {v1, p3, p4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 478
    invoke-virtual {v1, p1, p4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 479
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 480
    iget-object v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mCanvas:Landroid/graphics/Canvas;

    iget-object v2, p0, Lcom/android/server/display/CoverWindowRenderer;->mIconPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 483
    iget-object v3, p0, Lcom/android/server/display/CoverWindowRenderer;->mCanvas:Landroid/graphics/Canvas;

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float v4, p1, v0

    add-float v5, p4, v0

    add-float v6, p3, v0

    sub-float v7, p2, v0

    iget-object v8, p0, Lcom/android/server/display/CoverWindowRenderer;->mIconPaint:Landroid/graphics/Paint;

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 484
    return-void
.end method

.method private initGraphics()V
    .registers 5

    .line 118
    iget-object v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mCanvas:Landroid/graphics/Canvas;

    if-eqz v0, :cond_5

    .line 119
    return-void

    .line 121
    :cond_5
    invoke-static {}, Lcom/android/server/display/CoverWindowRenderer;->bootstrapTypeface()V

    .line 122
    invoke-static {}, Lcom/android/server/display/CoverWindowRenderer;->resolveStyles()V

    .line 124
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 126
    :try_start_d
    const-string v1, "/data/adb/modules/lg_velvet_aio_ksu/fonts/font_lg_smart_ui_num00_regular.ttf"

    invoke-static {v1}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v1
    :try_end_13
    .catchall {:try_start_d .. :try_end_13} :catchall_17

    .line 127
    if-eqz v1, :cond_16

    .line 128
    move-object v0, v1

    .line 132
    :cond_16
    goto :goto_1f

    .line 130
    :catchall_17
    move-exception v1

    .line 131
    const-string v2, "CoverWindowRenderer"

    const-string v3, "LG number font unavailable, falling back to the system font"

    invoke-static {v2, v3, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 134
    :goto_1f
    const/16 v1, 0x100

    const/16 v2, 0x40

    invoke-static {v1, v2}, Lcom/android/server/display/CoverWindowRenderer;->createBitmap(II)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/display/CoverWindowRenderer;->mBitmap:Landroid/graphics/Bitmap;

    .line 135
    new-instance v1, Landroid/graphics/Canvas;

    iget-object v2, p0, Lcom/android/server/display/CoverWindowRenderer;->mBitmap:Landroid/graphics/Bitmap;

    invoke-direct {v1, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v1, p0, Lcom/android/server/display/CoverWindowRenderer;->mCanvas:Landroid/graphics/Canvas;

    .line 137
    const/high16 v1, 0x42400000    # 48.0f

    invoke-static {v1, v0}, Lcom/android/server/display/CoverWindowRenderer;->textPaint(FLandroid/graphics/Typeface;)Landroid/graphics/Paint;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mClockPaint:Landroid/graphics/Paint;

    .line 138
    const/high16 v0, 0x41a00000    # 20.0f

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v0, v1}, Lcom/android/server/display/CoverWindowRenderer;->textPaint(FLandroid/graphics/Typeface;)Landroid/graphics/Paint;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mDatePaint:Landroid/graphics/Paint;

    .line 139
    const/high16 v0, 0x41500000    # 13.0f

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v0, v1}, Lcom/android/server/display/CoverWindowRenderer;->textPaint(FLandroid/graphics/Typeface;)Landroid/graphics/Paint;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mBattPaint:Landroid/graphics/Paint;

    .line 140
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mIconPaint:Landroid/graphics/Paint;

    .line 141
    iget-object v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mIconPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 142
    iget-object v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mIconPaint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 143
    return-void
.end method

.method private static isSimAbsent()Z
    .registers 2

    .line 536
    invoke-static {}, Lcom/android/server/display/CoverWindowRenderer;->readSimState()Ljava/lang/String;

    move-result-object v0

    .line 537
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1d

    const-string v1, "ABSENT"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1d

    const-string v1, "UNKNOWN"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1b

    goto :goto_1d

    :cond_1b
    const/4 v0, 0x0

    goto :goto_1e

    :cond_1d
    :goto_1d
    const/4 v0, 0x1

    :goto_1e
    return v0
.end method

.method private pushFrame()V
    .registers 5

    .line 375
    iget-object v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mPendingSignature:Ljava/lang/String;

    .line 376
    iget-object v1, p0, Lcom/android/server/display/CoverWindowRenderer;->mController:Lcom/android/server/display/SubLcdController;

    iget-object v2, p0, Lcom/android/server/display/CoverWindowRenderer;->mPixels:[I

    invoke-virtual {v1, v2}, Lcom/android/server/display/SubLcdController;->drawSubDisplay([I)Z

    move-result v1

    .line 377
    const-string v2, "CoverWindowRenderer"

    if-eqz v1, :cond_27

    .line 378
    iput-object v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mLastRendered:Ljava/lang/String;

    .line 379
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "drew cover window: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_39

    .line 384
    :cond_27
    const-string v0, "drawSubDisplay rejected the frame; re-asserting panel power"

    invoke-static {v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 386
    :try_start_2c
    iget-object v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mController:Lcom/android/server/display/SubLcdController;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/server/display/SubLcdController;->setSubDisplayPowerState(Z)Z
    :try_end_32
    .catchall {:try_start_2c .. :try_end_32} :catchall_33

    .line 389
    goto :goto_39

    .line 387
    :catchall_33
    move-exception v0

    .line 388
    const-string v1, "power re-assert failed"

    invoke-static {v2, v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 391
    :goto_39
    return-void
.end method

.method private static readInt(Ljava/lang/String;I)I
    .registers 3

    .line 587
    :try_start_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/server/display/CoverWindowRenderer;->readString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_d

    return p0

    .line 588
    :catchall_d
    move-exception p0

    .line 589
    return p1
.end method

.method private static readSimState()Ljava/lang/String;
    .registers 9

    .line 544
    const-string v0, "gsm.sim.state"

    const-string v1, ""

    :try_start_4
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_9

    return-object v0

    .line 545
    :catchall_9
    move-exception v2

    .line 546
    sget-boolean v3, Lcom/android/server/display/CoverWindowRenderer;->sSimPropWarned:Z

    const-string v4, "CoverWindowRenderer"

    const/4 v5, 0x1

    if-nez v3, :cond_18

    .line 547
    sput-boolean v5, Lcom/android/server/display/CoverWindowRenderer;->sSimPropWarned:Z

    .line 548
    const-string v3, "SystemProperties unavailable, falling back to getprop"

    invoke-static {v4, v3, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 552
    :cond_18
    nop

    .line 554
    const/4 v2, 0x0

    :try_start_1a
    new-instance v3, Ljava/lang/ProcessBuilder;

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/String;

    const-string v7, "/system/bin/getprop"

    const/4 v8, 0x0

    aput-object v7, v6, v8

    aput-object v0, v6, v5

    invoke-direct {v3, v6}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 555
    invoke-virtual {v3, v5}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    .line 556
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v3, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_3f
    .catchall {:try_start_1a .. :try_end_3f} :catchall_57

    .line 557
    :try_start_3f
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    .line 558
    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I

    .line 559
    if-nez v2, :cond_49

    goto :goto_4d

    :cond_49
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1
    :try_end_4d
    .catchall {:try_start_3f .. :try_end_4d} :catchall_54

    .line 564
    :goto_4d
    nop

    .line 565
    :try_start_4e
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_51
    .catchall {:try_start_4e .. :try_end_51} :catchall_52

    goto :goto_53

    :catchall_52
    move-exception v0

    .line 559
    :goto_53
    return-object v1

    .line 560
    :catchall_54
    move-exception v0

    move-object v2, v3

    goto :goto_58

    :catchall_57
    move-exception v0

    .line 561
    :goto_58
    :try_start_58
    const-string v3, "getprop fallback failed"

    invoke-static {v4, v3, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_5d
    .catchall {:try_start_58 .. :try_end_5d} :catchall_66

    .line 562
    nop

    .line 564
    if-eqz v2, :cond_65

    .line 565
    :try_start_60
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_63
    .catchall {:try_start_60 .. :try_end_63} :catchall_64

    goto :goto_65

    :catchall_64
    move-exception v0

    .line 562
    :cond_65
    :goto_65
    return-object v1

    .line 564
    :catchall_66
    move-exception v0

    if-eqz v2, :cond_6e

    .line 565
    :try_start_69
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_6c
    .catchall {:try_start_69 .. :try_end_6c} :catchall_6d

    goto :goto_6e

    :catchall_6d
    move-exception v1

    .line 567
    :cond_6e
    :goto_6e
    throw v0
.end method

.method private static readString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 571
    nop

    .line 573
    const/4 v0, 0x0

    :try_start_2
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, p0}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_c
    .catchall {:try_start_2 .. :try_end_c} :catchall_21

    .line 574
    :try_start_c
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    .line 575
    if-nez p0, :cond_13

    goto :goto_17

    :cond_13
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1
    :try_end_17
    .catchall {:try_start_c .. :try_end_17} :catchall_1e

    .line 579
    :goto_17
    nop

    .line 580
    :try_start_18
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_1b
    .catchall {:try_start_18 .. :try_end_1b} :catchall_1c

    goto :goto_1d

    :catchall_1c
    move-exception p0

    .line 575
    :goto_1d
    return-object p1

    .line 576
    :catchall_1e
    move-exception p0

    move-object v0, v1

    goto :goto_22

    :catchall_21
    move-exception p0

    .line 577
    :goto_22
    nop

    .line 579
    if-eqz v0, :cond_2a

    .line 580
    :try_start_25
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_29

    goto :goto_2a

    :catchall_29
    move-exception p0

    .line 577
    :cond_2a
    :goto_2a
    return-object p1
.end method

.method private static resolveStyles()V
    .registers 3

    .line 91
    sget-object v0, Lcom/android/server/display/CoverWindowRenderer;->sStyleFill:Ljava/lang/Object;

    if-eqz v0, :cond_5

    .line 92
    return-void

    .line 95
    :cond_5
    :try_start_5
    const-string v0, "android.graphics.Paint$Style"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 96
    const-string v1, "FILL"

    invoke-static {v0, v1}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v1

    sput-object v1, Lcom/android/server/display/CoverWindowRenderer;->sStyleFill:Ljava/lang/Object;

    .line 97
    const-string v1, "STROKE"

    invoke-static {v0, v1}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    sput-object v0, Lcom/android/server/display/CoverWindowRenderer;->sStyleStroke:Ljava/lang/Object;
    :try_end_1b
    .catchall {:try_start_5 .. :try_end_1b} :catchall_1c

    .line 100
    goto :goto_24

    .line 98
    :catchall_1c
    move-exception v0

    .line 99
    const-string v1, "CoverWindowRenderer"

    const-string v2, "cannot resolve Paint.Style"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 101
    :goto_24
    return-void
.end method

.method private setStyle(Landroid/graphics/Paint;Ljava/lang/Object;)V
    .registers 9

    .line 105
    :try_start_0
    const-class v0, Landroid/graphics/Paint;

    const-string v1, "setStyle"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-string v4, "android.graphics.Paint$Style"

    .line 106
    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    .line 105
    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 107
    new-array v1, v2, [Ljava/lang/Object;

    aput-object p2, v1, v5

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1b
    .catchall {:try_start_0 .. :try_end_1b} :catchall_1c

    .line 110
    goto :goto_1d

    .line 108
    :catchall_1c
    move-exception p1

    .line 111
    :goto_1d
    return-void
.end method

.method private static textPaint(FLandroid/graphics/Typeface;)Landroid/graphics/Paint;
    .registers 4

    .line 146
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    .line 147
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 148
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setSubpixelText(Z)V

    .line 149
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 150
    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 151
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 152
    return-object v0
.end method


# virtual methods
.method drawFrame()Z
    .registers 20

    .line 277
    move-object/from16 v0, p0

    invoke-direct {v0}, Lcom/android/server/display/CoverWindowRenderer;->initGraphics()V

    .line 279
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    .line 280
    iget-object v2, v0, Lcom/android/server/display/CoverWindowRenderer;->mClockFmt:Ljava/text/SimpleDateFormat;

    invoke-virtual {v2, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    .line 283
    iget-object v3, v0, Lcom/android/server/display/CoverWindowRenderer;->mClockPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    .line 284
    const/high16 v6, 0x40000000    # 2.0f

    add-float/2addr v3, v6

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v3, v3

    add-int/lit8 v7, v3, 0x6

    .line 285
    rsub-int v3, v7, 0x100

    add-int/lit8 v3, v3, -0x2

    .line 288
    iget-object v4, v0, Lcom/android/server/display/CoverWindowRenderer;->mDateFmts:[Ljava/text/SimpleDateFormat;

    iget-object v5, v0, Lcom/android/server/display/CoverWindowRenderer;->mDateFmts:[Ljava/text/SimpleDateFormat;

    array-length v5, v5

    const/4 v8, 0x1

    sub-int/2addr v5, v8

    aget-object v4, v4, v5

    invoke-virtual {v4, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 289
    iget-object v5, v0, Lcom/android/server/display/CoverWindowRenderer;->mDateFmts:[Ljava/text/SimpleDateFormat;

    array-length v9, v5

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_3d
    if-ge v11, v9, :cond_5c

    aget-object v12, v5, v11

    .line 290
    invoke-virtual {v12, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v12

    sget-object v13, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v12, v13}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    .line 291
    iget-object v13, v0, Lcom/android/server/display/CoverWindowRenderer;->mDatePaint:Landroid/graphics/Paint;

    invoke-virtual {v13, v12}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v13

    int-to-float v14, v3

    cmpg-float v13, v13, v14

    if-gtz v13, :cond_59

    .line 292
    nop

    .line 293
    move-object v4, v12

    goto :goto_5c

    .line 289
    :cond_59
    add-int/lit8 v11, v11, 0x1

    goto :goto_3d

    .line 297
    :cond_5c
    :goto_5c
    const-string v1, "/sys/class/power_supply/battery/capacity"

    const/4 v3, -0x1

    invoke-static {v1, v3}, Lcom/android/server/display/CoverWindowRenderer;->readInt(Ljava/lang/String;I)I

    move-result v5

    .line 298
    const-string v1, "/sys/class/power_supply/battery/status"

    const-string v3, ""

    invoke-static {v1, v3}, Lcom/android/server/display/CoverWindowRenderer;->readString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v9, "Charging"

    invoke-virtual {v9, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    .line 299
    invoke-static {}, Lcom/android/server/display/CoverWindowRenderer;->isSimAbsent()Z

    move-result v9

    .line 300
    if-ltz v5, :cond_8b

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "%"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    goto :goto_8d

    :cond_8b
    const-string v11, "--"

    :goto_8d
    if-eqz v1, :cond_91

    const-string v3, "+"

    :cond_91
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 301
    invoke-direct {v0}, Lcom/android/server/display/CoverWindowRenderer;->activeNotifications()I

    move-result v12

    .line 303
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "|"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 304
    iget-object v3, v0, Lcom/android/server/display/CoverWindowRenderer;->mLastRendered:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_de

    .line 305
    return v10

    .line 307
    :cond_de
    iput-object v1, v0, Lcom/android/server/display/CoverWindowRenderer;->mPendingSignature:Ljava/lang/String;

    .line 309
    iget-object v1, v0, Lcom/android/server/display/CoverWindowRenderer;->mCanvas:Landroid/graphics/Canvas;

    const/high16 v3, -0x1000000

    invoke-virtual {v1, v3}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 314
    iget-object v1, v0, Lcom/android/server/display/CoverWindowRenderer;->mClockPaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->ascent()F

    move-result v1

    iget-object v3, v0, Lcom/android/server/display/CoverWindowRenderer;->mClockPaint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->descent()F

    move-result v3

    add-float/2addr v1, v3

    const/high16 v3, 0x42800000    # 64.0f

    sub-float v1, v3, v1

    div-float/2addr v1, v6

    .line 315
    iget-object v10, v0, Lcom/android/server/display/CoverWindowRenderer;->mCanvas:Landroid/graphics/Canvas;

    iget-object v13, v0, Lcom/android/server/display/CoverWindowRenderer;->mClockPaint:Landroid/graphics/Paint;

    invoke-virtual {v10, v2, v6, v1, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 319
    iget-object v1, v0, Lcom/android/server/display/CoverWindowRenderer;->mDatePaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->ascent()F

    move-result v1

    iget-object v2, v0, Lcom/android/server/display/CoverWindowRenderer;->mDatePaint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->descent()F

    move-result v2

    .line 320
    iget-object v10, v0, Lcom/android/server/display/CoverWindowRenderer;->mBattPaint:Landroid/graphics/Paint;

    invoke-virtual {v10}, Landroid/graphics/Paint;->ascent()F

    move-result v10

    iget-object v13, v0, Lcom/android/server/display/CoverWindowRenderer;->mBattPaint:Landroid/graphics/Paint;

    invoke-virtual {v13}, Landroid/graphics/Paint;->descent()F

    move-result v13

    .line 321
    neg-float v14, v1

    add-float/2addr v14, v2

    .line 322
    neg-float v2, v10

    add-float/2addr v2, v13

    const/high16 v15, 0x41900000    # 18.0f

    invoke-static {v2, v15}, Ljava/lang/Math;->max(FF)F

    move-result v15

    .line 323
    const/high16 v2, 0x40400000    # 3.0f

    add-float v16, v14, v2

    add-float v16, v16, v15

    .line 324
    sub-float v3, v3, v16

    div-float/2addr v3, v6

    .line 326
    sub-float v1, v3, v1

    .line 327
    const/high16 v16, 0x40400000    # 3.0f

    iget-object v2, v0, Lcom/android/server/display/CoverWindowRenderer;->mDatePaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    .line 328
    const/high16 v17, 0x40000000    # 2.0f

    iget-object v6, v0, Lcom/android/server/display/CoverWindowRenderer;->mCanvas:Landroid/graphics/Canvas;

    const/high16 v18, 0x437e0000    # 254.0f

    sub-float v2, v18, v2

    const/16 v18, 0x1

    iget-object v8, v0, Lcom/android/server/display/CoverWindowRenderer;->mDatePaint:Landroid/graphics/Paint;

    invoke-virtual {v6, v4, v2, v1, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 331
    add-float/2addr v3, v14

    add-float v3, v3, v16

    .line 332
    div-float v1, v15, v17

    add-float v6, v3, v1

    .line 333
    nop

    .line 335
    nop

    .line 336
    const/high16 v1, 0x41100000    # 9.0f

    sub-float v2, v6, v1

    const/high16 v3, 0x41900000    # 18.0f

    const/high16 v4, 0x41900000    # 18.0f

    const/high16 v1, 0x436c0000    # 236.0f

    invoke-direct/range {v0 .. v5}, Lcom/android/server/display/CoverWindowRenderer;->drawBatteryIcon(FFFFI)V

    .line 338
    iget-object v2, v0, Lcom/android/server/display/CoverWindowRenderer;->mBattPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    .line 339
    const/high16 v3, 0x40800000    # 4.0f

    add-float/2addr v2, v3

    sub-float/2addr v1, v2

    .line 340
    add-float/2addr v10, v13

    div-float v10, v10, v17

    sub-float v2, v6, v10

    .line 341
    iget-object v3, v0, Lcom/android/server/display/CoverWindowRenderer;->mCanvas:Landroid/graphics/Canvas;

    iget-object v4, v0, Lcom/android/server/display/CoverWindowRenderer;->mBattPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v11, v1, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 343
    const v3, 0x3f4ccccd    # 0.8f

    const/high16 v4, 0x40a00000    # 5.0f

    if-eqz v9, :cond_183

    .line 344
    mul-float v5, v15, v3

    .line 345
    add-float v8, v5, v4

    sub-float/2addr v1, v8

    .line 346
    div-float v8, v5, v17

    sub-float v8, v6, v8

    invoke-direct {v0, v1, v8, v5, v5}, Lcom/android/server/display/CoverWindowRenderer;->drawNoSimIcon(FFFF)V

    .line 349
    :cond_183
    if-lez v12, :cond_1bb

    .line 350
    const/16 v5, 0x9

    if-le v12, v5, :cond_18c

    const-string v5, "9+"

    goto :goto_190

    :cond_18c
    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    .line 351
    :goto_190
    iget-object v8, v0, Lcom/android/server/display/CoverWindowRenderer;->mBattPaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v5}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v8

    .line 352
    const v9, 0x3f59999a    # 0.85f

    mul-float v15, v15, v9

    .line 353
    mul-float v3, v3, v15

    .line 354
    add-float v9, v3, v17

    add-float v10, v9, v8

    add-float/2addr v10, v4

    .line 355
    sub-float v10, v1, v10

    add-int/lit8 v7, v7, -0x28

    int-to-float v7, v7

    cmpl-float v7, v10, v7

    if-ltz v7, :cond_1bb

    .line 356
    add-float/2addr v8, v4

    sub-float/2addr v1, v8

    .line 357
    iget-object v4, v0, Lcom/android/server/display/CoverWindowRenderer;->mCanvas:Landroid/graphics/Canvas;

    iget-object v7, v0, Lcom/android/server/display/CoverWindowRenderer;->mBattPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v5, v1, v2, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 358
    sub-float/2addr v1, v9

    .line 359
    div-float v2, v15, v17

    sub-float/2addr v6, v2

    invoke-direct {v0, v1, v6, v3, v15}, Lcom/android/server/display/CoverWindowRenderer;->drawBell(FFFF)V

    .line 363
    :cond_1bb
    iget-object v7, v0, Lcom/android/server/display/CoverWindowRenderer;->mBitmap:Landroid/graphics/Bitmap;

    iget-object v8, v0, Lcom/android/server/display/CoverWindowRenderer;->mPixels:[I

    const/16 v13, 0x100

    const/16 v14, 0x40

    const/4 v9, 0x0

    const/16 v10, 0x100

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-virtual/range {v7 .. v14}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 364
    return v18
.end method

.method frameBitmap()Landroid/graphics/Bitmap;
    .registers 2

    .line 371
    iget-object v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mBitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public render()V
    .registers 2

    .line 269
    invoke-virtual {p0}, Lcom/android/server/display/CoverWindowRenderer;->drawFrame()Z

    move-result v0

    if-nez v0, :cond_7

    .line 270
    return-void

    .line 272
    :cond_7
    invoke-direct {p0}, Lcom/android/server/display/CoverWindowRenderer;->pushFrame()V

    .line 273
    return-void
.end method

.method public setCoverClosed(Z)V
    .registers 5

    .line 221
    iget-boolean v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mCoverClosed:Z

    if-ne v0, p1, :cond_5

    .line 222
    return-void

    .line 224
    :cond_5
    iput-boolean p1, p0, Lcom/android/server/display/CoverWindowRenderer;->mCoverClosed:Z

    .line 225
    if-eqz p1, :cond_c

    const-string v0, "closed -> showing strip"

    goto :goto_e

    :cond_c
    const-string v0, "open -> blanking strip"

    :goto_e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cover "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CoverWindowRenderer"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 226
    if-eqz p1, :cond_33

    .line 227
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/server/display/CoverWindowRenderer;->mLastRendered:Ljava/lang/String;

    .line 228
    iget-object p1, p0, Lcom/android/server/display/CoverWindowRenderer;->mHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mTick:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_3d

    .line 230
    :cond_33
    iget-object p1, p0, Lcom/android/server/display/CoverWindowRenderer;->mHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mTick:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 231
    invoke-direct {p0}, Lcom/android/server/display/CoverWindowRenderer;->blank()V

    .line 233
    :goto_3d
    return-void
.end method

.method public start()V
    .registers 4

    .line 200
    const-string v0, "CoverWindowRenderer"

    iget-boolean v1, p0, Lcom/android/server/display/CoverWindowRenderer;->mRunning:Z

    if-eqz v1, :cond_7

    .line 201
    return-void

    .line 203
    :cond_7
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/server/display/CoverWindowRenderer;->mRunning:Z

    .line 206
    :try_start_a
    iget-object v2, p0, Lcom/android/server/display/CoverWindowRenderer;->mController:Lcom/android/server/display/SubLcdController;

    invoke-virtual {v2, v1}, Lcom/android/server/display/SubLcdController;->setSubDisplayPowerState(Z)Z
    :try_end_f
    .catchall {:try_start_a .. :try_end_f} :catchall_10

    .line 209
    goto :goto_16

    .line 207
    :catchall_10
    move-exception v1

    .line 208
    const-string v2, "initial power-on failed"

    invoke-static {v0, v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 210
    :goto_16
    iget-object v1, p0, Lcom/android/server/display/CoverWindowRenderer;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/server/display/CoverWindowRenderer;->mTick:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 211
    const-string v1, "cover window renderer started"

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    return-void
.end method

.method public stop()V
    .registers 3

    .line 215
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mRunning:Z

    .line 216
    iget-object v0, p0, Lcom/android/server/display/CoverWindowRenderer;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/server/display/CoverWindowRenderer;->mTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 217
    return-void
.end method
