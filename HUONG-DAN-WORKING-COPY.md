# Hướng dẫn up SignGboard v2 lên GitHub bằng app Working Copy (iPhone)

Bản v2 này làm lại từ đầu, sửa lỗi v1: workflow không còn fail cứng khi thiếu `Icon-1024.png` nữa — thiếu thì nó tự tạo lại icon rồi build tiếp.

## 0. Chuẩn bị trước
- File ZIP: `SignGboard-v2.zip` (bản này, đừng dùng bản v1 nữa).
- App **Working Copy** (tải free trên App Store).
- Tài khoản GitHub của bạn: `aenkahonguyen-bot`, repo: `Banphim` — link: https://github.com/aenkahonguyen-bot/Banphim.git
- Token GitHub (dùng để Push, thay cho mật khẩu): nếu chưa có, vào github.com trên Safari > ảnh đại diện > Settings > Developer settings > Personal access tokens > Tokens (classic) > Generate new token > đặt tên `Banphim`, tick ô `repo`, bấm Generate token, copy token lại (nó chỉ hiện 1 lần).

## 1. Giải nén ZIP trên iPhone
1. Mở app **Tệp**, tìm file `SignGboard-v2.zip`.
2. Bấm giữ vào file, chọn **Giải nén** (Uncompress).
3. Mở thư mục vừa giải nén ra. Bạn sẽ thấy ngay ở ngoài cùng, không có thư mục bọc ngoài nữa:
   - Thư mục `.github` (thư mục ẩn, bắt đầu bằng dấu chấm — nếu không thấy, trong Tệp bấm `...` > hiện file ẩn)
   - Thư mục `SignGboard.xcodeproj`
   - Thư mục `SignGboard`
   - Thư mục `Keyboard`
   - Thư mục `Shared`
   - File `README.md`
   - File `HUONG-DAN-WORKING-COPY.md` (file này)
   - File `build-ipa.yml` (bản copy của file build, để bạn nhìn thấy được)
   - File `logo-signdev-2027.png`
4. Đây là toàn bộ những gì cần up. **Đừng up file ZIP** — GitHub không tự giải nén ZIP.

## 2. Clone repo Banphim vào Working Copy
1. Mở app **Working Copy**, bấm dấu **+** ở trên cùng, chọn **Clone Repository**.
2. Dán link: `https://github.com/aenkahonguyen-bot/Banphim.git`
3. Bấm **Clone**. Nó hỏi tài khoản thì nhập:
   - Username: `aenkahonguyen-bot`
   - Password: nhập **token GitHub** ở bước 0, không phải mật khẩu GitHub thường.
4. Clone xong bạn sẽ thấy repo **Banphim** trong Working Copy.

## 3. Copy 1 lần, dán 1 lần — không mở từng file
1. Quay lại app **Tệp**, mở thư mục đã giải nén ở bước 1.
2. Bấm **Chọn** ở trên cùng, rồi bấm **Chọn tất cả** (Select All). Nó sẽ chọn hết cả thư mục lẫn file lẻ ở ngoài cùng, gồm `.github`, `SignGboard.xcodeproj`, `SignGboard`, `Keyboard`, `Shared`, `README.md`, `HUONG-DAN-WORKING-COPY.md`, `build-ipa.yml`, `logo-signdev-2027.png`.
3. Bấm nút **Chia sẻ** ở dưới, chọn **Copy** (Sao chép).
4. Mở **Working Copy**, mở repo **Banphim**.
5. Bấm giữ vào khoảng trống trong repo, chọn **Paste** (Dán).
6. Với mỗi thư mục nó hỏi "Choose what to do with directory" thì bấm **Save as directory** — đừng bấm **Import as Repository** (cái đó sẽ tạo thành repo mới riêng, là sai).
7. Với mỗi file nó hỏi lưu thì bấm **Just Save** — Just Save chỉ là lưu tạm trong máy, chưa lên GitHub, cứ bấm cho nhanh, làm hết các file rồi commit 1 lần ở bước 4.
8. File `HUONG-DAN-WORKING-COPY.md` nếu nó báo "Save error / Không thể mở tệp" thì bấm **OK** và bỏ qua file đó — file này chỉ là hướng dẫn, không cần cho build.

## 4. Commit rồi Push — 1 lần duy nhất
1. Trong Working Copy, mở repo Banphim, bấm **Commit** ở dưới cùng.
2. Màn hình Commit sẽ liệt kê các file đã thay đổi. Để chọn hết:
   - Bấm vào ô vuông trống bên trái tên mỗi file, nó hiện dấu tick xanh là đã chọn.
   - Hoặc bấm vào chữ **None** màu xanh ở trên, nó đổi thành **All** — bấm **All** là chọn hết tất cả file 1 lần, nhanh nhất.
   - Nếu bạn không thấy ô tick, bấm thẳng vào tên file cũng được.
