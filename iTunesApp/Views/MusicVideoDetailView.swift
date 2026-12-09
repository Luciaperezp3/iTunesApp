import SwiftUI
import AVKit

struct MusicVideoDetailView: View {
    let video: MusicVideo
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 10) {
                DetailView(artworkURL: video.artworkUrl100, trackName: video.trackName, artistName: video.artistName, primaryGenreName: video.primaryGenreName, releaseDate: video.releaseDate, fallBackIcon: "play.rectangle")
                
                Divider()
                
                VStack(alignment: .leading, spacing: 10) {
                    Text("Details of music video:")
                        .font(.headline)
                    
                    if let videoURL = video.previewUrl, let url = URL(string: videoURL) {
                        VideoPlayer(player: AVPlayer(url: url))
                            .frame(height: 200)
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                    } else {
                        Text("Vista previa no disponible")
                            .foregroundStyle(.secondary)
                    }
                }
            }.padding()
            
        }
        .background(Color("BackgroundColor").ignoresSafeArea())
        .navigationTitle(video.trackName)
        .navigationBarTitleDisplayMode(.inline)
    }
}
