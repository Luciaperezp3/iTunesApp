import SwiftUI

struct SongDetailView: View {
    let song: Song
    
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
                    DetailRow(label: "Duration", value: song.formattedDuration)
                    DetailRow(label: "Price", value: formattedPrice)
                }
            }.padding()
            
        }
        .background(Color("BackgroundColor").ignoresSafeArea())
        .navigationTitle(song.trackName)
        .navigationBarTitleDisplayMode(.inline)
    }
}
