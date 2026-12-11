.class Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub$1;
.super Ljava/lang/Object;
.source "IDualScreen.java"

# interfaces
.implements Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getFirmwareVersionCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;->onTransact(ILandroid/os/HwParcel;Landroid/os/HwParcel;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;

.field final synthetic val$_hidl_reply:Landroid/os/HwParcel;


# direct methods
.method constructor <init>(Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;Landroid/os/HwParcel;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1002
    iput-object p1, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub$1;->this$0:Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub;

    iput-object p2, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub$1;->val$_hidl_reply:Landroid/os/HwParcel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onValues(ILjava/lang/String;)V
    .registers 5

    .line 1005
    iget-object v0, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub$1;->val$_hidl_reply:Landroid/os/HwParcel;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/HwParcel;->writeStatus(I)V

    .line 1006
    iget-object v0, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub$1;->val$_hidl_reply:Landroid/os/HwParcel;

    invoke-virtual {v0, p1}, Landroid/os/HwParcel;->writeInt32(I)V

    .line 1007
    iget-object p1, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub$1;->val$_hidl_reply:Landroid/os/HwParcel;

    invoke-virtual {p1, p2}, Landroid/os/HwParcel;->writeString(Ljava/lang/String;)V

    .line 1008
    iget-object p1, p0, Lvendor/lge/hardware/dualscreen/V1_1/IDualScreen$Stub$1;->val$_hidl_reply:Landroid/os/HwParcel;

    invoke-virtual {p1}, Landroid/os/HwParcel;->send()V

    .line 1009
    return-void
.end method
