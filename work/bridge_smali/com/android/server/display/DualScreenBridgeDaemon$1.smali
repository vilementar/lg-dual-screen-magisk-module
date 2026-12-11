.class Lcom/android/server/display/DualScreenBridgeDaemon$1;
.super Ljava/lang/Object;
.source "DualScreenBridgeDaemon.java"

# interfaces
.implements Lcom/android/server/display/CoverDisplayPowerBridge$CoverStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/display/DualScreenBridgeDaemon;->main([Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$renderer:Lcom/android/server/display/CoverWindowRenderer;

.field final synthetic val$systemContext:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/android/server/display/CoverWindowRenderer;Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 78
    iput-object p1, p0, Lcom/android/server/display/DualScreenBridgeDaemon$1;->val$renderer:Lcom/android/server/display/CoverWindowRenderer;

    iput-object p2, p0, Lcom/android/server/display/DualScreenBridgeDaemon$1;->val$systemContext:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCoverClosedChanged(Z)V
    .registers 3

    .line 81
    iget-object v0, p0, Lcom/android/server/display/DualScreenBridgeDaemon$1;->val$renderer:Lcom/android/server/display/CoverWindowRenderer;

    invoke-virtual {v0, p1}, Lcom/android/server/display/CoverWindowRenderer;->setCoverClosed(Z)V

    .line 82
    if-eqz p1, :cond_d

    .line 83
    iget-object p1, p0, Lcom/android/server/display/DualScreenBridgeDaemon$1;->val$systemContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/android/server/display/Ds2PanelPower;->powerOff(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/android/server/display/Ds2TouchSync;->sleepMainOnHingeClose(Landroid/content/Context;)V

    goto :goto_12

    .line 85
    :cond_d
    iget-object p1, p0, Lcom/android/server/display/DualScreenBridgeDaemon$1;->val$systemContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/android/server/display/Ds2PanelPower;->powerOn(Landroid/content/Context;)V

    .line 87
    :goto_12
    return-void
.end method
