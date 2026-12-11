.class Lcom/android/server/display/Ds2TouchSync$1;
.super Ljava/lang/Object;
.source "Ds2TouchSync.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/display/Ds2TouchSync;->start(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 60
    iput-object p1, p0, Lcom/android/server/display/Ds2TouchSync$1;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 63
    iget-object v0, p0, Lcom/android/server/display/Ds2TouchSync$1;->val$ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/server/display/Ds2TouchSync;->access$000(Landroid/content/Context;)V

    .line 64
    return-void
.end method
