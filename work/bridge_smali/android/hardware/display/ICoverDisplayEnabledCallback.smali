.class public interface abstract Landroid/hardware/display/ICoverDisplayEnabledCallback;
.super Ljava/lang/Object;
.source "ICoverDisplayEnabledCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/hardware/display/ICoverDisplayEnabledCallback$Stub;,
        Landroid/hardware/display/ICoverDisplayEnabledCallback$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "android.hardware.display.ICoverDisplayEnabledCallback"

.field public static final MAX_BRIGHTNESS_ID_BATTERY_LEVEL:I = 0x1

.field public static final STATE_DISABLED:I = 0x2

.field public static final STATE_ENABLED:I = 0x3

.field public static final STATE_UNMOUNT:I = 0x1


# virtual methods
.method public abstract onCoverDisplayEnabledChangedCallback(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
