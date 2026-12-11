.class public final Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;
.super Ljava/lang/Object;
.source "DualScreenStatus.java"


# instance fields
.field public br_lvl:I

.field public br_offset:I

.field public br_offset_bypass:Z

.field public br_offset_update:Z

.field public is_ds2_connected:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    const/4 v0, 0x0

    iput-boolean v0, p0, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->is_ds2_connected:Z

    .line 12
    iput v0, p0, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->br_offset:I

    .line 13
    iput-boolean v0, p0, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->br_offset_update:Z

    .line 14
    iput-boolean v0, p0, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->br_offset_bypass:Z

    .line 15
    iput v0, p0, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->br_lvl:I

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
            "Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;",
            ">;"
        }
    .end annotation

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 46
    const-wide/16 v1, 0x10

    invoke-virtual {p0, v1, v2}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v1

    .line 47
    const-wide/16 v2, 0x8

    invoke-virtual {v1, v2, v3}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v2

    .line 48
    mul-int/lit8 v3, v2, 0x10

    int-to-long v5, v3

    invoke-virtual {v1}, Landroid/os/HwBlob;->handle()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    const/4 v11, 0x1

    move-object v4, p0

    invoke-virtual/range {v4 .. v11}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object p0

    .line 49
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 50
    const/4 v1, 0x0

    :goto_24
    if-ge v1, v2, :cond_37

    .line 51
    new-instance v3, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;

    invoke-direct {v3}, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;-><init>()V

    .line 52
    mul-int/lit8 v5, v1, 0x10

    int-to-long v5, v5

    invoke-virtual {v3, v4, p0, v5, v6}, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    .line 53
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 50
    add-int/lit8 v1, v1, 0x1

    goto :goto_24

    .line 55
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
            "Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;",
            ">;)V"
        }
    .end annotation

    .line 73
    new-instance v0, Landroid/os/HwBlob;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Landroid/os/HwBlob;-><init>(I)V

    .line 74
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 75
    const-wide/16 v2, 0x8

    invoke-virtual {v0, v2, v3, v1}, Landroid/os/HwBlob;->putInt32(JI)V

    .line 76
    const-wide/16 v2, 0xc

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 77
    new-instance v2, Landroid/os/HwBlob;

    mul-int/lit8 v3, v1, 0x10

    invoke-direct {v2, v3}, Landroid/os/HwBlob;-><init>(I)V

    .line 78
    nop

    :goto_1e
    if-ge v4, v1, :cond_2f

    .line 79
    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;

    mul-int/lit8 v5, v4, 0x10

    int-to-long v5, v5

    invoke-virtual {v3, v2, v5, v6}, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    .line 78
    add-int/lit8 v4, v4, 0x1

    goto :goto_1e

    .line 81
    :cond_2f
    const-wide/16 v3, 0x0

    invoke-virtual {v0, v3, v4, v2}, Landroid/os/HwBlob;->putBlob(JLandroid/os/HwBlob;)V

    .line 82
    invoke-virtual {p0, v0}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    .line 83
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    .line 18
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    .line 19
    return v0

    .line 21
    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_32

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;

    if-eq v2, v3, :cond_10

    goto :goto_32

    .line 24
    :cond_10
    check-cast p1, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;

    .line 25
    iget-boolean v2, p0, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->is_ds2_connected:Z

    iget-boolean v3, p1, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->is_ds2_connected:Z

    if-ne v2, v3, :cond_31

    iget v2, p0, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->br_offset:I

    iget v3, p1, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->br_offset:I

    if-ne v2, v3, :cond_31

    iget-boolean v2, p0, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->br_offset_update:Z

    iget-boolean v3, p1, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->br_offset_update:Z

    if-ne v2, v3, :cond_31

    iget-boolean v2, p0, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->br_offset_bypass:Z

    iget-boolean v3, p1, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->br_offset_bypass:Z

    if-ne v2, v3, :cond_31

    iget v2, p0, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->br_lvl:I

    iget p1, p1, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->br_lvl:I

    if-ne v2, p1, :cond_31

    .line 26
    return v0

    .line 28
    :cond_31
    return v1

    .line 22
    :cond_32
    :goto_32
    return v1
