//
//  SignInView.swift
//  CogniQuest
//
//  Created by Gaurav Ganju on 16/01/24.
//

import SwiftUI
import CustomTextField

struct SignInView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @Environment(\.dismiss) var dismiss
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var errorAlert: Bool = false
    var body: some View {
        NavigationStack {
            ZStack(alignment: .top) {
                Color("Background")
                    .ignoresSafeArea()
                VStack {
                    VStack(alignment: .leading) {
                        Text("Sign")
                            .font(.custom("Bungee-Regular", size: 64))
                            .foregroundStyle(Color("AppGreen"))
                        Text("in")
                            .font(.custom("Bungee-Regular", size: 64))
                            .foregroundStyle(Color("AppYellow"))
                    }
                    .frame(width: getWidth() - 32, alignment: .leading)
                    Spacer()
                    VStack(spacing: 16) {
                        EGTextField(text: $email)
                            .setPlaceHolderFont(.custom("NotoSans-Medium", size: 20))
                            .setPlaceHolderTextColor(Color("AppGray").opacity(0.6))
                            .setPlaceHolderText("Email")
                            .setTextFieldHeight(50)
                            .setCornerRadius(16)
                            .frame(width: getWidth() - 32)
                        EGTextField(text: $password)
                            .setSecureText(true)
                            .setPlaceHolderFont(.custom("NotoSans-Medium", size: 20))
                            .setPlaceHolderTextColor(Color("AppGray").opacity(0.6))
                            .setPlaceHolderText("Password")
                            .setTextFieldHeight(50)
                            .setCornerRadius(16)
                            .frame(width: getWidth() - 32)
                        
                        Button("Log In") {
                            authViewModel.signIn(email: email, password: password)
                            authViewModel.listenToAuthState()
                            dismiss()
                        }
                        .font(.custom("NotoSans-Medium", size: 20))
                        .foregroundColor(Color("AppGray"))
                        .frame(width: getWidth() - 32, height: 50)
                        .background(Color("AppGreen"))
                        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                    }
                    Spacer()
                    Spacer()
                    Group {
                        Text("COGNI")
                            .font(.custom("Bungee-Regular", size: 24))
                            .foregroundStyle(Color("AppGreen")) +
                        Text("QUEST")
                            .font(.custom("Bungee-Regular", size: 24))
                            .foregroundStyle(Color("AppYellow"))
                    }
                }
            }
        }
//        .alert("Wrong Password/Email",isPresented: $authViewModel.signInSuccessful) {
//            Button("Retry", role: .cancel) {
//                email = ""
//                password = ""
//            }
//        }
    }
}

#Preview {
    SignInView()
}
