import SwiftUI

struct MainView: View {

    var body: some View {
        TabView {
            Tab("Songs", systemImage: "music.note") {
                SongView()
            }
            Tab("Music Videos", systemImage: "play.rectangle") {
                MusicVideoView()
            }
        }
    }
}

#Preview {
    MainView().environment(SongViewModel()).environment(MusicVideoViewModel())
}
