.class Lcom/android/server/display/SubLcdController$3;
.super Ljava/lang/Object;
.source "SubLcdController.java"

# interfaces
.implements Landroid/os/IHwBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/display/SubLcdController;->connectToIDualScreenProxy()V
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

    .line 119
    iput-object p1, p0, Lcom/android/server/display/SubLcdController$3;->this$0:Lcom/android/server/display/SubLcdController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final serviceDied(J)V
    .registers 4

    .line 121
    iget-object v0, p0, Lcom/android/server/display/SubLcdController$3;->this$0:Lcom/android/server/display/SubLcdController;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/display/SubLcdController;->onDualScreenHalDied(J)V

    .line 122
    return-void
.end method
