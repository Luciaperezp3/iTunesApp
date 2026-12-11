import Foundation

enum Country: String, CaseIterable {
    case spain = "ES"
    case usa = "US"
    case japan = "JP"
    case unitedKingdom = "GB"
    case mexico = "MX"
    case france = "FR"
    case germany = "DE"
    case italy = "IT"
    case portugal = "PT"
    case argentina = "AR"
    case brazil = "BR"

    var name: String {
        switch self {
            case .spain:         return "🇪🇸 Spain"
            case .usa:           return "🇺🇸 United States"
            case .japan:         return "🇯🇵 Japan"
            case .unitedKingdom: return "🇬🇧 United Kingdom"
            case .mexico:        return "🇲🇽 Mexico"
            case .france:        return "🇫🇷 France"
            case .germany:       return "🇩🇪 Germany"
            case .italy:         return "🇮🇹 Italy"
            case .portugal:      return "🇵🇹 Portugal"
            case .argentina:     return "🇦🇷 Argentina"
            case .brazil:        return "🇧🇷 Brazil"

        }
    }
}
