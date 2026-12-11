.class Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub$10;
.super Ljava/lang/Object;
.source "IDualScreen.java"

# interfaces
.implements Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getSubDisplayPowerStateCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;->onTransact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;

.field final synthetic val$_hidl_reply:Landroid/os/HwParcel;


# direct methods
.method constructor <init>(Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;Landroid/os/HwParcel;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1316
    iput-object p1, p0, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub$10;->this$0:Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub;

    iput-object p2, p0, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub$10;->val$_hidl_reply:Landroid/os/HwParcel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onValues(II)V
    .registers 5

    .line 1319
    iget-object v0, p0, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub$10;->val$_hidl_reply:Landroid/os/HwParcel;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1320
    iget-object v0, p0, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub$10;->val$_hidl_reply:Landroid/os/HwParcel;

    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1321
    iget-object p1, p0, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub$10;->val$_hidl_reply:Landroid/os/HwParcel;

    invoke-virtual {p1, p2}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1322
    iget-object p1, p0, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$Stub$10;->val$_hidl_reply:Landroid/os/HwParcel;

    invoke-virtual {p1}, Landroid/os/HwParcel;->send()V

    .line 1323
    return-void
.end method
