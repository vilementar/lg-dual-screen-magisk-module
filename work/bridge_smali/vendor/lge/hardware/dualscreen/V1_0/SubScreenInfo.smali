.class public final Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;
.super Ljava/lang/Object;
.source "SubScreenInfo.java"


# instance fields
.field public format:B

.field public height:S

.field public width:S


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    const/4 v0, 0x0

    iput-short v0, p0, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;->width:S

    .line 12
    iput-short v0, p0, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;->height:S

    .line 13
    iput-byte v0, p0, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;->format:B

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
            "Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;",
            ">;"
        }
    .end annotation

    .line 43
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 44
    const-wide/16 v1, 0x10

    invoke-virtual {p0, v1, v2}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v1

    .line 45
    const-wide/16 v2, 0x8

    invoke-virtual {v1, v2, v3}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v2

    .line 46
    mul-int/lit8 v3, v2, 0x6

    int-to-long v5, v3

    invoke-virtual {v1}, Landroid/os/HwBlob;->handle()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    const/4 v11, 0x1

    move-object v4, p0

    invoke-virtual/range {v4 .. v11}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object p0

    .line 47
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 48
    const/4 v1, 0x0

    :goto_24
    if-ge v1, v2, :cond_37

    .line 49
    new-instance v3, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;

    invoke-direct {v3}, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;-><init>()V

    .line 50
    mul-int/lit8 v5, v1, 0x6

    int-to-long v5, v5

    invoke-virtual {v3, v4, p0, v5, v6}, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    .line 51
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 48
    add-int/lit8 v1, v1, 0x1

    goto :goto_24

    .line 53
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
            "Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;",
            ">;)V"
        }
    .end annotation

    .line 69
    new-instance v0, Landroid/os/HwBlob;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Landroid/os/HwBlob;-><init>(I)V

    .line 70
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 71
    const-wide/16 v2, 0x8

    invoke-virtual {v0, v2, v3, v1}, Landroid/os/HwBlob;->putInt32(JI)V

    .line 72
    const-wide/16 v2, 0xc

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 73
    new-instance v2, Landroid/os/HwBlob;

    mul-int/lit8 v3, v1, 0x6

    invoke-direct {v2, v3}, Landroid/os/HwBlob;-><init>(I)V

    .line 74
    nop

    :goto_1e
    if-ge v4, v1, :cond_2f

    .line 75
    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;

    mul-int/lit8 v5, v4, 0x6

    int-to-long v5, v5

    invoke-virtual {v3, v2, v5, v6}, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    .line 74
    add-int/lit8 v4, v4, 0x1

    goto :goto_1e

    .line 77
    :cond_2f
    const-wide/16 v3, 0x0

    invoke-virtual {v0, v3, v4, v2}, Landroid/os/HwBlob;->putBlob(JLandroid/os/HwBlob;)V

    .line 78
    invoke-virtual {p0, v0}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    .line 79
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    .line 16
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    .line 17
    return v0

    .line 19
    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_26

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;

    if-eq v2, v3, :cond_10

    goto :goto_26

    .line 22
    :cond_10
    check-cast p1, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;

    .line 23
    iget-short v2, p0, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;->width:S

    iget-short v3, p1, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;->width:S

    if-ne v2, v3, :cond_25

    iget-short v2, p0, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;->height:S

    iget-short v3, p1, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;->height:S

    if-ne v2, v3, :cond_25

    iget-byte v2, p0, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;->format:B

    iget-byte p1, p1, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;->format:B

    if-ne v2, p1, :cond_25

    .line 24
    return v0

    .line 26
    :cond_25
    return v1

    .line 20
    :cond_26
    :goto_26
    return v1
.end method

.method public final hashCode()I
    .registers 6

    .line 30
    iget-short v0, p0, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;->width:S

    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-short v1, p0, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;->height:S

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-byte v2, p0, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;->format:B

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-static {v2}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v1, v3, v0

    const/4 v0, 0x2

    aput-object v2, v3, v0

    invoke-static {v3}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 7

    .line 57
    const-wide/16 v0, 0x0

    add-long/2addr v0, p3

    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt16(J)S

    move-result p1

    iput-short p1, p0, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;->width:S

    .line 58
    const-wide/16 v0, 0x2

    add-long/2addr v0, p3

    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt16(J)S

    move-result p1

    iput-short p1, p0, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;->height:S

    .line 59
    const-wide/16 v0, 0x4

    add-long/2addr p3, v0

    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt8(J)B

    move-result p1

    iput-byte p1, p0, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;->format:B

    .line 60
    return-void
.end method

.method public final readFromParcel(Landroid/os/HwParcel;)V
    .registers 5

    .line 38
    const-wide/16 v0, 0x6

    invoke-virtual {p1, v0, v1}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v0

    .line 39
    const-wide/16 v1, 0x0

    invoke-virtual {p0, p1, v0, v1, v2}, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    .line 40
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 6

    .line 34
    iget-short v0, p0, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;->width:S

    iget-short v1, p0, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;->height:S

    iget-byte v2, p0, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;->format:B

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "{.width = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", .height = "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", .format = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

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

    .line 82
    const-wide/16 v0, 0x0

    add-long/2addr v0, p2

    iget-short v2, p0, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;->width:S

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt16(JS)V

    .line 83
    const-wide/16 v0, 0x2

    add-long/2addr v0, p2

    iget-short v2, p0, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;->height:S

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt16(JS)V

    .line 84
    const-wide/16 v0, 0x4

    add-long/2addr p2, v0

    iget-byte v0, p0, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;->format:B

    invoke-virtual {p1, p2, p3, v0}, Landroid/os/HwBlob;->putInt8(JB)V

    .line 85
    return-void
.end method

.method public final writeToParcel(Landroid/os/HwParcel;)V
    .registers 5

    .line 63
    new-instance v0, Landroid/os/HwBlob;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Landroid/os/HwBlob;-><init>(I)V

    .line 64
    const-wide/16 v1, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    .line 65
    invoke-virtual {p1, v0}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    .line 66
    return-void
.end method
