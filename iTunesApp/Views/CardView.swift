import SwiftUI

struct CardView: View {
    let artworkURL: String?
    let trackName: String
    let artistName: String
    let secondaryText: String?
    let primaryGenreName: String?
    let releaseDate: String?
    var fallBackIcon: String = "music.note"
    var useHightResolutionArtwork: Bool = true
    
    private var resolvedArtworkURL: URL? {
        guard let artworkURL, !artworkURL.isEmpty else { return nil }
        let finalString = useHightResolutionArtwork ? artworkURL.replacingOccurrences(of: "100x100bb", with: "600x600bb") : artworkURL
        return URL(string: finalString)
    }
    
    private var formattedReleaseDate: String {
        guard let releaseDate, !releaseDate.isEmpty else { return "Not available" }
        return String(releaseDate.prefix(10))
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            ZStack {
                Color.accentColor.opacity(0.05)
                
                AsyncImage(url: resolvedArtworkURL) { phase in
                    switch phase {
                    case .empty:
                        ZStack {
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color.accentColor)
                            ProgressView().tint(.accentColorSecondary)
                        }
                    case .success(let image):
                        image.resizable()
                            .scaledToFill()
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
            }
            .frame(maxWidth: .infinity, maxHeight: 200)
            .frame(minHeight: 100)
            .clipped()
            .clipShape(RoundedRectangle(cornerRadius: 16))
            
            VStack(alignment: .leading, spacing: 4) {
                Text(trackName)
                    .font(.title2.bold())
                    .foregroundStyle(.accent)
                    .lineLimit(2)
                Text(artistName)
                    .font(.headline)
                    .foregroundStyle(.accentColorSecondary)
                    .lineLimit(2)
                if let secondaryText {
                    Text(secondaryText)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            
            VStack(alignment: .leading, spacing: 6) {
                if let primaryGenreName, !primaryGenreName.isEmpty {
                    HStack(spacing: 4) {
                        Text("Genre: ")
                        Text(primaryGenreName)
                    }.font(Font.subheadline.italic())
                }
                
                if let releaseDate, !releaseDate.isEmpty {
                    HStack(spacing: 4) {
                        Text("Release: ")
                        Text(formattedReleaseDate)
                    }.font(Font.subheadline.italic())
                }
                
            }.frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background {
            RoundedRectangle(cornerRadius: 16)
                .fill(Color("BackgroundColor"))
        }
        .overlay {
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.accentColor, lineWidth: 1)
        }
        .shadow(color: .accentColor.opacity(0.5), radius: 8, x: 0, y: 4)
    }
}

#Preview {
    CardView(
        artworkURL:  "https://is1-ssl.mzstatic.com/.../100x100bb.jpg",
        trackName: "BESO",
        artistName: "ROSALIA & Rauw Alejandro",
        secondaryText: "RR - Single",
        primaryGenreName: "Pop Latino",
        releaseDate: "2023-03-24",
        fallBackIcon: "music.note"
    ).padding()
}
