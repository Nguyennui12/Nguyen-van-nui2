# Cau 5: Nhap so nguyen duong N, tinh tong 1..N, kiem tra tong chan hay le

while True:
    nhap = input("Nhap vao mot so nguyen duong N: ").strip()
    try:
        N = int(nhap)
    except ValueError:
        print("Nhap khong hop le. Vui long nhap lai.")
        continue
    if N <= 0:
        print("N phai la so nguyen duong. Vui long nhap lai.")
        continue
    break

tong = sum(range(1, N + 1))

print(f"Tong tu 1 den {N} la: {tong}")
if tong % 2 == 0:
    print("Tong la so chan.")
else:
    print("Tong la so le.")
