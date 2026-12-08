#!/bin/sh
# Đưa trang lên https://hoctiengtrungcungminh.netlify.app (chỉ index.html + img, không kèm bản nháp hay google-sheet)
set -e
cd "$(dirname "$0")"
D=$(mktemp -d)
cp index.html "$D/" && cp -R img "$D/"
npx -y netlify-cli@latest deploy --prod --dir "$D" --site 2b1212e1-2258-4b6b-bc9e-5a3a04d27cd2
rm -rf "$D"
