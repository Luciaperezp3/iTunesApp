import SwiftUI

struct CardView: View {
    let artworkURL: String?
    let trackName: String
    let artistName: String
    let primaryGenreName: String
    let releaseDate: String
    var fallBackIcon: String = "music.note"
    
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            AsyncImage(url: URL(string: artworkURL ?? "")) { phase in
                switch phase {
                case .empty:
                    ZStack {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.accentColor)
                        ProgressView()
                    }
                case .success(let image):
                    image.resizable()
                        .scaledToFill()
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                case .failure:
                    ZStack {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.accentColor)
                        Image(systemName: fallBackIcon).font(.largeTitle)
                            .foregroundStyle(.accentColorSecondary)
                    }
                @unknown default:
                    EmptyView()
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: 180)
            .clipped()
            
            VStack(alignment: .leading, spacing: 4) {
                Text(trackName)
                    .font(.title.bold())
                    .foregroundStyle(.accent)
                    .lineLimit(2)
                Text(artistName)
                    .font(.headline)
                    .foregroundStyle(.accentColorSecondary)
                    .lineLimit(2)
            }
            
            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 4) {
                    Text("Genre: ")
                    Text(primaryGenreName)
                }.font(Font.subheadline.italic())
                
                HStack(spacing: 4) {
                    Text("Release: ")
                    Text(releaseDate)
                }.font(Font.subheadline.italic())
            }
        }
        .padding(14)
        .frame(maxWidth: 360)
        .background {
            RoundedRectangle(cornerRadius: 16)
                .fill(.regularMaterial)
                .shadow(color: .black.opacity(0.5), radius: 8, x: 0, y: 4)
        }
    }
}

#Preview {
    CardView(
        artworkURL:  "https://is1-ssl.mzstatic.com/.../100x100bb.jpg",
        trackName: "BESO",
        artistName: "ROSALIA & Rauw Alejandro",
        primaryGenreName: "Pop Latino",
        releaseDate: "2023-03-24",
        fallBackIcon: "music.note"
    ).padding()
}
