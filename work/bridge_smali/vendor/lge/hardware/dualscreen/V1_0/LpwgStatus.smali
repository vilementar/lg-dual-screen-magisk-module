.class public final Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;
.super Ljava/lang/Object;
.source "LpwgStatus.java"


# instance fields
.field public lpwgMode:I

.field public screenStatus:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    const/4 v0, 0x0

    iput v0, p0, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;->lpwgMode:I

    .line 12
    iput v0, p0, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;->screenStatus:I

    return-void
.end method

.method public static final readVectorFromParcel(Landroid/os/HwParcel;)Ljava/util/ArrayList;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/HwParcel;",
            ")",
            "Ljava/util/ArrayList<",
            "Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;",
            ">;"
        }
    .end annotation

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 43
    const-wide/16 v1, 0x10

    invoke-virtual {p0, v1, v2}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v1

    .line 44
    const-wide/16 v2, 0x8

    invoke-virtual {v1, v2, v3}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v2

    .line 45
    mul-int/lit8 v3, v2, 0x8

    int-to-long v5, v3

    invoke-virtual {v1}, Landroid/os/HwBlob;->handle()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    const/4 v11, 0x1

    move-object v4, p0

    invoke-virtual/range {v4 .. v11}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object p0

    .line 46
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 47
    const/4 v1, 0x0

    :goto_24
    if-ge v1, v2, :cond_37

    .line 48
    new-instance v3, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;

    invoke-direct {v3}, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;-><init>()V

    .line 49
    mul-int/lit8 v5, v1, 0x8

    int-to-long v5, v5

    invoke-virtual {v3, v4, p0, v5, v6}, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    .line 50
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 47
    add-int/lit8 v1, v1, 0x1

    goto :goto_24

    .line 52
    :cond_37
    return-object v0
.end method

.method public static final writeVectorToParcel(Landroid/os/HwParcel;Ljava/util/ArrayList;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/HwParcel;",
            "Ljava/util/ArrayList<",
            "Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;",
            ">;)V"
        }
    .end annotation

    .line 67
    new-instance v0, Landroid/os/HwBlob;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Landroid/os/HwBlob;-><init>(I)V

    .line 68
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 69
    const-wide/16 v2, 0x8

    invoke-virtual {v0, v2, v3, v1}, Landroid/os/HwBlob;->putInt32(JI)V

    .line 70
    const-wide/16 v2, 0xc

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 71
    new-instance v2, Landroid/os/HwBlob;

    mul-int/lit8 v3, v1, 0x8

    invoke-direct {v2, v3}, Landroid/os/HwBlob;-><init>(I)V

    .line 72
    nop

    :goto_1e
    if-ge v4, v1, :cond_2f

    .line 73
    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;

    mul-int/lit8 v5, v4, 0x8

    int-to-long v5, v5

    invoke-virtual {v3, v2, v5, v6}, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    .line 72
    add-int/lit8 v4, v4, 0x1

    goto :goto_1e

    .line 75
    :cond_2f
    const-wide/16 v3, 0x0

    invoke-virtual {v0, v3, v4, v2}, Landroid/os/HwBlob;->putBlob(JLandroid/os/HwBlob;)V

    .line 76
    invoke-virtual {p0, v0}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    .line 77
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    .line 15
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    .line 16
    return v0

    .line 18
    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_20

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;

    if-eq v2, v3, :cond_10

    goto :goto_20

    .line 21
    :cond_10
    check-cast p1, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;

    .line 22
    iget v2, p0, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;->lpwgMode:I

    iget v3, p1, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;->lpwgMode:I

    if-ne v2, v3, :cond_1f

    iget v2, p0, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;->screenStatus:I

    iget p1, p1, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;->screenStatus:I

    if-ne v2, p1, :cond_1f

    .line 23
    return v0

    .line 25
    :cond_1f
    return v1

    .line 19
    :cond_20
    :goto_20
    return v1
.end method

.method public final hashCode()I
    .registers 5

    .line 29
    iget v0, p0, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;->lpwgMode:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;->screenStatus:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 7

    .line 56
    const-wide/16 v0, 0x0

    add-long/2addr v0, p3

    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;->lpwgMode:I

    .line 57
    const-wide/16 v0, 0x4

    add-long/2addr p3, v0

    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;->screenStatus:I

    .line 58
    return-void
.end method

.method public final readFromParcel(Landroid/os/HwParcel;)V
    .registers 5

    .line 37
    const-wide/16 v0, 0x8

    invoke-virtual {p1, v0, v1}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v0

    .line 38
    const-wide/16 v1, 0x0

    invoke-virtual {p0, p1, v0, v1, v2}, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    .line 39
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 5

    .line 33
    iget v0, p0, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;->lpwgMode:I

    invoke-static {v0}, Lvendor/lge/hardware/dualscreen/V1_0/LpwgMode;->toString(I)Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;->screenStatus:I

    invoke-static {v1}, Lvendor/lge/hardware/dualscreen/V1_0/ScreenStatus;->toString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "{.lpwgMode = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", .screenStatus = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final writeEmbeddedToBlob(Landroid/os/HwBlob;J)V
    .registers 7

    .line 80
    const-wide/16 v0, 0x0

    add-long/2addr v0, p2

    iget v2, p0, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;->lpwgMode:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    .line 81
    const-wide/16 v0, 0x4

    add-long/2addr p2, v0

    iget v0, p0, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;->screenStatus:I

    invoke-virtual {p1, p2, p3, v0}, Landroid/os/HwBlob;->putInt32(JI)V

    .line 82
    return-void
.end method

.method public final writeToParcel(Landroid/os/HwParcel;)V
    .registers 5

    .line 61
    new-instance v0, Landroid/os/HwBlob;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Landroid/os/HwBlob;-><init>(I)V

    .line 62
    const-wide/16 v1, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lvendor/lge/hardware/dualscreen/V1_0/LpwgStatus;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    .line 63
    invoke-virtual {p1, v0}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    .line 64
    return-void
.end method
