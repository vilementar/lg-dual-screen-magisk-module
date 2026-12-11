.class Lcom/android/server/display/AtProbe$1;
.super Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenAtCallback$Stub;
.source "AtProbe.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/display/AtProbe;->main([Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$latch:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$reply:[Ljava/lang/String;


# direct methods
.method constructor <init>([Ljava/lang/String;Ljava/util/concurrent/CountDownLatch;)V
    .registers 3

    .line 52
    iput-object p1, p0, Lcom/android/server/display/AtProbe$1;->val$reply:[Ljava/lang/String;

    iput-object p2, p0, Lcom/android/server/display/AtProbe$1;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Lvendor/lge/hardware/dualscreen/V1_0/IDualScreenAtCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public responseAtCommand(Ljava/lang/String;)V
    .registers 4

    .line 55
    iget-object v0, p0, Lcom/android/server/display/AtProbe$1;->val$reply:[Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 56
    iget-object p1, p0, Lcom/android/server/display/AtProbe$1;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 57
    return-void
.end method
