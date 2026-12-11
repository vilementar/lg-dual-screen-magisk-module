.class final Lcom/android/server/display/TinyFont;
.super Ljava/lang/Object;
.source "TinyFont.java"


# static fields
.field private static final GLYPHS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Character;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final GLYPH_H:I = 0x7

.field static final GLYPH_W:I = 0x5


# direct methods
.method static constructor <clinit>()V
    .registers 17

    .line 22
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/server/display/TinyFont;->GLYPHS:Ljava/util/Map;

    .line 30
    const-string v7, "....."

    const-string v8, "....."

    const/16 v1, 0x20

    const-string v2, "....."

    const-string v3, "....."

    const-string v4, "....."

    const-string v5, "....."

    const-string v6, "....."

    invoke-static/range {v1 .. v8}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    const-string v15, "#...#"

    const-string v16, ".###."

    const/16 v9, 0x30

    const-string v10, ".###."

    const-string v11, "#...#"

    const-string v12, "#..##"

    const-string v13, "#.#.#"

    const-string v14, "##..#"

    invoke-static/range {v9 .. v16}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    const-string v6, "..#.."

    const-string v7, ".###."

    const/16 v0, 0x31

    const-string v1, "..#.."

    const-string v2, ".##.."

    const-string v3, "..#.."

    const-string v4, "..#.."

    const-string v5, "..#.."

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    const-string v14, ".#..."

    const-string v15, "#####"

    const/16 v8, 0x32

    const-string v9, ".###."

    const-string v10, "#...#"

    const-string v11, "....#"

    const-string v12, "...#."

    const-string v13, "..#.."

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    const-string v6, "#...#"

    const-string v7, ".###."

    const/16 v0, 0x33

    const-string v1, "#####"

    const-string v2, "...#."

    const-string v3, "..#.."

    const-string v4, "...#."

    const-string v5, "....#"

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    const-string v14, "...#."

    const-string v15, "...#."

    const/16 v8, 0x34

    const-string v9, "...#."

    const-string v10, "..##."

    const-string v11, ".#.#."

    const-string v12, "#..#."

    const-string v13, "#####"

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    const-string v6, "#...#"

    const-string v7, ".###."

    const/16 v0, 0x35

    const-string v1, "#####"

    const-string v2, "#...."

    const-string v3, "####."

    const-string v4, "....#"

    const-string v5, "....#"

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    const-string v14, "#...#"

    const-string v15, ".###."

    const/16 v8, 0x36

    const-string v9, "..##."

    const-string v10, ".#..."

    const-string v11, "#...."

    const-string v12, "####."

    const-string v13, "#...#"

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 38
    const-string v6, ".#..."

    const-string v7, ".#..."

    const/16 v0, 0x37

    const-string v1, "#####"

    const-string v2, "....#"

    const-string v3, "...#."

    const-string v4, "..#.."

    const-string v5, ".#..."

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 39
    const-string v14, "#...#"

    const-string v15, ".###."

    const/16 v8, 0x38

    const-string v9, ".###."

    const-string v10, "#...#"

    const-string v11, "#...#"

    const-string v12, ".###."

    const-string v13, "#...#"

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    const-string v6, "...#."

    const-string v7, ".##.."

    const/16 v0, 0x39

    const-string v1, ".###."

    const-string v2, "#...#"

    const-string v3, "#...#"

    const-string v4, ".####"

    const-string v5, "....#"

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    const-string v14, "..#.."

    const-string v15, "....."

    const/16 v8, 0x3a

    const-string v9, "....."

    const-string v10, "..#.."

    const-string v11, "..#.."

    const-string v12, "....."

    const-string v13, "..#.."

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    const-string v6, "#..##"

    const-string v7, "...##"

    const/16 v0, 0x25

    const-string v1, "##..."

    const-string v2, "##..#"

    const-string v3, "...#."

    const-string v4, "..#.."

    const-string v5, ".#..."

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    const-string v14, "..#.."

    const-string v15, "....."

    const/16 v8, 0x2b

    const-string v9, "....."

    const-string v10, "..#.."

    const-string v11, "..#.."

    const-string v12, "#####"

    const-string v13, "..#.."

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    const-string v6, "....."

    const-string v7, "....."

    const/16 v0, 0x2d

    const-string v1, "....."

    const-string v2, "....."

    const-string v3, "....."

    const-string v4, "#####"

    const-string v5, "....."

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    const-string v14, ".##.."

    const-string v15, ".##.."

    const/16 v8, 0x2e

    const-string v9, "....."

    const-string v10, "....."

    const-string v11, "....."

    const-string v12, "....."

    const-string v13, "....."

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    const-string v6, ".##.."

    const-string v7, ".#..."

    const/16 v0, 0x2c

    const-string v1, "....."

    const-string v2, "....."

    const-string v3, "....."

    const-string v4, "....."

    const-string v5, ".##.."

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 47
    const-string v14, "#...."

    const-string v15, "#...."

    const/16 v8, 0x2f

    const-string v9, "....#"

    const-string v10, "....#"

    const-string v11, "...#."

    const-string v12, "..#.."

    const-string v13, ".#..."

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    const-string v6, "#...#"

    const-string v7, "#...#"

    const/16 v0, 0x41

    const-string v1, ".###."

    const-string v2, "#...#"

    const-string v3, "#...#"

    const-string v4, "#####"

    const-string v5, "#...#"

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    const-string v14, "#...#"

    const-string v15, "####."

    const/16 v8, 0x42

    const-string v9, "####."

    const-string v10, "#...#"

    const-string v11, "#...#"

    const-string v12, "####."

    const-string v13, "#...#"

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    const-string v6, "#...#"

    const-string v7, ".###."

    const/16 v0, 0x43

    const-string v1, ".###."

    const-string v2, "#...#"

    const-string v3, "#...."

    const-string v4, "#...."

    const-string v5, "#...."

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    const-string v14, "#...#"

    const-string v15, "####."

    const/16 v8, 0x44

    const-string v9, "####."

    const-string v10, "#...#"

    const-string v11, "#...#"

    const-string v12, "#...#"

    const-string v13, "#...#"

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    const-string v6, "#...."

    const-string v7, "#####"

    const/16 v0, 0x45

    const-string v1, "#####"

    const-string v2, "#...."

    const-string v3, "#...."

    const-string v4, "####."

    const-string v5, "#...."

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    const-string v14, "#...."

    const-string v15, "#...."

    const/16 v8, 0x46

    const-string v9, "#####"

    const-string v10, "#...."

    const-string v11, "#...."

    const-string v12, "####."

    const-string v13, "#...."

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    const-string v6, "#...#"

    const-string v7, ".###."

    const/16 v0, 0x47

    const-string v1, ".###."

    const-string v2, "#...#"

    const-string v3, "#...."

    const-string v4, "#..##"

    const-string v5, "#...#"

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    const-string v14, "#...#"

    const-string v15, "#...#"

    const/16 v8, 0x48

    const-string v9, "#...#"

    const-string v10, "#...#"

    const-string v11, "#...#"

    const-string v12, "#####"

    const-string v13, "#...#"

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 57
    const-string v6, "..#.."

    const-string v7, ".###."

    const/16 v0, 0x49

    const-string v1, ".###."

    const-string v2, "..#.."

    const-string v3, "..#.."

    const-string v4, "..#.."

    const-string v5, "..#.."

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    const-string v14, "#..#."

    const-string v15, ".##.."

    const/16 v8, 0x4a

    const-string v9, "..###"

    const-string v10, "...#."

    const-string v11, "...#."

    const-string v12, "...#."

    const-string v13, "...#."

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    const-string v6, "#..#."

    const-string v7, "#...#"

    const/16 v0, 0x4b

    const-string v1, "#...#"

    const-string v2, "#..#."

    const-string v3, "#.#.."

    const-string v4, "##..."

    const-string v5, "#.#.."

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    const-string v14, "#...."

    const-string v15, "#####"

    const/16 v8, 0x4c

    const-string v9, "#...."

    const-string v10, "#...."

    const-string v11, "#...."

    const-string v12, "#...."

    const-string v13, "#...."

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    const-string v6, "#...#"

    const-string v7, "#...#"

    const/16 v0, 0x4d

    const-string v1, "#...#"

    const-string v2, "##.##"

    const-string v3, "#.#.#"

    const-string v4, "#.#.#"

    const-string v5, "#...#"

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    const-string v14, "#...#"

    const-string v15, "#...#"

    const/16 v8, 0x4e

    const-string v9, "#...#"

    const-string v10, "##..#"

    const-string v11, "#.#.#"

    const-string v12, "#..##"

    const-string v13, "#...#"

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    const-string v6, "#...#"

    const-string v7, ".###."

    const/16 v0, 0x4f

    const-string v1, ".###."

    const-string v2, "#...#"

    const-string v3, "#...#"

    const-string v4, "#...#"

    const-string v5, "#...#"

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    const-string v14, "#...."

    const-string v15, "#...."

    const/16 v8, 0x50

    const-string v9, "####."

    const-string v10, "#...#"

    const-string v11, "#...#"

    const-string v12, "####."

    const-string v13, "#...."

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    const-string v6, "#..#."

    const-string v7, ".##.#"

    const/16 v0, 0x51

    const-string v1, ".###."

    const-string v2, "#...#"

    const-string v3, "#...#"

    const-string v4, "#...#"

    const-string v5, "#.#.#"

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    const-string v14, "#..#."

    const-string v15, "#...#"

    const/16 v8, 0x52

    const-string v9, "####."

    const-string v10, "#...#"

    const-string v11, "#...#"

    const-string v12, "####."

    const-string v13, "#.#.."

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    const-string v6, "....#"

    const-string v7, "####."

    const/16 v0, 0x53

    const-string v1, ".####"

    const-string v2, "#...."

    const-string v3, "#...."

    const-string v4, ".###."

    const-string v5, "....#"

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    const-string v14, "..#.."

    const-string v15, "..#.."

    const/16 v8, 0x54

    const-string v9, "#####"

    const-string v10, "..#.."

    const-string v11, "..#.."

    const-string v12, "..#.."

    const-string v13, "..#.."

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    const-string v6, "#...#"

    const-string v7, ".###."

    const/16 v0, 0x55

    const-string v1, "#...#"

    const-string v2, "#...#"

    const-string v3, "#...#"

    const-string v4, "#...#"

    const-string v5, "#...#"

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    const-string v14, ".#.#."

    const-string v15, "..#.."

    const/16 v8, 0x56

    const-string v9, "#...#"

    const-string v10, "#...#"

    const-string v11, "#...#"

    const-string v12, "#...#"

    const-string v13, "#...#"

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    const-string v6, "##.##"

    const-string v7, "#...#"

    const/16 v0, 0x57

    const-string v1, "#...#"

    const-string v2, "#...#"

    const-string v3, "#...#"

    const-string v4, "#.#.#"

    const-string v5, "#.#.#"

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    const-string v14, "#...#"

    const-string v15, "#...#"

    const/16 v8, 0x58

    const-string v9, "#...#"

    const-string v10, "#...#"

    const-string v11, ".#.#."

    const-string v12, "..#.."

    const-string v13, ".#.#."

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    const-string v6, "..#.."

    const-string v7, "..#.."

    const/16 v0, 0x59

    const-string v1, "#...#"

    const-string v2, "#...#"

    const-string v3, ".#.#."

    const-string v4, "..#.."

    const-string v5, "..#.."

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    const-string v14, "#...."

    const-string v15, "#####"

    const/16 v8, 0x5a

    const-string v9, "#####"

    const-string v10, "....#"

    const-string v11, "...#."

    const-string v12, "..#.."

    const-string v13, ".#..."

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    const-string v6, "#...#"

    const-string v7, ".####"

    const/16 v0, 0x61

    const-string v1, "....."

    const-string v2, "....."

    const-string v3, ".###."

    const-string v4, "....#"

    const-string v5, ".####"

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    const-string v14, "#...#"

    const-string v15, "####."

    const/16 v8, 0x62

    const-string v9, "#...."

    const-string v10, "#...."

    const-string v11, "####."

    const-string v12, "#...#"

    const-string v13, "#...#"

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    const-string v6, "#...."

    const-string v7, ".####"

    const/16 v0, 0x63

    const-string v1, "....."

    const-string v2, "....."

    const-string v3, ".####"

    const-string v4, "#...."

    const-string v5, "#...."

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    const-string v14, "#...#"

    const-string v15, ".####"

    const/16 v8, 0x64

    const-string v9, "....#"

    const-string v10, "....#"

    const-string v11, ".####"

    const-string v12, "#...#"

    const-string v13, "#...#"

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    const-string v6, "#...."

    const-string v7, ".###."

    const/16 v0, 0x65

    const-string v1, "....."

    const-string v2, "....."

    const-string v3, ".###."

    const-string v4, "#...#"

    const-string v5, "#####"

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    const-string v14, ".#..."

    const-string v15, ".#..."

    const/16 v8, 0x66

    const-string v9, "..##."

    const-string v10, ".#..#"

    const-string v11, ".#..."

    const-string v12, "###.."

    const-string v13, ".#..."

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    const-string v6, "....#"

    const-string v7, ".###."

    const/16 v0, 0x67

    const-string v1, "....."

    const-string v2, ".####"

    const-string v3, "#...#"

    const-string v4, "#...#"

    const-string v5, ".####"

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    const-string v14, "#...#"

    const-string v15, "#...#"

    const/16 v8, 0x68

    const-string v9, "#...."

    const-string v10, "#...."

    const-string v11, "####."

    const-string v12, "#...#"

    const-string v13, "#...#"

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    const-string v6, "..#.."

    const-string v7, ".###."

    const/16 v0, 0x69

    const-string v1, "..#.."

    const-string v2, "....."

    const-string v3, ".##.."

    const-string v4, "..#.."

    const-string v5, "..#.."

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    const-string v14, "#..#."

    const-string v15, ".##.."

    const/16 v8, 0x6a

    const-string v9, "...#."

    const-string v10, "....."

    const-string v11, "..##."

    const-string v12, "...#."

    const-string v13, "...#."

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 88
    const-string v6, "#.#.."

    const-string v7, "#..#."

    const/16 v0, 0x6b

    const-string v1, "#...."

    const-string v2, "#...."

    const-string v3, "#..#."

    const-string v4, "#.#.."

    const-string v5, "##..."

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    const-string v14, "..#.."

    const-string v15, ".###."

    const/16 v8, 0x6c

    const-string v9, ".##.."

    const-string v10, "..#.."

    const-string v11, "..#.."

    const-string v12, "..#.."

    const-string v13, "..#.."

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    const-string v6, "#...#"

    const-string v7, "#...#"

    const/16 v0, 0x6d

    const-string v1, "....."

    const-string v2, "....."

    const-string v3, "##.#."

    const-string v4, "#.#.#"

    const-string v5, "#.#.#"

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    const-string v14, "#...#"

    const-string v15, "#...#"

    const/16 v8, 0x6e

    const-string v9, "....."

    const-string v10, "....."

    const-string v11, "####."

    const-string v12, "#...#"

    const-string v13, "#...#"

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    const-string v6, "#...#"

    const-string v7, ".###."

    const/16 v0, 0x6f

    const-string v1, "....."

    const-string v2, "....."

    const-string v3, ".###."

    const-string v4, "#...#"

    const-string v5, "#...#"

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    const-string v14, "#...."

    const-string v15, "#...."

    const/16 v8, 0x70

    const-string v9, "....."

    const-string v10, "####."

    const-string v11, "#...#"

    const-string v12, "#...#"

    const-string v13, "####."

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    const-string v6, "....#"

    const-string v7, "....#"

    const/16 v0, 0x71

    const-string v1, "....."

    const-string v2, ".####"

    const-string v3, "#...#"

    const-string v4, "#...#"

    const-string v5, ".####"

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 95
    const-string v14, "#...."

    const-string v15, "#...."

    const/16 v8, 0x72

    const-string v9, "....."

    const-string v10, "....."

    const-string v11, "#.##."

    const-string v12, "##..#"

    const-string v13, "#...."

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    const-string v6, "....#"

    const-string v7, "####."

    const/16 v0, 0x73

    const-string v1, "....."

    const-string v2, "....."

    const-string v3, ".####"

    const-string v4, "#...."

    const-string v5, ".###."

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    const-string v14, ".#..#"

    const-string v15, "..##."

    const/16 v8, 0x74

    const-string v9, ".#..."

    const-string v10, ".#..."

    const-string v11, "###.."

    const-string v12, ".#..."

    const-string v13, ".#..."

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    const-string v6, "#..##"

    const-string v7, ".##.#"

    const/16 v0, 0x75

    const-string v1, "....."

    const-string v2, "....."

    const-string v3, "#...#"

    const-string v4, "#...#"

    const-string v5, "#...#"

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    const-string v14, ".#.#."

    const-string v15, "..#.."

    const/16 v8, 0x76

    const-string v9, "....."

    const-string v10, "....."

    const-string v11, "#...#"

    const-string v12, "#...#"

    const-string v13, "#...#"

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    const-string v6, "#.#.#"

    const-string v7, ".#.#."

    const/16 v0, 0x77

    const-string v1, "....."

    const-string v2, "....."

    const-string v3, "#...#"

    const-string v4, "#...#"

    const-string v5, "#.#.#"

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    const-string v14, ".#.#."

    const-string v15, "#...#"

    const/16 v8, 0x78

    const-string v9, "....."

    const-string v10, "....."

    const-string v11, "#...#"

    const-string v12, ".#.#."

    const-string v13, "..#.."

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    const-string v6, "....#"

    const-string v7, ".###."

    const/16 v0, 0x79

    const-string v1, "....."

    const-string v2, "#...#"

    const-string v3, "#...#"

    const-string v4, "#...#"

    const-string v5, ".####"

    invoke-static/range {v0 .. v7}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    const-string v14, ".#..."

    const-string v15, "#####"

    const/16 v8, 0x7a

    const-string v9, "....."

    const-string v10, "....."

    const-string v11, "#####"

    const-string v12, "...#."

    const-string v13, "..#.."

    invoke-static/range {v8 .. v15}, Lcom/android/server/display/TinyFont;->put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static draw([IIIIILjava/lang/String;II)V
    .registers 17

    .line 123
    nop

    .line 124
    const/4 v0, 0x0

    move v4, p3

    :goto_3
    invoke-virtual {p5}, Ljava/lang/String;->length()I

    move-result p3

    if-ge v0, p3, :cond_42

    .line 125
    invoke-virtual {p5, v0}, Ljava/lang/String;->charAt(I)C

    move-result p3

    .line 126
    sget-object v1, Lcom/android/server/display/TinyFont;->GLYPHS:Ljava/util/Map;

    invoke-static {p3}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 127
    if-nez v1, :cond_2e

    .line 129
    sget-object v1, Lcom/android/server/display/TinyFont;->GLYPHS:Ljava/util/Map;

    invoke-static {p3}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p3

    invoke-static {p3}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p3

    invoke-interface {v1, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    move-object v1, p3

    check-cast v1, [Ljava/lang/String;

    move-object v6, v1

    goto :goto_2f

    .line 127
    :cond_2e
    move-object v6, v1

    .line 131
    :goto_2f
    if-eqz v6, :cond_3b

    .line 132
    move-object v1, p0

    move v2, p1

    move v3, p2

    move v5, p4

    move v7, p6

    move/from16 v8, p7

    invoke-static/range {v1 .. v8}, Lcom/android/server/display/TinyFont;->drawGlyph([IIIII[Ljava/lang/String;II)V

    .line 134
    :cond_3b
    mul-int/lit8 p3, p6, 0x5

    add-int/2addr p3, p6

    add-int/2addr v4, p3

    .line 124
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 136
    :cond_42
    return-void
.end method

.method private static drawGlyph([IIIII[Ljava/lang/String;II)V
    .registers 19

    .line 140
    move/from16 v0, p6

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_4
    const/4 v3, 0x7

    if-ge v2, v3, :cond_41

    .line 141
    aget-object v3, p5, v2

    .line 142
    const/4 v4, 0x0

    :goto_a
    const/4 v5, 0x5

    if-ge v4, v5, :cond_3e

    .line 143
    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x23

    if-eq v5, v6, :cond_16

    .line 144
    goto :goto_3b

    .line 146
    :cond_16
    mul-int v5, v4, v0

    add-int/2addr v5, p3

    .line 147
    mul-int v6, v2, v0

    add-int/2addr v6, p4

    .line 148
    const/4 v7, 0x0

    :goto_1d
    if-ge v7, v0, :cond_3b

    .line 149
    add-int v8, v6, v7

    .line 150
    if-ltz v8, :cond_38

    if-lt v8, p2, :cond_26

    .line 151
    goto :goto_38

    .line 153
    :cond_26
    mul-int v8, v8, p1

    .line 154
    const/4 v9, 0x0

    :goto_29
    if-ge v9, v0, :cond_38

    .line 155
    add-int v10, v5, v9

    .line 156
    if-ltz v10, :cond_35

    if-lt v10, p1, :cond_32

    .line 157
    goto :goto_35

    .line 159
    :cond_32
    add-int/2addr v10, v8

    aput p7, p0, v10

    .line 154
    :cond_35
    :goto_35
    add-int/lit8 v9, v9, 0x1

    goto :goto_29

    .line 148
    :cond_38
    :goto_38
    add-int/lit8 v7, v7, 0x1

    goto :goto_1d

    .line 142
    :cond_3b
    :goto_3b
    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    .line 140
    :cond_3e
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 164
    :cond_41
    return-void
.end method

.method static measure(Ljava/lang/String;I)I
    .registers 3

    .line 110
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 111
    const/4 p0, 0x0

    return p0

    .line 113
    :cond_8
    mul-int/lit8 v0, p1, 0x5

    add-int/2addr v0, p1

    .line 114
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    mul-int p0, p0, v0

    sub-int/2addr p0, p1

    return p0
.end method

.method private static put(CLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 11

    .line 26
    sget-object v0, Lcom/android/server/display/TinyFont;->GLYPHS:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p0

    const/4 v1, 0x7

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p1, 0x2

    aput-object p3, v1, p1

    const/4 p1, 0x3

    aput-object p4, v1, p1

    const/4 p1, 0x4

    aput-object p5, v1, p1

    const/4 p1, 0x5

    aput-object p6, v1, p1

    const/4 p1, 0x6

    aput-object p7, v1, p1

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    return-void
.end method
