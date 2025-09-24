//
//  ContentView.swift
//  CogniQuestApp
//
//  Created by Gaurav Ganju on 12/03/24.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var authViewModel: AuthViewModel
    var body: some View {
        Group {
            if authViewModel.isSigned {
                AuthView()
            } else {
                TabBarView()
            }
        }
    }
}

#Preview {
    ContentView()
}
