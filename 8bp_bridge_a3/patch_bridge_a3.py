#!/usr/bin/env python3
"""A3: disable automatic Google Play Games sign-in only.

Starts from the A2-patched decoded tree (bridge hook + Java Appdome verdict
neutralization already applied). The startup sign-in is replaced with a no-op
that marks the activity as registered and stays in guest mode.

No native libraries, no manifest, no resources, no security strings.
"""
import os
import re

ROOT = os.path.dirname(os.path.abspath(__file__))
GPG = os.path.join(
    ROOT,
    "decoded_a3",
    "smali_classes4",
    "com",
    "miniclip",
    "googleplaygames",
    "MCGooglePlayGames.smali",
)

SIGNATURE = "public static declared-synchronized init(Landroid/app/Activity;)V"

NEW_METHOD = """.method __SIG__
    .locals 2

    const-class p0, Lcom/miniclip/googleplaygames/MCGooglePlayGames;

    monitor-enter p0

    :try_start_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/miniclip/googleplaygames/MCGooglePlayGames;->activityRegistered:Z

    const-string v0, "MCGooglePlayGames"

    const-string v1, "D0J: automatic Google Play Games sign-in disabled (guest mode)"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method
""".replace("__SIG__", SIGNATURE)


def main():
    s = open(GPG, encoding="utf-8").read()
    pat = re.compile(
        r"\.method\s+" + re.escape(SIGNATURE) + r"\s*\n.*?\.end method\n",
        re.S,
    )
    matches = list(pat.finditer(s))
    if len(matches) != 1:
        raise SystemExit("expected exactly one init method, found %d" % len(matches))
    m = matches[0]
    s = s[: m.start()] + NEW_METHOD + s[m.end() :]
    open(GPG, "w", encoding="utf-8").write(s)
    print("patched", GPG)


if __name__ == "__main__":
    main()
