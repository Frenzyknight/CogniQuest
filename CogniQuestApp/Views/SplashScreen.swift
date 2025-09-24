//
//  SplashScreen.swift
//  CogniQuest
//
//  Created by Gaurav Ganju on 16/01/24.
//

import SwiftUI
import SwiftData
import CoreData
import Firebase

struct SplashScreen: View {
//    @Environment(\.modelContext) var modelContext
//    @Query var questions: [Question]
    var body: some View {
        ZStack {
                Color("Background")
                    .ignoresSafeArea()
            VStack {
                Circle()
                    .fill(Color("GreenShade"))
                    .frame(width: getWidth(), height: 200, alignment: .leading)
                    .offset(x: -100)
                Spacer()
                Circle()
                    .fill(Color("YellowShade"))
                    .frame(width: getWidth(), height: 200, alignment: .trailing)
                    .offset(x: 100)
            }
            ZStack {
                Image("LogoTag")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 220, height: 220)
            }
        }
    }
}

#Preview {
    SplashScreen()
        .environmentObject(AuthViewModel())
}
