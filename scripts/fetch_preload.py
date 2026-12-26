"""Downloads the app NestBox puts in every machine into app/src/main/assets/guest/common.

  CPU Info  (Apache-2.0, github.com/kamgurgul/cpu-info, F-Droid's build): device information

Usage: python3 scripts/fetch_preload.py
"""
import hashlib
import os
import urllib.request

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../app/src/main/assets/guest/common/system/product/app")
APPS = [
    ("CpuInfo", "https://f-droid.org/repo/com.kgurgul.cpuinfo_60700.apk",
     "add5b106513c85c99689134959f1ed522bbd9ef54478d9e522b7d5658b33849d"),
]
for name, url, sha in APPS:
    req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
    data = urllib.request.urlopen(req, timeout=60).read()
    if hashlib.sha256(data).hexdigest() != sha:
        raise SystemExit(name + ": unexpected contents")
    folder = os.path.join(OUT, name)
    os.makedirs(folder, exist_ok=True)
    open(os.path.join(folder, name + ".apk"), "wb").write(data)
    print(name, len(data), "bytes")
