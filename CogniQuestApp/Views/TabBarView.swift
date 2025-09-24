//
//  TabBarView.swift
//  CogniQuest
//
//  Created by Gaurav Ganju on 17/01/24.
//

import SwiftUI
import Firebase
struct TabBarView: View {
    @EnvironmentObject private var authViewModel: AuthViewModel
    var body: some View {
        ZStack {
            Color("Background")
                .ignoresSafeArea()
            TabView {
                HomeView(word: Words(word: "CAR", description: "sample"))
                    .tabItem {
                        Image(systemName: "house.fill")
                        Text("Home")
                    }
                ResultsView()
                    .tabItem {
                        Image(systemName: "chart.bar.fill")
                        Text("Results")
                    }
                SettingsView()
                    .tabItem {
                        Image(systemName: "gearshape.fill")
                        Text("Settings")
                    }
            }
        }
        .navigationBarBackButtonHidden()
    }
}

#Preview {
    TabBarView()
}
