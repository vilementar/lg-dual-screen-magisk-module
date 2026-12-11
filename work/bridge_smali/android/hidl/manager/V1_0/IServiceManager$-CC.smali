.class public final synthetic Landroid/hidl/manager/V1_0/IServiceManager$-CC;
.super Ljava/lang/Object;
.source "IServiceManager.java"


# direct methods
.method public static asInterface(Landroid/os/IHwBinder;)Landroid/hidl/manager/V1_0/IServiceManager;
    .registers 7

    .line 71
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 72
    return-object v0

    .line 74
    :cond_4
    const-string v1, "android.hidl.manager@1.0::IServiceManager"

    invoke-interface {p0, v1}, Landroid/os/IHwBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IHwInterface;

    move-result-object v2

    .line 75
    if-eqz v2, :cond_13

    instance-of v3, v2, Landroid/hidl/manager/V1_0/IServiceManager;

    if-eqz v3, :cond_13

    .line 76
    check-cast v2, Landroid/hidl/manager/V1_0/IServiceManager;

    return-object v2

    .line 78
    :cond_13
    new-instance v2, Landroid/hidl/manager/V1_0/IServiceManager$Proxy;

    invoke-direct {v2, p0}, Landroid/hidl/manager/V1_0/IServiceManager$Proxy;-><init>(Landroid/os/IHwBinder;)V

    .line 80
    :try_start_18
    invoke-virtual {v2}, Landroid/hidl/manager/V1_0/IServiceManager$Proxy;->interfaceChain()Ljava/util/ArrayList;

    move-result-object p0

    .line 81
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 82
    const/4 v4, 0x0

    .line 83
    :goto_21
    if-ge v4, v3, :cond_33

    .line 84
    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 85
    add-int/lit8 v4, v4, 0x1

    .line 86
    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_2f} :catch_34

    if-eqz v5, :cond_32

    .line 87
    return-object v2

    .line 89
    :cond_32
    goto :goto_21

    .line 91
    :cond_33
    goto :goto_35

    .line 90
    :catch_34
    move-exception p0

    .line 92
    :goto_35
    return-object v0
.end method

.method public static castFrom(Landroid/os/IHwInterface;)Landroid/hidl/manager/V1_0/IServiceManager;
    .registers 1

    .line 96
    if-nez p0, :cond_4

    .line 97
    const/4 p0, 0x0

    return-object p0

    .line 99
    :cond_4
    invoke-interface {p0}, Landroid/os/IHwInterface;->asBinder()Landroid/os/IHwBinder;

    move-result-object p0

    invoke-static {p0}, Landroid/hidl/manager/V1_0/IServiceManager$-CC;->asInterface(Landroid/os/IHwBinder;)Landroid/hidl/manager/V1_0/IServiceManager;

    move-result-object p0

    return-object p0
.end method

.method public static getService()Landroid/hidl/manager/V1_0/IServiceManager;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 117
    const-string v0, "default"

    invoke-static {v0}, Landroid/hidl/manager/V1_0/IServiceManager$-CC;->getService(Ljava/lang/String;)Landroid/hidl/manager/V1_0/IServiceManager;

    move-result-object v0

    return-object v0
.end method

.method public static getService(Ljava/lang/String;)Landroid/hidl/manager/V1_0/IServiceManager;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 112
    const-string v0, "android.hidl.manager@1.0::IServiceManager"

    invoke-static {v0, p0}, Landroid/os/HwBinder;->getService(Ljava/lang/String;Ljava/lang/String;)Landroid/os/IHwBinder;

    move-result-object p0

    invoke-static {p0}, Landroid/hidl/manager/V1_0/IServiceManager$-CC;->asInterface(Landroid/os/IHwBinder;)Landroid/hidl/manager/V1_0/IServiceManager;

    move-result-object p0

    return-object p0
.end method

.method public static getService(Ljava/lang/String;Z)Landroid/hidl/manager/V1_0/IServiceManager;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 103
    const-string v0, "android.hidl.manager@1.0::IServiceManager"

    invoke-static {v0, p0, p1}, Landroid/os/HwBinder;->getService(Ljava/lang/String;Ljava/lang/String;Z)Landroid/os/IHwBinder;

    move-result-object p0

    invoke-static {p0}, Landroid/hidl/manager/V1_0/IServiceManager$-CC;->asInterface(Landroid/os/IHwBinder;)Landroid/hidl/manager/V1_0/IServiceManager;

    move-result-object p0

    return-object p0
.end method

.method public static getService(Z)Landroid/hidl/manager/V1_0/IServiceManager;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 107
    const-string v0, "default"

    invoke-static {v0, p0}, Landroid/hidl/manager/V1_0/IServiceManager$-CC;->getService(Ljava/lang/String;Z)Landroid/hidl/manager/V1_0/IServiceManager;

    move-result-object p0

    return-object p0
.end method