.end method

.method public final hashCode()I
    .registers 8

    .line 32
    iget-boolean v0, p0, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->is_ds2_connected:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->br_offset:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-boolean v2, p0, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->br_offset_update:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v2}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-boolean v3, p0, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->br_offset_bypass:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v3}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v4, p0, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->br_lvl:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v4}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x5

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v0, v5, v6

    const/4 v0, 0x1

    aput-object v1, v5, v0

    const/4 v0, 0x2

    aput-object v2, v5, v0

    const/4 v0, 0x3

    aput-object v3, v5, v0

    const/4 v0, 0x4

    aput-object v4, v5, v0

    invoke-static {v5}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 7

    .line 59
    const-wide/16 v0, 0x0

    add-long/2addr v0, p3

    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getBool(J)Z

    move-result p1

    iput-boolean p1, p0, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->is_ds2_connected:Z

    .line 60
    const-wide/16 v0, 0x4

    add-long/2addr v0, p3

    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->br_offset:I

    .line 61
    const-wide/16 v0, 0x8

    add-long/2addr v0, p3

    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getBool(J)Z

    move-result p1

    iput-boolean p1, p0, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->br_offset_update:Z

    .line 62
    const-wide/16 v0, 0x9

    add-long/2addr v0, p3

    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getBool(J)Z

    move-result p1

    iput-boolean p1, p0, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->br_offset_bypass:Z

    .line 63
    const-wide/16 v0, 0xc

    add-long/2addr p3, v0

    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->br_lvl:I

    .line 64
    return-void
.end method

.method public final readFromParcel(Landroid/os/HwParcel;)V
    .registers 5

    .line 40
    const-wide/16 v0, 0x10

    invoke-virtual {p1, v0, v1}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v0

    .line 41
    const-wide/16 v1, 0x0

    invoke-virtual {p0, p1, v0, v1, v2}, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    .line 42
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 8

    .line 36
    iget-boolean v0, p0, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->is_ds2_connected:Z

    iget v1, p0, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->br_offset:I

    iget-boolean v2, p0, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->br_offset_update:Z

    iget-boolean v3, p0, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->br_offset_bypass:Z

    iget v4, p0, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->br_lvl:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "{.is_ds2_connected = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", .br_offset = "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", .br_offset_update = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", .br_offset_bypass = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", .br_lvl = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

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

    .line 86
    const-wide/16 v0, 0x0

    add-long/2addr v0, p2

    iget-boolean v2, p0, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->is_ds2_connected:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 87
    const-wide/16 v0, 0x4

    add-long/2addr v0, p2

    iget v2, p0, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->br_offset:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    .line 88
    const-wide/16 v0, 0x8

    add-long/2addr v0, p2

    iget-boolean v2, p0, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->br_offset_update:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 89
    const-wide/16 v0, 0x9

    add-long/2addr v0, p2

    iget-boolean v2, p0, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->br_offset_bypass:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 90
    const-wide/16 v0, 0xc

    add-long/2addr p2, v0

    iget v0, p0, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->br_lvl:I

    invoke-virtual {p1, p2, p3, v0}, Landroid/os/HwBlob;->putInt32(JI)V

    .line 91
    return-void
.end method

.method public final writeToParcel(Landroid/os/HwParcel;)V
    .registers 5

    .line 67
    new-instance v0, Landroid/os/HwBlob;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Landroid/os/HwBlob;-><init>(I)V

    .line 68
    const-wide/16 v1, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lvendor/lge/hardware/dualscreen/V1_0/DualScreenStatus;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    .line 69
    invoke-virtual {p1, v0}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    .line 70
    return-void
.end method
