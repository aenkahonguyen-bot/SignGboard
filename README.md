# SignGboard — v2

Bàn phím tiếng Việt cho iOS, phong cách Laban Key / Gboard, giao diện bo tròn, xanh - trắng làm chủ đạo.

- Tên app: **SignGboard** (đã sửa từ "SignGbroah")
- Bundle ID: `com.hoang.signgboard` | Keyboard: `com.hoang.signgboard.keyboard`
- App Group: `group.com.hoang.signgboard`
- Tính năng: gõ Telex, gợi ý từ tiếng Việt, emoji, clipboard (10 mục), chủ đề, chiều cao phím, rung, âm thanh, tự viết hoa, nhấn giữ để gõ dấu.
- Icon: logo SignDev 2027, nền gradient xanh-trắng, đủ 18 size, gồm `Icon-1024.png` 1024x1024.
- Build: GitHub Actions (macos-15) -> IPA unsigned -> ký bằng ESign / SideStore / SignDev rồi cài.
- Hướng dẫn đầy đủ: xem `HUONG-DAN-WORKING-COPY.md` (up bằng app Working Copy trên iPhone).

## v2 sửa gì so với v1
- Workflow `.github/workflows/build-ipa.yml` KHÔNG còn fail cứng khi thiếu `Icon-1024.png`: thiếu thì tự tạo lại icon rồi build tiếp. Chỉ fail khi thiếu `project.pbxproj`, scheme, hoặc file Swift nguồn.
- Workflow tự tìm thư mục project nếu bạn up lồng thêm 1 cấp thư mục.
- ZIP này để phẳng ở ngoài cùng: giải nén ra là thấy hết các thư mục/file, chọn tất cả 1 lần là up được.
- Có thêm file `build-ipa.yml` ở ngoài cùng để bạn nhìn thấy được (bản thật vẫn nằm trong `.github/workflows/build-ipa.yml`).
- Có thêm `logo-signdev-2027.png` (logo gốc) để workflow dùng lại icon nếu cần.
