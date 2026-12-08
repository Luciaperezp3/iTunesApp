import SwiftUI

struct SongDetailView: View {
    let song: Song
    
    private var formattedDuration: String {
        guard let millis = song.trackTimeMillis, millis > 0 else { return "No disponible" }
        
        let totalSeconds = millis / 1000
        let minutes = totalSeconds / 60
        let seconds = totalSeconds % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
    
    private var formattedPrice: String {
        guard let price = song.trackPrice else { return "No disponible" }
        let currency = song.currency ?? ""
        return "\(String(format: "%.2f", price)) \(currency)".trimmingCharacters(in: .whitespaces)
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 10) {
                DetailView(artworkURL: song.artworkUrl100, trackName: song.trackName, artistName: song.artistName, primaryGenreName: song.primaryGenreName, releaseDate: song.releaseDate, fallBackIcon: "music.note")
                
                Divider()
                
                VStack(alignment: .leading, spacing: 10) {
                    Text("Details of song:")
                        .font(.headline)
                    
                    DetailRow(label: "Album", value: song.collectionName ?? "No disponible")
                    DetailRow(label: "Duration", value: formattedDuration)
                    DetailRow(label: "Price", value: formattedPrice)
                }
            }.padding()
            
        }
        .background(Color("BackgroundColor").ignoresSafeArea())
        .navigationTitle(song.trackName)
        .navigationBarTitleDisplayMode(.inline)
    }
}
