.class public final synthetic Lcom/android/server/display/CoverDisplayPowerBridge$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lvendor/lge/hardware/accessory/V1_0/IAccessory$getCoverDisplayCableStatusCallback;


# instance fields
.field public final synthetic f$0:[I


# direct methods
.method public synthetic constructor <init>([I)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/display/CoverDisplayPowerBridge$$ExternalSyntheticLambda0;->f$0:[I

    return-void
.end method


# virtual methods
.method public final onValues(II)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/display/CoverDisplayPowerBridge$$ExternalSyntheticLambda0;->f$0:[I

    invoke-static {v0, p1, p2}, Lcom/android/server/display/CoverDisplayPowerBridge;->lambda$getCoverDisplayCableStatus$0([III)V

    return-void
.end method
