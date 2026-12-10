#!/bin/bash
# Cau 4: In ra tong so dong, so tu trong file tonghop.csv
# File tonghop.csv nam o thu muc tailieu (cha cua thu muc laptrinh)

# Di chuyen toi thu muc chua script de tim file tuong doi dung
cd "$(dirname "$0")"

FILE="../../tonghop.csv"

if [ ! -f "$FILE" ]; then
    echo "Khong tim thay file tonghop.csv"
    exit 1
fi

# Tong so dong: wc -l
lines=$(wc -l < "$FILE")
# Tong so tu: wc -w
words=$(wc -w < "$FILE")

echo "Tong so dong trong file tonghop.csv: $lines"
echo "Tong so tu trong file tonghop.csv: $words"
