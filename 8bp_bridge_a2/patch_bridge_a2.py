#!/usr/bin/env python3
"""A2: keep the bridge, neutralize only the Java-side Appdome verdict paths.

No native libraries, no manifest, no resources, no security strings.
"""
import os
import re

ROOT = os.path.dirname(os.path.abspath(__file__))
DECODED = os.path.join(ROOT, "decoded")
JQ = os.path.join(DECODED, "smali_classes14/iOAjL0/iZXkq4/y0ydL2/jQjgD7.smali")
QJ = os.path.join(DECODED, "smali_classes14/iOAjL0/iZXkq4/y0ydL2/qjAfI6.smali")


def replace_method(path, signature):
    s = open(path, encoding="utf-8").read()
    pat = re.compile(r"\.method\s+" + re.escape(signature) + r"\s*\n.*?\.end method\n", re.S)
    m = pat.search(s)
    if not m:
        raise SystemExit("METHOD NOT FOUND in %s: %s" % (path, signature))
    body = ".method " + signature + "\n    .locals 0\n\n    return-void\n.end method\n"
    s = s[:m.start()] + body + s[m.end():]
    open(path, "w", encoding="utf-8").write(s)
    print("voided", os.path.basename(path), signature.split("(")[0].split()[-1])


def main():
    # Threat toast funnel and Java-side process termination.
    replace_method(JQ, "public static n0wag9(Ljava/lang/String;Ljava/lang/String;ZZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V")
    replace_method(JQ, "private static lT3HZ0(LiOAjL0/iZXkq4/y0ydL2/jQjgD7$r0Kl78;)V")
    replace_method(JQ, "public static qaEcg1()V")
    replace_method(JQ, "public static qaEcg1(Landroid/content/Context;)V")
    replace_method(JQ, "private static qaEcg1(Landroid/content/Context;Ljava/lang/Boolean;)V")

    replace_method(QJ, "public static qaEcg1(Landroid/app/Activity;Ljava/lang/Boolean;)V")
    replace_method(QJ, "private static eSwVq9()V")
    replace_method(QJ, "public static vNa5j1()V")
    replace_method(QJ, "public static zciaN6(Landroid/app/Activity;)V")
    print("A2 Java verdict patch complete")


if __name__ == "__main__":
    main()
