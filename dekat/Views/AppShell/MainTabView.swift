import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            NavigationStack {
                HomeView()
            }
            .tabItem {
                Label("Home", systemImage: "house.fill")
            }

            NavigationStack {
                DailyCheckInView()
            }
            .tabItem {
                Label("Check-In", systemImage: "heart.text.square.fill")
            }

            NavigationStack {
                UsView()
            }
            .tabItem {
                Label("Us", systemImage: "person.2.fill")
            }
        }
    }
}

#Preview {
    MainTabView()
        .environmentObject(AppState(hasCompletedOnboarding: true))
}
