.class Lcom/android/server/display/Ds2TouchSync$3;
.super Ljava/lang/Object;
.source "Ds2TouchSync.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/display/Ds2TouchSync;->isProximityNear(Landroid/content/Context;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$got:[Z

.field final synthetic val$lock:Ljava/lang/Object;

.field final synthetic val$maxRange:F

.field final synthetic val$near:[Z


# direct methods
.method constructor <init>(Ljava/lang/Object;[ZF[Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 371
    iput-object p1, p0, Lcom/android/server/display/Ds2TouchSync$3;->val$lock:Ljava/lang/Object;

    iput-object p2, p0, Lcom/android/server/display/Ds2TouchSync$3;->val$near:[Z

    iput p3, p0, Lcom/android/server/display/Ds2TouchSync$3;->val$maxRange:F

    iput-object p4, p0, Lcom/android/server/display/Ds2TouchSync$3;->val$got:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .registers 3

    .line 382
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .registers 6

    .line 374
    if-eqz p1, :cond_2f

    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    if-eqz v0, :cond_2f

    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    array-length v0, v0

    if-lez v0, :cond_2f

    .line 375
    iget-object v0, p0, Lcom/android/server/display/Ds2TouchSync$3;->val$lock:Ljava/lang/Object;

    monitor-enter v0

    .line 376
    :try_start_e
    iget-object v1, p0, Lcom/android/server/display/Ds2TouchSync$3;->val$near:[Z

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v2, 0x0

    aget p1, p1, v2

    iget v3, p0, Lcom/android/server/display/Ds2TouchSync$3;->val$maxRange:F

    cmpg-float p1, p1, v3

    const/4 v3, 0x1

    if-gez p1, :cond_1e

    move p1, v3

    goto :goto_1f

    :cond_1e
    move p1, v2

    :goto_1f
    aput-boolean p1, v1, v2

    .line 377
    iget-object p1, p0, Lcom/android/server/display/Ds2TouchSync$3;->val$got:[Z

    aput-boolean v3, p1, v2

    .line 378
    iget-object p1, p0, Lcom/android/server/display/Ds2TouchSync$3;->val$lock:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->notifyAll()V

    .line 379
    monitor-exit v0

    goto :goto_2f

    :catchall_2c
    move-exception p1

    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_e .. :try_end_2e} :catchall_2c

    throw p1

    .line 381
    :cond_2f
    :goto_2f
    return-void
.end method
