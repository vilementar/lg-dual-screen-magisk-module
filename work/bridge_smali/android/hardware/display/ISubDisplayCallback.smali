.class public interface abstract Landroid/hardware/display/ISubDisplayCallback;
.super Ljava/lang/Object;
.source "ISubDisplayCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/hardware/display/ISubDisplayCallback$Stub;,
        Landroid/hardware/display/ISubDisplayCallback$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "android.hardware.display.ISubDisplayCallback"

.field public static final SUB_SCREEN_INIT:I = 0x1

.field public static final SUB_SCREEN_NO_INIT:I = 0x0

.field public static final SUB_SCREEN_OFF:I = 0x2

.field public static final SUB_SCREEN_ON:I = 0x3


# virtual methods
.method public abstract onSubDisplayCallback(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
