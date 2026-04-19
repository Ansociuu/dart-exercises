//Bai1
int tongChuSo(int n) 
{
  int tong = 0;
  while (n > 0) {
    tong += n % 10;
    n ~/= 10;
  }
  return tong;
}

//Bai2 
int tinhDiem({int wins = 0, int draws = 0, int loses = 0}) 
{
  return wins * 3 + draws + loses * 0;
}

//Bai3
void hienThiDoiBong(
  String tenDoi, {
  required int wins,
  required int draws,
  required int loses,
  required int Function({int wins, int draws, int loses}) tinhTongDiem,
}) {
  int diem = tinhTongDiem(
    wins: wins,
    draws: draws,
    loses: loses,
  );

  print("Đội: $tenDoi");
  print("Thắng: $wins - Hòa: $draws - Thua: $loses");
  print("Tổng điểm: $diem");
}

//Bai4
enum MauNen { trang, den, xanh }
enum MauChu { den, trang, vang }
enum CanLe { trai, giua, phai }
enum LoaiNut { ok, huy, yesNo }

void hienThiHopThoai({
  required double chieuCao,
  required double chieuRong,
  required String thongBao,
  String? tieuDe,
  MauNen mauNen = MauNen.trang,
  MauChu mauChu = MauChu.den,
  CanLe canLe = CanLe.trai,
  LoaiNut loaiNut = LoaiNut.ok,
}) {
  print("\n--- HỘP THOẠI ---");
  print("Kích thước: ${chieuRong}x$chieuCao");
  print("Tiêu đề: ${tieuDe ?? "Không có"}");
  print("Thông báo: $thongBao");
  print("Màu nền: $mauNen");
  print("Màu chữ: $mauChu");
  print("Căn lề: $canLe");
  print("Loại nút: $loaiNut");
}

void main()
{
  print("Bài 1:");
  print("Tổng chữ số 1234 = ${tongChuSo(1234)}");

  print("\nBài 2:");
  print("Tổng điểm = ${tinhDiem(wins: 10, draws: 5, loses: 2)}");

  print("\nBài 3 (cách 1):");
  hienThiDoiBong(
    "MU",
    wins: 10,
    draws: 5,
    loses: 2,
    tinhTongDiem: tinhDiem,
  );

  print("\nBài 3 (cách 2):");
  hienThiDoiBong(
    "Chelsea",
    wins: 8,
    draws: 6,
    loses: 3,
    tinhTongDiem: ({wins = 0, draws = 0, loses = 0}) =>
        wins * 3 + draws,
  );

  hienThiHopThoai(
    chieuCao: 200,
    chieuRong: 300,
    thongBao: "Bạn có chắc muốn thoát?",
    tieuDe: "Xác nhận",
    mauNen: MauNen.xanh,
    mauChu: MauChu.trang,
    canLe: CanLe.giua,
    loaiNut: LoaiNut.yesNo,
  );
}
