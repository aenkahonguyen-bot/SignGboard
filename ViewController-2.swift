import UIKit

class ViewController: UIViewController {
    let scroll = UIScrollView()
    let stack = UIStackView()
    var previewLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "SignGboard"
        view.backgroundColor = .white
        let grad = CAGradientLayer()
        grad.colors = [UIColor(red: 0.85, green: 0.92, blue: 1.0, alpha: 1).cgColor, UIColor.white.cgColor]
        grad.frame = view.bounds
        view.layer.insertSublayer(grad, at: 0)
        scroll.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .vertical; stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scroll); scroll.addSubview(stack)
        NSLayoutConstraint.activate([
            scroll.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scroll.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scroll.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scroll.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            stack.topAnchor.constraint(equalTo: scroll.topAnchor, constant: 16),
            stack.leadingAnchor.constraint(equalTo: scroll.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: scroll.trailingAnchor, constant: -16),
            stack.bottomAnchor.constraint(equalTo: scroll.bottomAnchor, constant: -24),
            stack.widthAnchor.constraint(equalTo: scroll.widthAnchor, constant: -32)
        ])
        themCardChao(); themCardTheme(); themCardCaiDat(); themCardXemTruoc(); themCardHuongDan()
    }
    override func viewWillAppear(_ animated: Bool) { super.viewWillAppear(animated); capNhatXemTruoc() }

    func card(_ title: String) -> UIStackView {
        let v = UIStackView(); v.axis = .vertical; v.spacing = 10
        v.backgroundColor = .white; v.layer.cornerRadius = 20; v.isLayoutMarginsRelativeArrangement = true
        v.directionalLayoutMargins = NSDirectionalEdgeInsets(top: 16, leading: 16, bottom: 16, trailing: 16)
        v.layer.shadowColor = UIColor(red: 0.1, green: 0.45, blue: 1.0, alpha: 0.15).cgColor
        v.layer.shadowOpacity = 1; v.layer.shadowRadius = 12; v.layer.shadowOffset = CGSize(width: 0, height: 4)
        let lb = UILabel(); lb.text = title; lb.font = .boldSystemFont(ofSize: 17)
        lb.textColor = UIColor(red: 0.08, green: 0.16, blue: 0.35, alpha: 1)
        v.addArrangedSubview(lb); stack.addArrangedSubview(v); return v
    }
    func moTa(_ s: String) -> UILabel { let l = UILabel(); l.text = s; l.numberOfLines = 0; l.font = .systemFont(ofSize: 14); l.textColor = .darkGray; return l }

    func themCardChao() {
        let c = card("SignGboard — Bàn phím của bạn")
        c.addArrangedSubview(moTa("Bàn phím tiếng Việt kiểu Laban Key / Gboard: gõ Telex, gợi ý từ, emoji, clipboard, giao diện bo tròn, xanh - trắng làm chủ đạo."))
        let b = nut("Mở Cài đặt iPhone để bật bàn phím", mau: SGSettings.theme.mauChinh)
        b.addTarget(self, action: #selector(moCaiDat), for: .touchUpInside); c.addArrangedSubview(b)
    }
    func nut(_ t: String, mau: UIColor) -> UIButton {
        let b = UIButton(type: .system); b.setTitle(t, for: .normal); b.setTitleColor(.white, for: .normal)
        b.titleLabel?.font = .boldSystemFont(ofSize: 15); b.backgroundColor = mau; b.layer.cornerRadius = 14
        b.heightAnchor.constraint(equalToConstant: 48).isActive = true; return b
    }
    @objc func moCaiDat() {
        if let url = URL(string: UIApplication.openSettingsURLString) { UIApplication.shared.open(url) }
    }
    func themCardTheme() {
        let c = card("Chủ đề")
        let row = UIStackView(); row.axis = .horizontal; row.spacing = 10; row.distribution = .fillEqually
        for th in SGTheme.allCases {
            let b = UIButton(type: .system); b.setTitle(th.ten, for: .normal); b.setTitleColor(.white, for: .normal)
            b.titleLabel?.font = .boldSystemFont(ofSize: 13); b.backgroundColor = th.mauChinh; b.layer.cornerRadius = 14
            b.heightAnchor.constraint(equalToConstant: 44).isActive = true
            b.accessibilityIdentifier = th.rawValue
            b.addTarget(self, action: #selector(chonTheme(_:)), for: .touchUpInside)
            row.addArrangedSubview(b)
        }
        c.addArrangedSubview(row)
        c.addArrangedSubview(moTa("Chủ đề mặc định: Xanh - Trắng. Đổi xong mở bàn phím lên là thấy ngay."))
    }
    @objc func chonTheme(_ s: UIButton) {
        if let id = s.accessibilityIdentifier, let th = SGTheme(rawValue: id) {
            SGSettings.theme = th; capNhatXemTruoc()
            bao("Đã chọn chủ đề \(th.ten)")
        }
    }
    func themCardCaiDat() {
        let c = card("Cài đặt bàn phím")
        c.addArrangedSubview(hangSlider("Chiều cao phím", giaTri: Float(SGSettings.keyHeight), min: 40, max: 62, action: #selector(doiChieuCao(_:))))
        c.addArrangedSubview(hangSwitch("Rung khi bấm phím", bat: SGSettings.haptic, action: #selector(doiRung(_:))))
        c.addArrangedSubview(hangSwitch("Âm thanh khi bấm phím", bat: SGSettings.sound, action: #selector(doiAm(_:))))
        c.addArrangedSubview(hangSwitch("Tự viết hoa đầu câu", bat: SGSettings.autoCap, action: #selector(doiHoa(_:))))
        c.addArrangedSubview(hangSwitch("Gợi ý từ tiếng Việt", bat: SGSettings.predictive, action: #selector(doiGoiY(_:))))
        c.addArrangedSubview(hangSwitch("Gõ Telex (s f r x j, aa = â, dd = đ)", bat: SGSettings.telex, action: #selector(doiTelex(_:))))
    }
    func hangSlider(_ t: String, giaTri: Float, min: Float, max: Float, action: Selector) -> UIStackView {
        let v = UIStackView(); v.axis = .vertical; v.spacing = 6
        let l = UILabel(); l.text = t; l.font = .systemFont(ofSize: 15); v.addArrangedSubview(l)
        let s = UISlider(); s.minimumValue = min; s.maximumValue = max; s.value = giaTri
        s.addTarget(self, action: action, for: .valueChanged); v.addArrangedSubview(s); return v
    }
    func hangSwitch(_ t: String, bat: Bool, action: Selector) -> UIStackView {
        let v = UIStackView(); v.axis = .horizontal; v.spacing = 8
        let l = UILabel(); l.text = t; l.font = .systemFont(ofSize: 15); l.numberOfLines = 0
        let sw = UISwitch(); sw.isOn = bat; sw.addTarget(self, action: action, for: .valueChanged)
        v.addArrangedSubview(l); v.addArrangedSubview(sw); return v
    }
    @objc func doiChieuCao(_ s: UISlider) { SGSettings.keyHeight = Double(s.value); capNhatXemTruoc() }
    @objc func doiRung(_ s: UISwitch) { SGSettings.haptic = s.isOn }
    @objc func doiAm(_ s: UISwitch) { SGSettings.sound = s.isOn }
    @objc func doiHoa(_ s: UISwitch) { SGSettings.autoCap = s.isOn }
    @objc func doiGoiY(_ s: UISwitch) { SGSettings.predictive = s.isOn }
    @objc func doiTelex(_ s: UISwitch) { SGSettings.telex = s.isOn }
    func themCardXemTruoc() {
        let c = card("Xem trước")
        previewLabel.text = "Xin chào  •  SignGboard"; previewLabel.textAlignment = .center
        previewLabel.font = .boldSystemFont(ofSize: 16); previewLabel.numberOfLines = 0
        previewLabel.backgroundColor = SGSettings.theme.nenBanPhim; previewLabel.layer.cornerRadius = 14
        previewLabel.layer.masksToBounds = true; previewLabel.heightAnchor.constraint(equalToConstant: 64).isActive = true
        c.addArrangedSubview(previewLabel)
    }
    func capNhatXemTruoc() {
        previewLabel.backgroundColor = SGSettings.theme.nenBanPhim
        previewLabel.textColor = SGSettings.theme.chuPhim
        previewLabel.text = "Xin chào  •  Chủ đề: \(SGSettings.theme.ten)  •  Cao phím: \(Int(SGSettings.keyHeight))"
    }
    func themCardHuongDan() {
        let c = card("Bật bàn phím & đặt làm mặc định")
        c.addArrangedSubview(moTa("1. Cài đặt > Cài đặt chung > Bàn phím > Bàn phím > Thêm bàn phím mới > SignGboard.\n2. Bấm vào SignGboard, bật \"Cho phép truy cập đầy đủ\" để dùng clipboard và đồng bộ cài đặt.\n3. Muốn làm mặc định: ở màn hình Bàn phím, bấm Sửa, kéo SignGboard lên đầu danh sách.\n4. Khi gõ, giữ nút 🌐 để đổi qua lại với bàn phím Apple."))
        let b = nut("Xem hướng dẫn đầy đủ trong HUONG-DAN-GITHUB.md", mau: .systemGray)
        b.addTarget(self, action: #selector(hienHuongDan), for: .touchUpInside); c.addArrangedSubview(b)
    }
    @objc func hienHuongDan() { bao("Mở file HUONG-DAN-GITHUB.md trong repo GitHub của bạn để xem từng bước có hình mô tả.") }
    func bao(_ s: String) {
        let a = UIAlertController(title: "SignGboard", message: s, preferredStyle: .alert)
        a.addAction(UIAlertAction(title: "OK", style: .default)); present(a, animated: true)
    }
}
