import UIKit

// MARK: - Cài đặt chung (App + Keyboard Extension dùng chung qua App Groups)
enum SGTheme: String, CaseIterable {
    case blue = "blue", dark = "dark", pink = "pink", green = "green"
    var ten: String {
        switch self { case .blue: return "Xanh - Trắng"; case .dark: return "Đen"; case .pink: return "Hồng"; case .green: return "Xanh lá" }
    }
    var nenBanPhim: UIColor {
        switch self { case .blue: return UIColor(red: 0.85, green: 0.92, blue: 1.0, alpha: 1)
        case .dark: return UIColor(red: 0.13, green: 0.14, blue: 0.18, alpha: 1)
        case .pink: return UIColor(red: 1.0, green: 0.90, blue: 0.93, alpha: 1)
        case .green: return UIColor(red: 0.88, green: 0.96, blue: 0.90, alpha: 1) }
    }
    var nenPhim: UIColor {
        switch self { case .blue: return .white; case .dark: return UIColor(red: 0.28, green: 0.29, blue: 0.34, alpha: 1)
        case .pink: return .white; case .green: return .white }
    }
    var chuPhim: UIColor {
        switch self { case .blue, .pink, .green: return UIColor(red: 0.08, green: 0.16, blue: 0.35, alpha: 1)
        case .dark: return .white }
    }
    var phimChucNang: UIColor {
        switch self { case .blue: return UIColor(red: 0.78, green: 0.86, blue: 1.0, alpha: 1)
        case .dark: return UIColor(red: 0.22, green: 0.23, blue: 0.28, alpha: 1)
        case .pink: return UIColor(red: 1.0, green: 0.80, blue: 0.85, alpha: 1)
        case .green: return UIColor(red: 0.75, green: 0.90, blue: 0.78, alpha: 1) }
    }
    var mauChinh: UIColor {
        switch self { case .blue: return UIColor(red: 0.10, green: 0.45, blue: 1.0, alpha: 1)
        case .dark: return UIColor(red: 0.20, green: 0.55, blue: 1.0, alpha: 1)
        case .pink: return UIColor(red: 0.95, green: 0.35, blue: 0.60, alpha: 1)
        case .green: return UIColor(red: 0.10, green: 0.65, blue: 0.35, alpha: 1) }
    }
}

struct SGSettings {
    static let suiteName = "group.com.hoang.signgboard"
    static func defaults() -> UserDefaults { UserDefaults(suiteName: suiteName) ?? .standard }
    static var theme: SGTheme {
        get { SGTheme(rawValue: defaults().string(forKey: "theme") ?? "blue") ?? .blue }
        set { defaults().set(newValue.rawValue, forKey: "theme") }
    }
    static var keyHeight: Double {
        get { let v = defaults().double(forKey: "keyHeight"); return v == 0 ? 48 : v }
        set { defaults().set(newValue, forKey: "keyHeight") }
    }
    static var haptic: Bool { get { defaults().object(forKey: "haptic") == nil ? true : defaults().bool(forKey: "haptic") } set { defaults().set(newValue, forKey: "haptic") } }
    static var sound: Bool { get { defaults().bool(forKey: "sound") } set { defaults().set(newValue, forKey: "sound") } }
    static var autoCap: Bool { get { defaults().object(forKey: "autoCap") == nil ? true : defaults().bool(forKey: "autoCap") } set { defaults().set(newValue, forKey: "autoCap") } }
    static var predictive: Bool { get { defaults().object(forKey: "predictive") == nil ? true : defaults().bool(forKey: "predictive") } set { defaults().set(newValue, forKey: "predictive") } }
    static var telex: Bool { get { defaults().object(forKey: "telex") == nil ? true : defaults().bool(forKey: "telex") } set { defaults().set(newValue, forKey: "telex") } }
}

