import UIKit
import AudioToolbox

class KeyboardViewController: UIInputViewController {
    enum CheDo { case chu, so, kyHieu, emoji, clipboard }
    var cheDo: CheDo = .chu
    var shift = false
    var tuHienTai = ""
    var stackChinh: UIStackView!
    var thanhGoiY: UIStackView!
    var timerXoa: Timer?
    var theme: SGTheme { SGSettings.theme }

    let hangChu: [[String]] = [["Q","W","E","R","T","Y","U","I","O","P"],["A","S","D","F","G","H","J","K","L"],["⇧","Z","X","C","V","B","N","M","⌫"],["123","😀","📋","🌐","khoảng trắng","⏎"]]
    let hangSo: [[String]] = [["1","2","3","4","5","6","7","8","9","0"],["-","/",":",";", "(",")","$","&","@","\""],["#+=",".",",","?","!","'","⌫"],["ABC","😀","📋","🌐","khoảng trắng","⏎"]]
    let hangKyHieu: [[String]] = [["[","]","{","}","#","%","^","*","+","="],["_","\\","|","~","<",">","€","£","¥","•"],["123",".",",","?","!","'","⌫"],["ABC","😀","📋","🌐","khoảng trắng","⏎"]]
    let emojis = ["😀","😂","❤️","👍","🙏","🎉","🔥","😍","🥰","😢","😎","🤔","😅","👏","🌸","🎄","🧧","🇻🇳","😊","😴"]
    let bienAm: [String: [String]] = ["a":["à","á","ả","ã","ạ","â","ă"],"e":["è","é","ẻ","ẽ","ẹ","ê"],"i":["ì","í","ỉ","ĩ","ị"],"o":["ò","ó","ỏ","õ","ọ","ô","ơ"],"u":["ù","ú","ủ","ũ","ụ","ư"],"y":["ỳ","ý","ỷ","ỹ","ỵ"],"d":["đ"]]

    override func viewDidLoad() { super.viewDidLoad(); dungBanPhim() }
    override func viewWillAppear(_ animated: Bool) { super.viewWillAppear(animated); dungBanPhim() }
    override func textWillChange(_ textInput: UITextInput?) {}
    override func textDidChange(_ textInput: UITextInput?) { tuHienTai = "" }

