import Foundation
import UIKit

enum KOMOSViewMode: String, CaseIterable, Identifiable {
    case auto = "auto"
    case iphone = "iphone"
    case ipad = "ipad"
    case director = "director"
    case visuals = "visuals"

    var id: String { rawValue }

    var label: String {
        switch self {
        case .auto: return "Auto (iPhone -> Mobile, iPad -> Pro)"
        case .iphone: return "iPhone Mobile App (/mobile)"
        case .ipad: return "iPad 1:1 Pro DJ Console (/)"
        case .director: return "Stage 4 Director (/director)"
        case .visuals: return "VJ Stage Screen (/visuals)"
        }
    }
}

@MainActor
final class HostConfig: ObservableObject {
    @Published var hostIP: String {
        didSet { UserDefaults.standard.set(hostIP, forKey: "komos_host_ip") }
    }
    @Published var port: String {
        didSet { UserDefaults.standard.set(port, forKey: "komos_host_port") }
    }
    @Published var mode: KOMOSViewMode {
        didSet { UserDefaults.standard.set(mode.rawValue, forKey: "komos_view_mode") }
    }
    @Published var isReachable: Bool = true
    @Published var statusText: String = "Connecting..."

    init() {
        self.hostIP = UserDefaults.standard.string(forKey: "komos_host_ip") ?? "192.168.1.165"
        self.port = UserDefaults.standard.string(forKey: "komos_host_port") ?? "8080"
        let savedMode = UserDefaults.standard.string(forKey: "komos_view_mode") ?? "auto"
        self.mode = KOMOSViewMode(rawValue: savedMode) ?? .auto
    }

    var isPad: Bool {
        UIDevice.current.userInterfaceIdiom == .pad
    }

    var resolvedPath: String {
        switch mode {
        case .auto: return isPad ? "/" : "/mobile"
        case .iphone: return "/mobile"
        case .ipad: return "/"
        case .director: return "/director"
        case .visuals: return "/visuals"
        }
    }

    var targetURL: URL? {
        let cleanHost = hostIP
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .replacingOccurrences(of: "http://", with: "")
            .replacingOccurrences(of: "https://", with: "")
            .trimmingCharacters(in: CharacterSet(charactersIn: "/"))
        let cleanPort = port.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleanHost.isEmpty else { return nil }
        let p = cleanPort.isEmpty ? "8080" : cleanPort
        return URL(string: "http://\(cleanHost):\(p)\(resolvedPath)")
    }

    func checkHealth() async {
        let cleanHost = hostIP.trimmingCharacters(in: .whitespacesAndNewlines)
        let cleanPort = port.trimmingCharacters(in: .whitespacesAndNewlines)
        guard let url = URL(string: "http://\(cleanHost):\(cleanPort.isEmpty ? "8080" : cleanPort)/api/health") else {
            self.isReachable = false
            self.statusText = "Invalid Host Address"
            return
        }
        var req = URLRequest(url: url)
        req.timeoutInterval = 2.5
        do {
            let (data, resp) = try await URLSession.shared.data(for: req)
            if let http = resp as? HTTPURLResponse, http.statusCode == 200 {
                self.isReachable = true
                if let obj = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                   let cnt = obj["track_count"] as? Int {
                    self.statusText = "ONLINE · \(cnt) Tracks Ready"
                } else {
                    self.statusText = "ONLINE · Connected to Host"
                }
            } else {
                self.isReachable = false
                self.statusText = "Host Returned Error"
            }
        } catch {
            self.isReachable = false
            self.statusText = "Offline — Check Wi-Fi & Win11 IP"
        }
    }
}
