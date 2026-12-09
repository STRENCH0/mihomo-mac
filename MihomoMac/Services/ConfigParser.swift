import Foundation
import Yams

enum ConfigParserError: LocalizedError {
    case invalidYAML(String)
    case fileReadError(String)
    case invalidWiFiProxySelections
    case invalidWiFiProxyDefault

    var errorDescription: String? {
        switch self {
        case .invalidYAML(let detail):
            return "Invalid YAML: \(detail)"
        case .fileReadError(let detail):
            return "Cannot read config file: \(detail)"
        case .invalidWiFiProxySelections:
            return "Expected x-mihomo-mac.wifi to map Wi-Fi names to proxy group and member names."
        case .invalidWiFiProxyDefault:
            return "Expected x-mihomo-mac.default to map proxy group names to member names."
        }
    }
}

enum ConfigParser {

    static func parse(fileURL: URL) throws -> MihomoConfig {
        let content: String
        do {
            content = try String(contentsOf: fileURL, encoding: .utf8)
        } catch {
            throw ConfigParserError.fileReadError(error.localizedDescription)
        }
        return try parse(yaml: content)
    }

    static func parse(yaml: String) throws -> MihomoConfig {
        let dict: [String: Any]
        do {
            let parsed = try Yams.load(yaml: yaml)
            dict = parsed as? [String: Any] ?? [:]
        } catch {
            throw ConfigParserError.invalidYAML(error.localizedDescription)
        }

        return MihomoConfig(
            externalController: dict["external-controller"] as? String
                ?? MihomoConfig.defaultExternalController,
            secret: dict["secret"] as? String ?? "",
            mixedPort: dict["mixed-port"] as? Int
                ?? MihomoConfig.defaultMixedPort,
            port: dict["port"] as? Int ?? 0,
            socksPort: dict["socks-port"] as? Int ?? 0,
            mode: dict["mode"] as? String ?? "rule",
            wifiProxySelections: try parseWiFiProxySelections(dict["x-mihomo-mac"])
        )
    }

    static func parseWiFiProxySelections(_ extensionBlock: Any?) throws -> WiFiProxySelections {
        guard let extensionBlock else { return WiFiProxySelections() }
        guard let fields = extensionBlock as? [String: Any] else {
            throw ConfigParserError.invalidWiFiProxySelections
        }

        var rules = WiFiProxySelections()
        if let wifi = fields["wifi"] {
            guard let selections = wifi as? [String: [String: String]],
                  selections.allSatisfy({ ssid, groups in
                      !ssid.isEmpty && ssid.utf8.count <= 32 && isValidWiFiSelection(groups)
                  }) else {
                throw ConfigParserError.invalidWiFiProxySelections
            }
            rules.bySSID = selections
        }
        if let fallback = fields["default"] {
            guard let selection = fallback as? [String: String], isValidWiFiSelection(selection) else {
                throw ConfigParserError.invalidWiFiProxyDefault
            }
            rules.fallback = selection
        }
        return rules
    }

    private static func isValidWiFiSelection(_ selection: [String: String]) -> Bool {
        !selection.isEmpty && selection.allSatisfy { !$0.key.isEmpty && !$0.value.isEmpty }
    }
}
