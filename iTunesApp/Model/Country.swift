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
        case .spain:         return "🇪🇸 España"
        case .usa:           return "🇺🇸 Estados Unidos"
        case .japan:         return "🇯🇵 Japón"
        case .unitedKingdom: return "🇬🇧 Reino Unido"
        case .mexico:        return "🇲🇽 México"
        case .france:        return "🇫🇷 Francia"
        case .germany:       return "🇩🇪 Alemania"
        case .italy:         return "🇮🇹 Italia"
        case .portugal:      return "🇵🇹 Portugal"
        case .argentina:     return "🇦🇷 Argentina"
        case .brazil:        return "🇧🇷 Brasil"

        }
    }
}
