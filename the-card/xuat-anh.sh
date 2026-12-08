#!/bin/sh
# Xuất lại ảnh thẻ từ danh-thiep.html và card.html (cần Google Chrome)
cd "$(dirname "$0")"
C="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
shot(){ "$C" --default-background-color=00000000 --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=$4 --virtual-time-budget=8000 --window-size=$2 --screenshot="$PWD/$3" "file://$PWD/$1" >/dev/null 2>&1; echo "$3"; }
shot "danh-thiep.html#the"    540,341 danh-thiep.png         2.4
shot "danh-thiep.html#mockup" 900,620 danh-thiep-xem-thu.png 2
shot "card.html#zalo"         540,675 the-card-zalo.png      2
# File PDF 1 trang đúng cỡ thẻ ngân hàng 85,6×54 mm để đưa tiệm in
cp danh-thiep.html .in-pdf.html && sed -i '' "s/(location.hash.slice(1) || 'the')/'pdf'/" .in-pdf.html
"$C" --headless=new --disable-gpu --no-pdf-header-footer --virtual-time-budget=8000 --print-to-pdf="$PWD/danh-thiep-in.pdf" "file://$PWD/.in-pdf.html" >/dev/null 2>&1
rm -f .in-pdf.html; echo danh-thiep-in.pdf
