.class public final Landroid/hidl/manager/V1_0/IServiceManager$Transport;
.super Ljava/lang/Object;
.source "IServiceManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/hidl/manager/V1_0/IServiceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Transport"
.end annotation


# static fields
.field public static final EMPTY:B = 0x0t

.field public static final HWBINDER:B = 0x1t

.field public static final PASSTHROUGH:B = 0x2t


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final dumpBitfield(B)Ljava/lang/String;
    .registers 5

    .line 140
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 141
    const-string v1, "EMPTY"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 142
    and-int/lit8 v1, p0, 0x1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_15

    .line 143
    const-string v1, "HWBINDER"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 144
    goto :goto_16

    .line 146
    :cond_15
    const/4 v2, 0x0

    .line 148
    :goto_16
    and-int/lit8 v1, p0, 0x2

    const/4 v3, 0x2

    if-ne v1, v3, :cond_23

    .line 149
    const-string v1, "PASSTHROUGH"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 150
    or-int/lit8 v1, v2, 0x2

    int-to-byte v2, v1

    .line 152
    :cond_23
    if-eq p0, v2, :cond_47

    .line 153
    xor-int/lit8 v1, v2, -0x1

    and-int/2addr p0, v1

    int-to-byte p0, p0

    invoke-static {p0}, Landroid/hidl/manager/V1_0/IServiceManager$Transport$$ExternalSyntheticBackport0;->m(B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 155
    :cond_47
    const-string p0, " | "

    invoke-static {p0, v0}, Landroid/hidl/base/V1_0/DebugInfo$Architecture$$ExternalSyntheticBackport0;->m(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final toString(B)Ljava/lang/String;
    .registers 3

    .line 126
    if-nez p0, :cond_5

    .line 127
    const-string p0, "EMPTY"

    return-object p0

    .line 129
    :cond_5
    const/4 v0, 0x1

    if-ne p0, v0, :cond_b

    .line 130
    const-string p0, "HWBINDER"

    return-object p0

    .line 132
    :cond_b
    const/4 v0, 0x2

    if-ne p0, v0, :cond_11

    .line 133
    const-string p0, "PASSTHROUGH"

    return-object p0

    .line 135
    :cond_11
    invoke-static {p0}, Landroid/hidl/manager/V1_0/IServiceManager$Transport$$ExternalSyntheticBackport0;->m(B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
