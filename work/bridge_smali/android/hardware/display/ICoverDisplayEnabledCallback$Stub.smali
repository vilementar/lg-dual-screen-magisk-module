.class public abstract Landroid/hardware/display/ICoverDisplayEnabledCallback$Stub;
.super Landroid/os/Binder;
.source "ICoverDisplayEnabledCallback.java"

# interfaces
.implements Landroid/hardware/display/ICoverDisplayEnabledCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/hardware/display/ICoverDisplayEnabledCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/hardware/display/ICoverDisplayEnabledCallback$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_onCoverDisplayEnabledChangedCallback:I = 0x1


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 33
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 34
    const-string v0, "android.hardware.display.ICoverDisplayEnabledCallback"

    invoke-virtual {p0, p0, v0}, Landroid/hardware/display/ICoverDisplayEnabledCallback$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 35
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/hardware/display/ICoverDisplayEnabledCallback;
    .registers 3

    .line 38
    if-nez p0, :cond_4

    .line 39
    const/4 p0, 0x0

    return-object p0

    .line 41
    :cond_4
    const-string v0, "android.hardware.display.ICoverDisplayEnabledCallback"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 42
    if-eqz v0, :cond_13

    instance-of v1, v0, Landroid/hardware/display/ICoverDisplayEnabledCallback;

    if-eqz v1, :cond_13

    .line 43
    check-cast v0, Landroid/hardware/display/ICoverDisplayEnabledCallback;

    return-object v0

    .line 45
    :cond_13
    new-instance v0, Landroid/hardware/display/ICoverDisplayEnabledCallback$Stub$Proxy;

    invoke-direct {v0, p0}, Landroid/hardware/display/ICoverDisplayEnabledCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultTransactionName(I)Ljava/lang/String;
    .registers 1

    .line 54
    packed-switch p0, :pswitch_data_8

    .line 58
    const/4 p0, 0x0

    return-object p0

    .line 56
    :pswitch_5
    const-string p0, "onCoverDisplayEnabledChangedCallback"

    return-object p0

    :pswitch_data_8
    .packed-switch 0x1
        :pswitch_5
    .end packed-switch
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 50
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 65
    const-string v0, "android.hardware.display.ICoverDisplayEnabledCallback"

    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 66
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 68
    :cond_d
    packed-switch p1, :pswitch_data_28

    .line 73
    packed-switch p1, :pswitch_data_2e

    .line 80
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 70
    :pswitch_18
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 71
    return v1

    .line 75
    :pswitch_1c
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 76
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 77
    invoke-virtual {p0, p1}, Landroid/hardware/display/ICoverDisplayEnabledCallback$Stub;->onCoverDisplayEnabledChangedCallback(I)V

    .line 78
    return v1

    nop

    :pswitch_data_28
    .packed-switch 0x5f4e5446
        :pswitch_18
    .end packed-switch

    :pswitch_data_2e
    .packed-switch 0x1
        :pswitch_1c
    .end packed-switch
.end method
