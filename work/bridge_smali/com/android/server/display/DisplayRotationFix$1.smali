.class Lcom/android/server/display/DisplayRotationFix$1;
.super Ljava/lang/Object;
.source "DisplayRotationFix.java"

# interfaces
.implements Landroid/hardware/display/DisplayManager$DisplayListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/display/DisplayRotationFix;->watch(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 68
    iput-object p1, p0, Lcom/android/server/display/DisplayRotationFix$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDisplayAdded(I)V
    .registers 2

    .line 69
    iget-object p1, p0, Lcom/android/server/display/DisplayRotationFix$1;->val$context:Landroid/content/Context;

    invoke-static {p1}, Lcom/android/server/display/DisplayRotationFix;->-$$Nest$smapplyToDs2(Landroid/content/Context;)V

    return-void
.end method

.method public onDisplayChanged(I)V
    .registers 2

    .line 70
    iget-object p1, p0, Lcom/android/server/display/DisplayRotationFix$1;->val$context:Landroid/content/Context;

    invoke-static {p1}, Lcom/android/server/display/DisplayRotationFix;->-$$Nest$smapplyToDs2(Landroid/content/Context;)V

    return-void
.end method

.method public onDisplayRemoved(I)V
    .registers 2

    .line 71
    return-void
.end method
