import Foundation

struct MihomoConfig {
    let externalController: String
    let secret: String
    let mixedPort: Int
    let port: Int
    let socksPort: Int
    let mode: String
    var wifiProxySelections = WiFiProxySelections()

    static let defaultExternalController = "127.0.0.1:9090"
    static let defaultMixedPort = 7890

    var apiBaseURL: URL? {
        let host = externalController.replacingOccurrences(of: "0.0.0.0", with: "127.0.0.1")
        return URL(string: "http://\(host)")
    }
}

struct WiFiProxySelections {
    var bySSID: [String: [String: String]] = [:]
    var fallback: [String: String]?

    var isEmpty: Bool { bySSID.isEmpty && fallback == nil }

    func selection(for ssid: String?) -> [String: String]? {
        guard let ssid, !ssid.isEmpty else { return nil }
        return bySSID[ssid] ?? fallback
    }
}
