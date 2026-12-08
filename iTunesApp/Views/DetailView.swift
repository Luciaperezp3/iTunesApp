import SwiftUI

struct DetailView: View {
    let artworkURL: String?
    let trackName: String
    let artistName: String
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
        guard let releaseDate, !releaseDate.isEmpty else { return "" }
        
        let isoFormatter = ISO8601DateFormatter()
        isoFormatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        let standardISOFormatter = ISO8601DateFormatter()
        
        if let date = isoFormatter.date(from: releaseDate) ?? standardISOFormatter.date(from: releaseDate) {
            let outputFormatter = DateFormatter()
            outputFormatter.dateFormat = "yyyy-MM-dd"
            return outputFormatter.string(from: date)
        }
        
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
                            .scaledToFit()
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
            .frame(maxWidth: .infinity)
            .frame(height: 250)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            
            VStack(alignment: .leading, spacing: 4) {
                Text(trackName)
                    .font(.title.bold())
                    .foregroundStyle(.accent)
                    .lineLimit(2)
                Text(artistName)
                    .font(.title3)
                    .foregroundStyle(.accentColorSecondary)
                    .lineLimit(2)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            
            VStack(alignment: .leading, spacing: 6) {
                DetailRow(label: "Genre", value: primaryGenreName ?? "No disponible")
                DetailRow(label: "Release date", value: formattedReleaseDate)
            }
        }

    }
}

struct DetailRow: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack (alignment: .top, spacing: 6) {
            Text("\(label):")
                .bold()
                .foregroundColor(.secondary)
            Text(value)
                .foregroundColor(.primary)
        }.font(.subheadline)
    }
}

#Preview {
    DetailView(
        artworkURL:  "https://is1-ssl.mzstatic.com/.../100x100bb.jpg",
        trackName: "BESO",
        artistName: "ROSALIA & Rauw Alejandro",
        primaryGenreName: "Pop Latino",
        releaseDate: "2023-03-24",
        fallBackIcon: "music.note"
    ).padding()
}
