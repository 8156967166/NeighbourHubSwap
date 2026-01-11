//
//  SignUpViewController.swift
//  NeighbourHubSwap
//
//  Created by Aneesha P A on 10/01/26.
//

//ClientID : - 1002220214210-58b7l2s1vjfesjq4g53umovmdga7rigf.apps.googleusercontent.com

import UIKit

class SignUpViewController: UIViewController {
    
    @IBOutlet weak var fullNameErrorView: UIView!
    @IBOutlet weak var passwordErrorView: UIView!
    @IBOutlet weak var emailErrorView: UIView!
    
    @IBOutlet weak var confirmPasswordSecure: UIImageView!
    @IBOutlet weak var passwordSecureImage: UIImageView!
    
    @IBOutlet weak var confirmPasswordTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var fullNameTextField: UITextField!
    
    @IBOutlet weak var fullNameErrorLabel: UILabel!
    @IBOutlet weak var emailErrorLabel: UILabel!
    @IBOutlet weak var passwordErrorLabel: UILabel!
    
    
    private let viewModel = SingupViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        bindViewModel()
    }
    
    private func setupUI(){
        fullNameErrorView.isHidden = true
        passwordErrorView.isHidden = true
        emailErrorView.isHidden = true
        passwordTextField.isSecureTextEntry = true
        confirmPasswordTextField.isSecureTextEntry = true
        passwordSecureImage.image = UIImage(systemName: "eye")
        confirmPasswordSecure.image = UIImage(systemName: "eye")
    }
    
    private func bindViewModel() {
        
        viewModel.onFullNameError = { [weak self] message in
            self?.fullNameErrorView.isHidden = message == nil
            self?.fullNameErrorLabel.text = message
        }
        
        viewModel.onEmailError = { [weak self] message in
            self?.emailErrorView.isHidden = message == nil
            self?.emailErrorLabel.text = message
        }
        
        viewModel.onPasswordError = { [weak self] message in
            self?.passwordErrorView.isHidden = message == nil
            self?.passwordErrorLabel.text = message
        }
        
        viewModel.onSuccess = { [weak self] in
            self?.showSuccessAlert()
        }
        
        viewModel.onGoogleSuccess = { [weak self] user in
            print("Google Name:", user.name)
            print("Google Email:", user.email)
            
            //Usually backend API call here
            self?.showSuccessAlert()
        }
        
        viewModel.onError = { [weak self] message in
            let alert = UIAlertController(title: "Error", message: message, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            self?.present(alert, animated: true)
        }
        
    }
    
    private func showSuccessAlert() {
        let alert = UIAlertController(title: "Success", message: "Signup Successful", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    
    @IBAction func signUpButtonTapped(_ sender: UIButton) {
        print("signUpButtonTapped")
        let model = SignUpModel(fullName: fullNameTextField.text ?? "", email: emailTextField.text ?? "", password: passwordTextField.text ?? "", confirmPassword: confirmPasswordTextField.text ?? "")
        
        viewModel.validate(model: model)
    }
    
    @IBAction func passwordSecurePressed(_ sender: UIButton) {
        if passwordSecureImage.image == UIImage(systemName: "eye") {
            passwordSecureImage.image = UIImage(systemName: "eye.slash")
            passwordTextField.isSecureTextEntry = false
        }else {
            passwordSecureImage.image = UIImage(systemName: "eye")
            passwordTextField.isSecureTextEntry = true
        }
    }
    
    @IBAction func confirmPasswordSecure(_ sender: UIButton) {
        if confirmPasswordSecure.image == UIImage(systemName: "eye") {
            confirmPasswordSecure.image = UIImage(systemName: "eye.slash")
            confirmPasswordTextField.isSecureTextEntry = false
        }else {
            confirmPasswordSecure.image = UIImage(systemName: "eye")
            confirmPasswordTextField.isSecureTextEntry = true
        }
    }
    
    @IBAction func googleSignUpPressed(_ sender: UIButton) {
        viewModel.signInWithGoogle(presentingVC: self)
    }
    
    
}
