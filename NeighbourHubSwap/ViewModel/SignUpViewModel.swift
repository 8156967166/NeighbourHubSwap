//
//  SignUpViewModel.swift
//  NeighbourHubSwap
//
//  Created by Aneesha P A on 10/01/26.
//

import Foundation
import GoogleSignIn
import UIKit

struct GoogleConfig {
    static let clientID =
    "1002220214210-58b7l2s1vjfesjq4g53umovmdga7rigf.apps.googleusercontent.com"
}


class SingupViewModel {
    
    // Error callbacks (binding)
    var onFullNameError: ((String?) -> Void)?
    var onEmailError: ((String?) -> Void)?
    var onPasswordError: ((String?) -> Void)?
    var onSuccess: (() -> Void)?
    var onGoogleSuccess: ((GoogleUserModel) -> Void)?
    var onError: ((String) -> Void)?
    
    // MARK: - Normal Signup
    func validate(model: SignUpModel) {
        
        //Full Name Validation
        if model.fullName.isEmpty {
            onFullNameError?("Full name is required")
            return
        } else {
            onFullNameError?(nil)
        }
        
        //Email Validation
        if model.email.isEmpty {
            onEmailError?("Email is required")
            return
        }else if !model.email.contains("@"){
            onEmailError?("Enter valid email")
            return
        }else {
            onEmailError?(nil)
        }
        
        //Password Validation
        if model.password.isEmpty {
            onPasswordError?("Password is required")
            return
        }else if model.password.count < 6 {
            onPasswordError?("Password must be at least 6 charaters")
            return
        } else if model.password != model.confirmPassword {
            onPasswordError?("Password do not match")
            return
        }else {
            onPasswordError?(nil)
        }
        
        //All Validations Passed
        onSuccess?()
    }
    
    // MARK: - Google Sign In
    func signInWithGoogle(presentingVC: UIViewController) {
      
        let config = GIDConfiguration(clientID: GoogleConfig.clientID)
        GIDSignIn.sharedInstance.configuration = config
        
        GIDSignIn.sharedInstance.signIn(withPresenting: presentingVC) { result, error in
            
            if let error = error {
                print("Error is \(error)")
                self.onError?(error.localizedDescription)
                return
            }
            
            guard let user = result?.user,
                  let email = user.profile?.email,
                  let name = user.profile?.name,
                  let idToken = user.idToken?.tokenString else {
                self.onError?("Failed to get user info")
                return
            }
            
            let googleUser = GoogleUserModel(
                name: name,
                email: email,
                idToken: idToken
            )
            
            self.onGoogleSuccess?(googleUser)
        }
    }
}
