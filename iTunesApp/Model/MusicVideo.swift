import Foundation

struct MusicVideo: Identifiable, Decodable, Equatable {
    // Identificación
    let wrapperType: String?
    let kind: String?
    let trackId: Int
    let artistId: Int?

    // Nombres
    let trackName: String
    let artistName: String
    let trackCensoredName: String?

    // URLs
    let artistViewUrl: String?
    let trackViewUrl: String?
    let previewUrl: String?
    let artworkUrl30: String?
    let artworkUrl60: String?
    let artworkUrl100: String?

    // Precio
    let collectionPrice: Double?
    let trackPrice: Double?
    let currency: String?

    // Info del track
    let releaseDate: String?    //cambio de date a string
    let primaryGenreName: String?
    let trackTimeMillis: Int?
    let collectionExplicitness: String?
    let trackExplicitness: String?
    let country: String?

    var id: Int { trackId }
    
    var formattedDuration: String {
        guard let millis = trackTimeMillis, millis > 0 else { return "No disponible" }
        let totalSeconds = millis / 1000
        let minutes = totalSeconds / 60
        let seconds = totalSeconds % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}
