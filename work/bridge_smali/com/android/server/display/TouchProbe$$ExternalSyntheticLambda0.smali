.class public final synthetic Lcom/android/server/display/TouchProbe$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lvendor/lge/hardware/dualscreen/V1_0/IDualScreen$getTouchFirmwareVersionCallback;


# instance fields
.field public final synthetic f$0:[I

.field public final synthetic f$1:[Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>([I[Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/display/TouchProbe$$ExternalSyntheticLambda0;->f$0:[I

    iput-object p2, p0, Lcom/android/server/display/TouchProbe$$ExternalSyntheticLambda0;->f$1:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onValues(ILjava/lang/String;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/display/TouchProbe$$ExternalSyntheticLambda0;->f$0:[I

    iget-object v1, p0, Lcom/android/server/display/TouchProbe$$ExternalSyntheticLambda0;->f$1:[Ljava/lang/String;

    invoke-static {v0, v1, p1, p2}, Lcom/android/server/display/TouchProbe;->lambda$main$0([I[Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method
