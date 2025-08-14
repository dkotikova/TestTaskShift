//
//  AuthPresenter.swift
//  TestTaskShift
//
//  Created by Дарья on 13.08.2025.
//

import Foundation

protocol AuthViewProtocol: AnyObject {
    func regiserButtonEnabled(_ isEnable: Bool)
    func navigateToMain()
}

final class AuthPresenter {
    
    func updateName(_ name: String?) {
        model.name = name  ?? ""
        validateForm()
    }
    
    func updateLastName(_ lastName: String?) {
        model.lastName = lastName ?? ""
        validateForm()
    }
    
    func updateBirthday(_ birthday: String?) {
        model.birthday = birthday ?? ""
        validateForm()
    }
    
    func updatePassword(_ password: String?) {
        model.password = password ?? ""
        validateForm()
    }
    
    func updateConfirmPassword(_ confirmPassword: String?) {
        model.confirmPassword = confirmPassword ?? ""
        validateForm()
    }
    
    func didTapRegisterButton() {
        StorageManager.shared.saveUserName(model.name)
        StorageManager.shared.setIsRegistered(true)
        
        view?.navigateToMain()
    }
    
    private func isPasswordValid(_ password: String) -> Bool {
        let passwordRegex = "^(?=.*[A-Za-z])(?=.*\\d)[A-Za-z\\d]{8,}$"
        return NSPredicate(format: "SELF MATCHES %@", passwordRegex).evaluate(with: password)
    }
    
    private func validateForm() {
        let isNameValid = !model.name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && model.name.count >= 2
        let isLastNameValid = !model.lastName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && model.lastName.count >= 2
        let isBirthdayValid = !model.birthday.isEmpty
        let isPasswordValid = isPasswordValid(model.password) && !model.password.isEmpty
        let isConfirmPasswordValid = model.password == model.confirmPassword && !model.confirmPassword.isEmpty
        
        let allValid =
        isNameValid
        && isLastNameValid
        && isBirthdayValid
        && isPasswordValid
        && isConfirmPasswordValid
        
        view?.regiserButtonEnabled(allValid)
    }
    
    weak var view: AuthViewProtocol?
    var model = AuthModel()
    
    init(view: AuthViewProtocol) {
        self.view = view
    }
}
