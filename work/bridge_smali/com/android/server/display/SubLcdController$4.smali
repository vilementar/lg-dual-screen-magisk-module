.class Lcom/android/server/display/SubLcdController$4;
.super Ljava/lang/Object;
.source "SubLcdController.java"

# interfaces
.implements Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getSubDisplayPowerStateCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/display/SubLcdController;->getSubDisplayPowerState()I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/display/SubLcdController;

.field final synthetic val$subDisplayStatus:Landroid/util/MutableInt;


# direct methods
.method constructor <init>(Lcom/android/server/display/SubLcdController;Landroid/util/MutableInt;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 253
    iput-object p1, p0, Lcom/android/server/display/SubLcdController$4;->this$0:Lcom/android/server/display/SubLcdController;

    iput-object p2, p0, Lcom/android/server/display/SubLcdController$4;->val$subDisplayStatus:Landroid/util/MutableInt;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onValues(II)V
    .registers 5

    .line 256
    if-nez p1, :cond_7

    .line 257
    iget-object p1, p0, Lcom/android/server/display/SubLcdController$4;->val$subDisplayStatus:Landroid/util/MutableInt;

    iput p2, p1, Landroid/util/MutableInt;->value:I

    goto :goto_21

    .line 259
    :cond_7
    invoke-static {}, Lcom/android/server/display/SubLcdController;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error occured in getSubDisplayStateImpl : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 261
    :goto_21
    return-void
.end method
