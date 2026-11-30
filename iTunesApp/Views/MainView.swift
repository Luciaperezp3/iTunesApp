import SwiftUI

struct MainView: View {
    @Environment(SongViewModel.self) private var songViewModel
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("HOLAAAAAA")
            


            List(songViewModel.songs) { song in
                VStack(alignment: .leading) {
                    Text(song.trackName).bold()
                    Text(song.artistName).foregroundStyle(.secondary)
                }
            }
        }
        .task {
                    songViewModel.search("rosalía")                }
        .padding()
    }
}

#Preview {
    MainView().environment(SongViewModel()).environment(MusicVideoViewModel())
}
