.class public interface abstract Landroid/hardware/display/IHBMCallback;
.super Ljava/lang/Object;
.source "IHBMCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/hardware/display/IHBMCallback$Stub;,
        Landroid/hardware/display/IHBMCallback$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "android.hardware.display.IHBMCallback"


# virtual methods
.method public abstract onHBMChangedCallback(Z)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
