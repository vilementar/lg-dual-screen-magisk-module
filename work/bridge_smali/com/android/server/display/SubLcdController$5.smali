.class Lcom/android/server/display/SubLcdController$5;
.super Ljava/lang/Object;
.source "SubLcdController.java"

# interfaces
.implements Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getSubDisplayInfoCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/display/SubLcdController;->getSubDisplayInfo(Lcom/lge/display/SubDisplayInfo;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/display/SubLcdController;

.field final synthetic val$bSuccess:Landroid/util/MutableBoolean;

.field final synthetic val$outInfo:Lcom/lge/display/SubDisplayInfo;


# direct methods
.method constructor <init>(Lcom/android/server/display/SubLcdController;Lcom/lge/display/SubDisplayInfo;Landroid/util/MutableBoolean;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 302
    iput-object p1, p0, Lcom/android/server/display/SubLcdController$5;->this$0:Lcom/android/server/display/SubLcdController;

    iput-object p2, p0, Lcom/android/server/display/SubLcdController$5;->val$outInfo:Lcom/lge/display/SubDisplayInfo;

    iput-object p3, p0, Lcom/android/server/display/SubLcdController$5;->val$bSuccess:Landroid/util/MutableBoolean;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onValues(ILvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;)V
    .registers 4

    .line 305
    if-nez p1, :cond_19

    .line 306
    iget-object p1, p0, Lcom/android/server/display/SubLcdController$5;->val$outInfo:Lcom/lge/display/SubDisplayInfo;

    iget-short v0, p2, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;->width:S

    iput v0, p1, Lcom/lge/display/SubDisplayInfo;->mWidth:I

    .line 307
    iget-object p1, p0, Lcom/android/server/display/SubLcdController$5;->val$outInfo:Lcom/lge/display/SubDisplayInfo;

    iget-short v0, p2, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;->height:S

    iput v0, p1, Lcom/lge/display/SubDisplayInfo;->mHeight:I

    .line 308
    iget-object p1, p0, Lcom/android/server/display/SubLcdController$5;->val$outInfo:Lcom/lge/display/SubDisplayInfo;

    iget-byte p2, p2, Lvendor/lge/hardware/dualscreen/V1_0/SubScreenInfo;->format:B

    iput p2, p1, Lcom/lge/display/SubDisplayInfo;->mFormat:I

    .line 309
    iget-object p1, p0, Lcom/android/server/display/SubLcdController$5;->val$bSuccess:Landroid/util/MutableBoolean;

    const/4 p2, 0x1

    iput-boolean p2, p1, Landroid/util/MutableBoolean;->value:Z

    .line 311
    :cond_19
    return-void
.end method
