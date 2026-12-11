import Foundation

struct Song: Identifiable, Decodable, Equatable {
    // Identificación
    let wrapperType: String?
    let kind: String?
    let trackId: Int
    let artistId: Int?
    let collectionId: Int?
    let collectionArtistId: Int?

    // Nombres
    let trackName: String
    let artistName: String
    let collectionName: String?
    let trackCensoredName: String?
    let collectionCensoredName: String?
    let collectionArtistName: String?

    // URLs
    let artistViewUrl: String?
    let collectionViewUrl: String?
    let collectionArtistViewUrl: String?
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
    let releaseDate: String?  //se cambio de date a string 
    let primaryGenreName: String?
    let trackTimeMillis: Int?
    let collectionExplicitness: String?
    let trackExplicitness: String?
    let discCount: Int?
    let discNumber: Int?
    let trackCount: Int?
    let trackNumber: Int?
    let country: String?
    let isStreamable: Bool?

    var id: Int { trackId }
    
    var formattedDuration: String {
        guard let millis = trackTimeMillis, millis > 0 else { return "No disponible" }
        let totalSeconds = millis / 1000
        let minutes = totalSeconds / 60
        let seconds = totalSeconds % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}
