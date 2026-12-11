.class Lcom/android/server/display/SubLcdController$6;
.super Ljava/lang/Object;
.source "SubLcdController.java"

# interfaces
.implements Ljava/util/function/Supplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/display/SubLcdController;->drawSubDisplay([I)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/display/SubLcdController;


# direct methods
.method constructor <init>(Lcom/android/server/display/SubLcdController;)V
    .registers 2

    .line 324
    iput-object p1, p0, Lcom/android/server/display/SubLcdController$6;->this$0:Lcom/android/server/display/SubLcdController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    .line 327
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method