// MARK: - Gõ Telex
struct TelexEngine {
    static let dau: [String: [String: String]] = [
        "a": ["s":"á","f":"à","r":"ả","x":"ã","j":"ạ"],
        "ă": ["s":"ắ","f":"ằ","r":"ẳ","x":"ẵ","j":"ặ"],
        "â": ["s":"ấ","f":"ầ","r":"ẩ","x":"ẫ","j":"ậ"],
        "e": ["s":"é","f":"è","r":"ẻ","x":"ẽ","j":"ẹ"],
        "ê": ["s":"ế","f":"ề","r":"ể","x":"ễ","j":"ệ"],
        "i": ["s":"í","f":"ì","r":"ỉ","x":"ĩ","j":"ị"],
        "o": ["s":"ó","f":"ò","r":"ỏ","x":"õ","j":"ọ"],
        "ô": ["s":"ố","f":"ồ","r":"ổ","x":"ỗ","j":"ộ"],
        "ơ": ["s":"ớ","f":"ờ","r":"ở","x":"ỡ","j":"ợ"],
        "u": ["s":"ú","f":"ù","r":"ủ","x":"ũ","j":"ụ"],
        "ư": ["s":"ứ","f":"ừ","r":"ử","x":"ữ","j":"ự"],
        "y": ["s":"ý","f":"ỳ","r":"ỷ","x":"ỹ","j":"ỵ"]
    ]
    static let hinh: [String: String] = ["aa":"â","aw":"ă","oo":"ô","ow":"ơ","uw":"ư","ee":"ê","dd":"đ"]
    // Trả về ký tự mới thay cho ký tự cuối của từ, hoặc nil nếu phím không phải Telex
    static func ketHop(tu: String, phim: String) -> String? {
        guard let cuoi = tu.last else { return nil }
        let c = String(cuoi)
        if let moi = hinh[c + phim] { return moi }
        if let bang = dau[c], let moi = bang[phim] { return moi }
        if c == "d" && phim == "d" { return "đ" }
        return nil
    }
    static func boDau(_ s: String) -> String {
        let m: [Character: Character] = ["á":"a","à":"a","ả":"a","ã":"a","ạ":"a","ắ":"ă","ằ":"ă","ẳ":"ă","ẵ":"ă","ặ":"ă","ấ":"â","ầ":"â","ẩ":"â","ẫ":"â","ậ":"â","é":"e","è":"e","ẻ":"e","ẽ":"e","ẹ":"e","ế":"ê","ề":"ê","ể":"ê","ễ":"ê","ệ":"ê","í":"i","ì":"i","ỉ":"i","ĩ":"i","ị":"i","ó":"o","ò":"o","ỏ":"o","õ":"o","ọ":"o","ố":"ô","ồ":"ô","ổ":"ô","ỗ":"ô","ộ":"ô","ớ":"ơ","ờ":"ơ","ở":"ơ","ỡ":"ơ","ợ":"ơ","ú":"u","ù":"u","ủ":"u","ũ":"u","ụ":"u","ứ":"ư","ừ":"ư","ử":"ư","ữ":"ư","ự":"ư","ý":"y","ỳ":"y","ỷ":"y","ỹ":"y","ỵ":"y","đ":"d"]
        return String(s.map { m[$0] ?? $0 })
    }
}

// MARK: - Gợi ý từ tiếng Việt
struct PredictiveEngine {
    static let tuDien = ["xin","chào","cảm","ơn","anh","em","bạn","mình","hôm","nay","ngày","mai","yêu","thương","gia","đình","hạnh","phúc","tết","xuân","năm","mới","chúc","mừng","bình","an","may","mắn","tài","lộc","sức","khỏe","vui","vẻ","đẹp","tốt","nhanh","chậm","đi","về","ăn","uống","ngủ","chơi","học","làm","việc","tiền","nhà","xe","điện","thoại","máy","tính","trời","mưa","nắng","gió","biển","núi","sông","cây","hoa","trái","ngon","thơm","sạch","mới","cũ","lớn","nhỏ","cao","thấp","dài","ngắn","đỏ","xanh","trắng","vàng","hồng","tím","đen"]
    static func goiY(cho tienTo: String) -> [String] {
        let t = tienTo.lowercased()
        guard t.count >= 1 else { return [] }
        let khongDau = TelexEngine.boDau(t)
        return tuDien.filter { $0.hasPrefix(t) || TelexEngine.boDau($0).hasPrefix(khongDau) }.prefix(3).map { String($0) }
    }
}

// MARK: - Lịch sử clipboard
struct ClipboardStore {
    static func luu(_ s: String) {
        var ds = SGSettings.defaults().stringArray(forKey: "clipboardHistory") ?? []
        ds.removeAll { $0 == s }; ds.insert(s, at: 0); ds = Array(ds.prefix(10))
        SGSettings.defaults().set(ds, forKey: "clipboardHistory")
    }
    static func doc() -> [String] { SGSettings.defaults().stringArray(forKey: "clipboardHistory") ?? [] }
}
