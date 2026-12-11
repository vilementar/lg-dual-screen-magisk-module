.class public final synthetic Landroid/hidl/base/V1_0/IBase$-CC;
.super Ljava/lang/Object;
.source "IBase.java"


# direct methods
.method public static asInterface(Landroid/os/IHwBinder;)Landroid/hidl/base/V1_0/IBase;
    .registers 7

    .line 43
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 44
    return-object v0

    .line 46
    :cond_4
    const-string v1, "android.hidl.base@1.0::IBase"

    invoke-interface {p0, v1}, Landroid/os/IHwBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IHwInterface;

    move-result-object v2

    .line 47
    if-eqz v2, :cond_13

    instance-of v3, v2, Landroid/hidl/base/V1_0/IBase;

    if-eqz v3, :cond_13

    .line 48
    check-cast v2, Landroid/hidl/base/V1_0/IBase;

    return-object v2

    .line 50
    :cond_13
    new-instance v2, Landroid/hidl/base/V1_0/IBase$Proxy;

    invoke-direct {v2, p0}, Landroid/hidl/base/V1_0/IBase$Proxy;-><init>(Landroid/os/IHwBinder;)V

    .line 52
    :try_start_18
    invoke-virtual {v2}, Landroid/hidl/base/V1_0/IBase$Proxy;->interfaceChain()Ljava/util/ArrayList;

    move-result-object p0

    .line 53
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 54
    const/4 v4, 0x0

    .line 55
    :goto_21
    if-ge v4, v3, :cond_33

    .line 56
    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 57
    add-int/lit8 v4, v4, 0x1

    .line 58
    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_2f} :catch_34

    if-eqz v5, :cond_32

    .line 59
    return-object v2

    .line 61
    :cond_32
    goto :goto_21

    .line 63
    :cond_33
    goto :goto_35

    .line 62
    :catch_34
    move-exception p0

    .line 64
    :goto_35
    return-object v0
.end method

.method public static castFrom(Landroid/os/IHwInterface;)Landroid/hidl/base/V1_0/IBase;
    .registers 1

    .line 68
    if-nez p0, :cond_4

    .line 69
    const/4 p0, 0x0

    return-object p0

    .line 71
    :cond_4
    invoke-interface {p0}, Landroid/os/IHwInterface;->asBinder()Landroid/os/IHwBinder;

    move-result-object p0

    invoke-static {p0}, Landroid/hidl/base/V1_0/IBase$-CC;->asInterface(Landroid/os/IHwBinder;)Landroid/hidl/base/V1_0/IBase;

    move-result-object p0

    return-object p0
.end method

.method public static getService()Landroid/hidl/base/V1_0/IBase;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 89
    const-string v0, "default"

    invoke-static {v0}, Landroid/hidl/base/V1_0/IBase$-CC;->getService(Ljava/lang/String;)Landroid/hidl/base/V1_0/IBase;

    move-result-object v0

    return-object v0
.end method

.method public static getService(Ljava/lang/String;)Landroid/hidl/base/V1_0/IBase;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 84
    const-string v0, "android.hidl.base@1.0::IBase"

    invoke-static {v0, p0}, Landroid/os/HwBinder;->getService(Ljava/lang/String;Ljava/lang/String;)Landroid/os/IHwBinder;

    move-result-object p0

    invoke-static {p0}, Landroid/hidl/base/V1_0/IBase$-CC;->asInterface(Landroid/os/IHwBinder;)Landroid/hidl/base/V1_0/IBase;

    move-result-object p0

    return-object p0
.end method

.method public static getService(Ljava/lang/String;Z)Landroid/hidl/base/V1_0/IBase;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 75
    const-string v0, "android.hidl.base@1.0::IBase"

    invoke-static {v0, p0, p1}, Landroid/os/HwBinder;->getService(Ljava/lang/String;Ljava/lang/String;Z)Landroid/os/IHwBinder;

    move-result-object p0

    invoke-static {p0}, Landroid/hidl/base/V1_0/IBase$-CC;->asInterface(Landroid/os/IHwBinder;)Landroid/hidl/base/V1_0/IBase;

    move-result-object p0

    return-object p0
.end method

.method public static getService(Z)Landroid/hidl/base/V1_0/IBase;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 79
    const-string v0, "default"

    invoke-static {v0, p0}, Landroid/hidl/base/V1_0/IBase$-CC;->getService(Ljava/lang/String;Z)Landroid/hidl/base/V1_0/IBase;

    move-result-object p0

    return-object p0
.end method
