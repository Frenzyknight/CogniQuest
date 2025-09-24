//
//  CogniQuestAppApp.swift
//  CogniQuestApp
//
//  Created by Gaurav Ganju on 12/03/24.
//

import SwiftUI
import Firebase

func getWidth() -> CGFloat {
    return UIScreen.main.bounds.width
}

@main
struct CogniQuestAppApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    @StateObject var authViewModel = AuthViewModel()
    @State var isActive = true
    var body: some Scene {
        WindowGroup {
            if isActive {
                SplashScreen()
                    .onAppear {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                            withAnimation {
                                self.isActive.toggle()
                            }
                        }
                    }
            } else {
                if authViewModel.user != nil {
                    TabBarView()
                        .environmentObject(authViewModel)
                } else {
                    AuthView()
                        .environmentObject(authViewModel)
                }
            }
        }    }
}
extension Data {
   mutating func append(_ string: String) {
      if let data = string.data(using: .utf8) {
         append(data)
      }
   }
}
class AppDelegate: NSObject, UIApplicationDelegate {
  func application(_ application: UIApplication,
                   didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
    FirebaseApp.configure()
    return true
  }
}