    func dungBanPhim() {
        view.subviews.forEach { $0.removeFromSuperview() }
        view.backgroundColor = theme.nenBanPhim
        let tong = UIStackView(); tong.axis = .vertical; tong.spacing = 4; tong.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tong)
        NSLayoutConstraint.activate([tong.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 3), tong.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -3), tong.topAnchor.constraint(equalTo: view.topAnchor, constant: 4), tong.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -4)])
        thanhGoiY = UIStackView(); thanhGoiY.axis = .horizontal; thanhGoiY.spacing = 6; thanhGoiY.distribution = .fillEqually
        thanhGoiY.heightAnchor.constraint(equalToConstant: 32).isActive = true
        tong.addArrangedSubview(thanhGoiY); capNhatGoiY()
        stackChinh = UIStackView(); stackChinh.axis = .vertical; stackChinh.spacing = 6; stackChinh.distribution = .fillEqually
        tong.addArrangedSubview(stackChinh)
        switch cheDo {
        case .chu: themHang(hangChu)
        case .so: themHang(hangSo)
        case .kyHieu: themHang(hangKyHieu)
        case .emoji: themHangEmoji()
        case .clipboard: themHangClipboard()
        }
    }
    func themHang(_ hangs: [[String]]) {
        for h in hangs {
            let row = UIStackView(); row.axis = .horizontal; row.spacing = 6; row.distribution = .fillEqually
            for t in h { row.addArrangedSubview(phim(t)) }
            stackChinh.addArrangedSubview(row)
        }
    }
    func themHangEmoji() {
        var i = 0
        while i < emojis.count {
            let row = UIStackView(); row.axis = .horizontal; row.spacing = 6; row.distribution = .fillEqually
            for _ in 0..<5 { if i < emojis.count { row.addArrangedSubview(phim(emojis[i])); i += 1 } }
            stackChinh.addArrangedSubview(row)
        }
        let row = UIStackView(); row.axis = .horizontal; row.spacing = 6; row.distribution = .fillEqually
        row.addArrangedSubview(phim("ABC")); row.addArrangedSubview(phim("🌐")); row.addArrangedSubview(phim("khoảng trắng")); row.addArrangedSubview(phim("⏎"))
        stackChinh.addArrangedSubview(row)
    }
    func themHangClipboard() {
        let ds = ClipboardStore.doc()
        if ds.isEmpty {
            let l = UILabel(); l.text = "Chưa có gì trong clipboard. Copy 1 đoạn văn bản rồi mở lại."; l.numberOfLines = 0; l.textAlignment = .center; l.font = .systemFont(ofSize: 14)
            stackChinh.addArrangedSubview(l)
        } else {
            for s in ds { let b = phim("📋 " + String(s.prefix(28))); stackChinh.addArrangedSubview(b) }
        }
        let row = UIStackView(); row.axis = .horizontal; row.spacing = 6; row.distribution = .fillEqually
        row.addArrangedSubview(phim("ABC")); row.addArrangedSubview(phim("🌐")); row.addArrangedSubview(phim("khoảng trắng"))
        stackChinh.addArrangedSubview(row)
        if let cp = UIPasteboard.general.string, !cp.isEmpty { ClipboardStore.luu(cp) }
    }
    func phim(_ t: String) -> UIButton {
        let b = UIButton(type: .system)
        let hien = t == "khoảng trắng" ? "khoảng trắng" : t
        b.setTitle(hien, for: .normal)
        b.titleLabel?.font = .systemFont(ofSize: t.count > 2 ? 13 : 18, weight: .medium)
        let chucNang = ["⇧","⌫","123","ABC","#+=","🌐","⏎"].contains(t)
        b.backgroundColor = chucNang ? theme.phimChucNang : theme.nenPhim
        b.setTitleColor(theme.chuPhim, for: .normal)
        b.layer.cornerRadius = 10
        b.heightAnchor.constraint(greaterThanOrEqualToConstant: CGFloat(SGSettings.keyHeight)).isActive = true
        b.addTarget(self, action: #selector(bamPhim(_:)), for: .touchUpInside)
        let dai = UILongPressGestureRecognizer(target: self, action: #selector(giuPhim(_:)))
        dai.minimumPressDuration = 0.45; b.addGestureRecognizer(dai)
        return b
    }
    func capNhatGoiY() {
        thanhGoiY.arrangedSubviews.forEach { $0.removeFromSuperview() }
        let ds: [String]
        if SGSettings.predictive && !tuHienTai.isEmpty { ds = PredictiveEngine.goiY(cho: tuHienTai) } else { ds = ["SignGboard", "Xin chào", "Cảm ơn"] }
        for s in ds {
            let b = UIButton(type: .system); b.setTitle(s, for: .normal); b.setTitleColor(theme.mauChinh, for: .normal)
            b.titleLabel?.font = .systemFont(ofSize: 14); b.addTarget(self, action: #selector(bamGoiY(_:)), for: .touchUpInside)
            thanhGoiY.addArrangedSubview(b)
        }
    }
    @objc func bamGoiY(_ s: UIButton) {
        guard let t = s.titleLabel?.text else { return }
        for _ in tuHienTai { textDocumentProxy.deleteBackward() }
        textDocumentProxy.insertText(t + " "); tuHienTai = ""; capNhatGoiY(); phanHoi()
    }
    @objc func giuPhim(_ g: UILongPressGestureRecognizer) {
        if g.state == .ended || g.state == .cancelled { timerXoa?.invalidate(); timerXoa = nil; return }
        guard g.state == .began, let b = g.view as? UIButton, let t = b.titleLabel?.text else { return }
        let key = t.lowercased()
        if t == "⌫" {
            timerXoa = Timer.scheduledTimer(withTimeInterval: 0.08, repeats: true) { [weak self] _ in self?.textDocumentProxy.deleteBackward() }
            return
        }
        if let ds = bienAm[key] {
            thanhGoiY.arrangedSubviews.forEach { $0.removeFromSuperview() }
            for s in ds {
                let nb = UIButton(type: .system); nb.setTitle(s, for: .normal); nb.setTitleColor(theme.mauChinh, for: .normal)
                nb.titleLabel?.font = .boldSystemFont(ofSize: 17); nb.addTarget(self, action: #selector(bamBienAm(_:)), for: .touchUpInside)
                thanhGoiY.addArrangedSubview(nb)
            }
        }
    }
    @objc func bamBienAm(_ s: UIButton) {
        guard let t = s.titleLabel?.text else { return }
        textDocumentProxy.insertText(t); tuHienTai.append(t); capNhatGoiY()
    }
    @objc func bamPhim(_ s: UIButton) {
        timerXoa?.invalidate()
        guard let t = s.titleLabel?.text else { return }
        phanHoi()
        switch t {
        case "⌫": textDocumentProxy.deleteBackward(); if !tuHienTai.isEmpty { tuHienTai.removeLast() }
        case "⏎": textDocumentProxy.insertText("\n"); tuHienTai = ""
        case "⇧": shift.toggle(); dungBanPhim()
        case "123": cheDo = .so; dungBanPhim()
        case "#+=": cheDo = .kyHieu; dungBanPhim()
        case "ABC": cheDo = .chu; dungBanPhim()
        case "🌐": advanceToNextInputMode()
        case "khoảng trắng": textDocumentProxy.insertText(" "); tuHienTai = ""
        default:
            if t.hasPrefix("📋 ") {
                textDocumentProxy.insertText(String(t.dropFirst(3))); tuHienTai = ""; capNhatGoiY(); return
            }
            if t == "😀" { cheDo = .emoji; dungBanPhim(); return }
            if t == "📋" { cheDo = .clipboard; dungBanPhim(); return }
            if emojis.contains(t) { textDocumentProxy.insertText(t); return }
            if cheDo == .so || cheDo == .kyHieu { textDocumentProxy.insertText(t); tuHienTai = ""; return }
            let chuThuong = t.lowercased()
            if SGSettings.telex, let moi = TelexEngine.ketHop(tu: tuHienTai, phim: chuThuong) {
                textDocumentProxy.deleteBackward(); textDocumentProxy.insertText(moi)
                tuHienTai.removeLast(); tuHienTai.append(moi)
            } else {
                let vietHoa = shift || (SGSettings.autoCap && tuHienTai.isEmpty)
                let ch = vietHoa ? t : chuThuong
                textDocumentProxy.insertText(ch); tuHienTai.append(ch)
                if shift { shift = false; dungBanPhim() }
            }
        }
        capNhatGoiY()
    }
    func phanHoi() {
        if SGSettings.haptic { UIImpactFeedbackGenerator(style: .light).impactOccurred() }
        if SGSettings.sound { AudioServicesPlaySystemSound(1104) }
    }
}
