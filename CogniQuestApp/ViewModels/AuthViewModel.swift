//
//  AuthViewModel.swift
//  CogniQuest
//
//  Created by Gaurav Ganju on 16/02/24.
//

import Foundation
import SwiftUI
import Firebase
class AuthViewModel: ObservableObject {
    @Published var user: User?
    let auth = Auth.auth()
    var isSigned: Bool {
        return auth.currentUser != nil
    }
    func inputValidation(email: String, password: String, confirmPassword: String) -> [String] {
        var result: [String] = []
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
        let isValidEmail = emailPredicate.evaluate(with: email)
        if password == confirmPassword {
            result.append("validPass")
        } else {
            result.append("invalidPass")
        }
        if isValidEmail {
            result.append("validEmail")
        } else {
            result.append("invalidEmail")
        }
        return result
    }
    func signIn(email: String, password: String) -> String? {
        var errorTemp: Error? = nil
        auth.signIn(withEmail: email, password: password) { result, error in
            guard result != nil, error == nil else {
                return
            }
            errorTemp = error
            print("Login Successful")
        }
        if errorTemp != nil {
            return "Password/Email incorrect"
        } else {
            return "Siuu"
        }
    }
    func signUp(email: String, paasword: String) {
        auth.createUser(withEmail: email, password: paasword) { result, error in
            guard result != nil, error == nil else {
                return
            }
            print("Sign Up Successful")
            if let results = self.signIn(email: email, password: paasword) {
                print(results)
            }
        }
    }
    func signOut() {
        try? auth.signOut()
    }
    func listenToAuthState() {
        auth.addStateDidChangeListener { [weak self] _, user in
            guard let self = self else {
                return
            }
            self.user = user
        }
    }
    
}
