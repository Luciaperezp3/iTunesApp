import SwiftUI

struct MainView: View {

    var body: some View {
        TabView {
            SongView()
                .tabItem {
                    Label("Songs", systemImage: "music.note")
                }
            MusicVideoView()
                .tabItem {
                    Label("Music Videos", systemImage: "play.rectangle")
                }
            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape")
                }
        }
    }
}

#Preview {
    MainView()
        .environment(SongViewModel())
        .environment(MusicVideoViewModel())
        .environment(SettingsViewModel())
}
