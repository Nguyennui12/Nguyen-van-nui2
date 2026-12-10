# Câu 5: Nhập vào một số nguyên N. Kiểm tra số nguyên N có phải là số nguyên tố không.
N = int(input("Nhap vao mot so nguyen N: "))

def la_so_nguyen_to(n):
    if n < 2:
        return False
    for i in range(2, int(n ** 0.5) + 1):
        if n % i == 0:
            return False
    return True

if la_so_nguyen_to(N):
    print(N, "la so nguyen to")
else:
    print(N, "khong phai la so nguyen to")
