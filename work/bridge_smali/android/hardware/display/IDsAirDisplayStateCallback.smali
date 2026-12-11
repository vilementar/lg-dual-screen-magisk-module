.class public interface abstract Landroid/hardware/display/IDsAirDisplayStateCallback;
.super Ljava/lang/Object;
.source "IDsAirDisplayStateCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/hardware/display/IDsAirDisplayStateCallback$Stub;,
        Landroid/hardware/display/IDsAirDisplayStateCallback$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "android.hardware.display.IDsAirDisplayStateCallback"


# virtual methods
.method public abstract onDsAirDisplayStateChangedCallback(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
