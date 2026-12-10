#!/bin/bash
# Câu 4: Nhập vào một từ, kiểm tra từ đó xuất hiện bao nhiêu lần trong file tonghop.csv
# Nếu không có từ đó trong file tonghop.csv thì in ra "file tonghop.csv khong chua tu do"

# Đọc từ cần kiểm tra từ bàn phím
read -p "Nhap vao mot tu: " TU

FOLDER="/c/Users/Admin/Desktop/test/tensv_masv/baiso1"
FILE="$FOLDER/tonghop.csv"

# Đếm số lần từ xuất hiện trong file (tìm theo từ đúng, không phân biệt hoa thường)
count=$(grep -i -o -w "$TU" "$FILE" | wc -l)
count=$(echo "$count" | tr -d ' ')

if [ "$count" -eq 0 ]; then
    echo "file tonghop.csv khong chua tu do"
else
    echo "Tu '$TU' xuat hien $count lan trong file tonghop.csv"
fi
