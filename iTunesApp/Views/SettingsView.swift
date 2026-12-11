import SwiftUI

struct SettingsView: View {
    @Environment(SettingsViewModel.self) private var settingsViewModel

    var body: some View {
        NavigationStack {
                    List {
                        Section("País del catálogo") {
                            ForEach(Country.allCases, id: \.self) { country in
                                Button {
                                    settingsViewModel.changeCountry(to: country)
                                } label: {
                                    HStack {
                                        Text(country.name)
                                            .foregroundStyle(.primary)
                                        Spacer()
                                        if settingsViewModel.country == country {
                                            Image(systemName: "checkmark")
                                                .foregroundStyle(.accent)
                                        }
                                    }
                                }
                            }
                        }
                    }
                    .navigationTitle("Ajustes")
                }
    }
}

#Preview {
    SettingsView().environment(SettingsViewModel())
}
