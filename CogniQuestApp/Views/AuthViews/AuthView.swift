//
//  AuthView.swift
//  CogniQuest
//
//  Created by Gaurav Ganju on 16/01/24.
//

import SwiftUI

struct AuthView: View {
    @EnvironmentObject private var authViewModel: AuthViewModel
    @State var logInPresented: Bool = false
    @State var signUpPresented: Bool = false
    var body: some View {
        NavigationStack {
            ZStack(alignment:.top ) {
                Color("Background")
                    .ignoresSafeArea()
                VStack(spacing: 64) {
                    Group {
                        Text("COGNI")
                            .font(.custom("Bungee-Regular", size: 24))
                            .foregroundStyle(Color("AppGreen")) +
                        Text("QUEST")
                            .font(.custom("Bungee-Regular", size: 24))
                            .foregroundStyle(Color("AppYellow"))
                    }
                    .offset(y: 8)
                    VStack(alignment:.center, spacing: 32 ) {
                        Image("LoginAsset")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 291, height: 256)
                        Text("Make learning accessible")
                            .font(.custom("NotoSans-Medium", size: 20))
                            .foregroundColor(Color("AppGray"))
                    }
                    VStack(spacing: 16) {
                        Button("Log in") {
                            logInPresented.toggle()
                        }
                        .font(.custom("NotoSans-Medium", size: 20))
                        .foregroundColor(Color("AppGray"))
                        .frame(width: getWidth() - 32, height: 50)
                        .background(Color("AppGreen"))
                        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                        
                        Button("Sign up") {
                            signUpPresented.toggle()
                        }
                        .font(.custom("NotoSans-Medium", size: 20))
                        .foregroundColor(Color("AppGray"))
                        .frame(width: getWidth() - 32, height: 50)
                        .background(Color("AppYellow"))
                        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                        HStack {
                            VStack {
                                Divider()
                            }
                            Text("Or")
                                .font(.custom("NotoSans-Medium", size: 20))
                                .foregroundColor(Color("AppGray"))
                                .opacity(0.8)
                            VStack {
                                Divider()
                            }
                        }
                        .frame(height: 20)
                        NavigationLink(destination: TabBarView())
                        {
                            Text("Log in as Guest")
                                .font(.custom("NotoSans-Medium", size: 20))
                                .foregroundColor(Color("AppGray"))
                            
                        }
                        .frame(width: getWidth() - 32, height: 50)
                        .background(Color("AppPurple"))
                        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                    }
                    .padding(16)
                }
            }
            .sheet(isPresented: $logInPresented) {
                SignInView()
            }
            .sheet(isPresented: $signUpPresented) {
                SignUpView()
            }
        }
    }
}

#Preview {
    AuthView()
}