3. Bấm vào ô **message summary**, gõ đúng 1 dòng: `Upload SignGboard`
4. Bấm nút **Commit** ở trên cùng bên phải. (Nút này mờ là do bạn chưa gõ message hoặc chưa chọn file — gõ message + chọn file xong nó sẽ hiện xanh.)
5. Bấm **Push** ở trên cùng để đẩy lên GitHub. Nếu nó hỏi tài khoản thì nhập username `aenkahonguyen-bot` và **token GitHub** (không phải mật khẩu thường).
6. Nút **Sync Now** chỉ là kéo code mới từ GitHub về máy, không phải để up file lên — đừng nhầm: phải **Commit rồi Push** thì file mới lên GitHub.

## 5. Kiểm tra trên web — file đã lên chưa?
1. Mở Safari, vào repo https://github.com/aenkahonguyen-bot/Banphim, bấm làm mới trang.
2. Bạn phải thấy ở trang chính các thư mục/file: `.github`, `SignGboard.xcodeproj`, `SignGboard`, `Keyboard`, `Shared`, `README.md`.
3. Bấm vào `.github` > `workflows` — bạn phải thấy file `build-ipa.yml` trong đó.
4. Nếu chưa thấy đủ, nghĩa là bạn mới chỉ **Just Save** trong Working Copy mà chưa **Commit + Push** — quay lại bước 4.

## 6. Chạy build lấy IPA
1. Trong repo trên Safari, bấm tab **Actions**.
2. Bấm vào workflow **Build SignGboard IPA** ở bên trái.
3. Bấm **Run workflow** ở bên phải, bấm **Run workflow** lần nữa.
4. Chờ 5–10 phút. Hiện dấu tick xanh là xong. Kéo xuống mục **Artifacts**, tải **SignGboard-unsigned-ipa** về. File tải về là file .zip, giải nén ra sẽ có `SignGboard-unsigned.ipa` trong đó.
5. IPA này là **unsigned** — phải ký lại mới cài được (xem bước 7).

## 7. Ký và cài IPA, đặt làm bàn phím mặc định
1. Mở **ESign** hoặc **SideStore** trên iPhone.
2. Import file `SignGboard-unsigned.ipa`, ký bằng chứng chỉ Apple ID của bạn.
3. Cài xong, mở app **SignGboard**, chọn theme xanh-trắng, chỉnh chiều cao phím.
4. Vào **Cài đặt > Cài đặt chung > Bàn phím > Bàn phím > Thêm bàn phím mới > SignGboard**, bật **Cho phép truy cập đầy đủ**.
5. Kéo **SignGboard** lên đầu danh sách là thành bàn phím mặc định. Khi gõ, giữ nút 🌐 để chuyển qua lại với bàn phím Apple.

## Xử lý lỗi thường gặp
- **Actions không hiện workflow "Build SignGboard IPA", chỉ hiện gợi ý Swift:** file build chưa được GitHub nhận ra. Kiểm tra tên thư mục phải đúng là `.github` (dấu chấm `.`, không phải dấu chấm tròn `•`), file phải đúng tên `build-ipa.yml` (không có dấu chấm thừa ở cuối). Sửa bằng cách: vào repo, bấm vào file sai, bấm `...` > Delete file, rồi bấm **Add file > Create new file**, gõ tên `.github/workflows/build-ipa.yml`, copy nội dung file `build-ipa.yml` ở ngoài cùng dán vào, bấm Commit.
- **Build fail, dấu X đỏ:** bấm vào lần chạy đó, bấm vào ô `build` có dấu X đỏ, kéo xuống bước nào có dấu X đỏ, chụp màn hình dòng lỗi đỏ gửi cho người hướng dẫn. Đừng chạy lại mù — xem lỗi trước đã. Trong v2, lỗi "THIEU Icon-1024.png" đã không còn làm fail build nữa: workflow sẽ tự tạo lại icon rồi build tiếp.
- **Không thấy thư mục `.github` trong Tệp:** vì nó là thư mục ẩn (bắt đầu bằng dấu chấm). Trong Tệp, bấm `...` để hiện file ẩn. Nếu vẫn không thấy, dùng file `build-ipa.yml` ở ngoài cùng để tạo lại như hướng dẫn ở mục trên.
- **Working Copy hỏi "Save as directory" hay "Import as Repository":** luôn chọn **Save as directory**.
- **Push hỏi mật khẩu:** nhập **token GitHub**, không nhập mật khẩu GitHub thường.
