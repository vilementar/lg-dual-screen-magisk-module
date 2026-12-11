.class public final synthetic Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$-CC;
.super Ljava/lang/Object;
.source "IDualScreen.java"


# direct methods
.method public static asInterface(Landroid/os/IHwBinder;)Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;
    .registers 5

    .line 180
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 181
    return-object v0

    .line 183
    :cond_4
    const-string v1, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-interface {p0, v1}, Landroid/os/IHwBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IHwInterface;

    move-result-object v2

    .line 184
    if-eqz v2, :cond_13

    instance-of v3, v2, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

    if-eqz v3, :cond_13

    .line 185
    check-cast v2, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

    return-object v2

    .line 187
    :cond_13
    new-instance v2, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Proxy;

    invoke-direct {v2, p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Proxy;-><init>(Landroid/os/IHwBinder;)V

    .line 189
    :try_start_18
    invoke-interface {v2}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;->interfaceChain()Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_20
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_34

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 190
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_30
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_30} :catch_35

    if-eqz v3, :cond_33

    .line 191
    return-object v2

    .line 193
    :cond_33
    goto :goto_20

    .line 195
    :cond_34
    goto :goto_36

    .line 194
    :catch_35
    move-exception p0

    .line 196
    :goto_36
    return-object v0
.end method

.method public static castFrom(Landroid/os/IHwInterface;)Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;
    .registers 1

    .line 200
    if-nez p0, :cond_4

    .line 201
    const/4 p0, 0x0

    return-object p0

    .line 203
    :cond_4
    invoke-interface {p0}, Landroid/os/IHwInterface;->asBinder()Landroid/os/IHwBinder;

    move-result-object p0

    invoke-static {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$-CC;->asInterface(Landroid/os/IHwBinder;)Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

    move-result-object p0

    return-object p0
.end method

.method public static getService()Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 221
    const-string v0, "default"

    invoke-static {v0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$-CC;->getService(Ljava/lang/String;)Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

    move-result-object v0

    return-object v0
.end method

.method public static getService(Ljava/lang/String;)Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 216
    const-string v0, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-static {v0, p0}, Landroid/os/HwBinder;->getService(Ljava/lang/String;Ljava/lang/String;)Landroid/os/IHwBinder;

    move-result-object p0

    invoke-static {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$-CC;->asInterface(Landroid/os/IHwBinder;)Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

    move-result-object p0

    return-object p0
.end method

.method public static getService(Ljava/lang/String;Z)Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 207
    const-string v0, "vendor.lge.hardware.dualscreen@1.0::IDualScreen"

    invoke-static {v0, p0, p1}, Landroid/os/HwBinder;->getService(Ljava/lang/String;Ljava/lang/String;Z)Landroid/os/IHwBinder;

    move-result-object p0

    invoke-static {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$-CC;->asInterface(Landroid/os/IHwBinder;)Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

    move-result-object p0

    return-object p0
.end method

.method public static getService(Z)Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 211
    const-string v0, "default"

    invoke-static {v0, p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$-CC;->getService(Ljava/lang/String;Z)Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen;

    move-result-object p0

    return-object p0
.end method
