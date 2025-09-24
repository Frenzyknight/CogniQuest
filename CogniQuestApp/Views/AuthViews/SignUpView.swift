//
//  SignUpView.swift
//  CogniQuest
//
//  Created by Gaurav Ganju on 16/01/24.
//

import SwiftUI
import CustomTextField

struct SignUpView: View {
    @EnvironmentObject private var authViewModel: AuthViewModel
    @Environment(\.dismiss) var dismiss
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var confirmPassword: String = ""
    @State private var passwordError: Bool = false
    @State private var emailError: Bool = false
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
                        Text("up")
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
                        EGTextField(text: $confirmPassword)
                            .setSecureText(true)
                            .setPlaceHolderFont(.custom("NotoSans-Medium", size: 20))
                            .setPlaceHolderTextColor(Color("AppGray").opacity(0.6))
                            .setPlaceHolderText("Confirm Password")
                            .setTextFieldHeight(50)
                            .setCornerRadius(16)
                            .frame(width: getWidth() - 32)
                        Button("Sign Up") {
                            let results = authViewModel.inputValidation(email: email, password: password, confirmPassword: confirmPassword)
                            if results.contains(["validPass","validEmail"]) {
                                authViewModel.signUp(email: email, paasword: password)
                                authViewModel.listenToAuthState()
                                print("SignUpSuccess")
                                dismiss()
                            } else if results.contains("invalidPass") {
                                passwordError.toggle()
                            } else if results.contains("invalidEmail") {
                                emailError.toggle()
                            }
                            
                        }
                        .font(.custom("NotoSans-Medium", size: 20))
                        .foregroundColor(Color("AppGray"))
                        .frame(width: getWidth() - 32, height: 50)
                        .background(Color("AppYellow"))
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
    }
}

#Preview {
    SignUpView()
}
