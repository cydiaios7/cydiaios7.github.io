#!/bin/bash
# Drop .deb files into debs/, then run this. Rebuilds index + pushes live.
cd "$(dirname "$0")"
/opt/homebrew/bin/dpkg-scanpackages debs /dev/null > Packages 2>/dev/null
gzip -9c Packages > Packages.gz
bzip2 -kf Packages
git add -A && git commit -m "update debs" >/dev/null 2>&1
git push cydiaios7 main >/dev/null 2>&1 && echo "pushed -> https://cydiaios7.github.io/ (live in ~1-2 min)"
git push origin main >/dev/null 2>&1
