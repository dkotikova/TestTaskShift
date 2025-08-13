//
//  AuthViewController.swift
//  TestTaskShift
//
//  Created by Дарья on 12.08.2025.
//

import SnapKit
import UIKit

class AuthViewController: UIViewController, UITextFieldDelegate, AuthViewProtocol {
    
    private var presenter: AuthPresenter!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        presenter = AuthPresenter(view: self)
        
        setupViews()
        setupConstraints()
        dismissKeyboardOnTap()
        setupDelegates()
        setupTargets()
        // Do any additional setup after loading the view.
    }
    
    // MARK: - UI
    lazy var registerLabel: UILabel = {
        let label = UILabel()
        label.text = "Пожалуйста, зарегистрируйтесь"
        label.numberOfLines = 0
        label.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        label.textAlignment = .center
        label.textColor = .darkGray
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    lazy var nameTextField = AuthViewController.makeTextField(placeholder: "Имя")
    
    lazy var lastNameTextField = AuthViewController.makeTextField(placeholder: "Фамилия")
    
    lazy var nameHintLabel: UILabel = {
        let label = UILabel()
        label.text = "Укажите имя и фамилию"
        label.numberOfLines = 0
        label.font = .systemFont(ofSize: 12)
        label.textColor = .secondaryLabel
        return label
    }()
    
    lazy var birthdayTextField: UITextField = {
        let textField = AuthViewController.makeTextField(placeholder: "Дата рождения")
        
        let picker = UIDatePicker()
        picker.datePickerMode = .date
        picker.preferredDatePickerStyle = .wheels
        picker.maximumDate = Date()
        picker.addTarget(self, action: #selector(dateChanged), for: .valueChanged)
        
        textField.inputView = picker
        return textField
    }()
    
    lazy var passwordTextField: UITextField = {
        let textField = AuthViewController.makeTextField(placeholder: "Пароль")
        textField.isSecureTextEntry = true
        return textField
    }()
    
    lazy var confirmPasswordTextField: UITextField = {
        let textField = AuthViewController.makeTextField(placeholder: "Повторите пароль")
        textField.isSecureTextEntry = true
        return textField
    }()
    
    lazy var passwordHintLabel: UILabel = {
        let label = UILabel()
        label.text = "Пароль должен содержать не менее 8 символов. Используйте латинские буквы и как минимум одну цифру"
        label.numberOfLines = 0
        label.font = .systemFont(ofSize: 12)
        label.textColor = .secondaryLabel
        return label
    }()
    
    lazy var registerButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Регистрация", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .systemBlue
        button.layer.cornerRadius = 8
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    // MARK: - Methods
    private static func makeTextField (placeholder: String) -> UITextField {
        let textField = UITextField()
        textField.placeholder = placeholder
        textField.borderStyle = .roundedRect
        textField.layer.cornerRadius = 8
        textField.backgroundColor = .systemGray6
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }
    
    @objc private func dateChanged(_ sender: UIDatePicker) {
        let dateFormatter = DateFormatter()
        dateFormatter.dateStyle = .medium
        
        let dateString = dateFormatter.string(from: sender.date)
        birthdayTextField.text = dateString
        presenter.updateBirthday(birthdayTextField.text)
    }
    
    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }
    
    private func dismissKeyboardOnTap() {
        let tap = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }
    
    private func setupDelegates () {
        [nameTextField, lastNameTextField, birthdayTextField, passwordTextField, confirmPasswordTextField].forEach {
            $0.delegate = self
        }
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        switch textField {
        case nameTextField:
            lastNameTextField.becomeFirstResponder()
        case lastNameTextField:
            birthdayTextField.becomeFirstResponder()
        case birthdayTextField:
            passwordTextField.becomeFirstResponder()
        case passwordTextField:
            confirmPasswordTextField.becomeFirstResponder()
        default:
            confirmPasswordTextField.resignFirstResponder()
        }
        return true
    }
    
    // MARK: - AuthPresenter methods
    private func setupTargets() {
        nameTextField.addTarget(self, action: #selector(nameChanged), for: .editingChanged)
        lastNameTextField.addTarget(self, action: #selector(lastNameChanged), for: .editingChanged)
        passwordTextField.addTarget(self, action: #selector(passwordChanged), for: .editingChanged)
        confirmPasswordTextField.addTarget(self, action: #selector(confirmPasswordChanged), for: .editingChanged)
        registerButton.addTarget(self, action: #selector(registerButtonTapped), for: .touchUpInside)
    }
    
    @objc private func nameChanged() {
        presenter.updateName(nameTextField.text) }
    @objc private func lastNameChanged() {
        presenter.updateLastName(lastNameTextField.text) }
    //        birthdayTextField перенесла в dateChanged!!! здесь не работает
    @objc private func passwordChanged() {
        presenter.updatePassword(passwordTextField.text) }
    @objc private func confirmPasswordChanged() {
        presenter.updateConfirmPassword(confirmPasswordTextField.text) }
    
    func regiserButtonEnabled(_ isEnabled: Bool) {
        registerButton.isEnabled = isEnabled
        registerButton.alpha = isEnabled ? 1.0 : 0.5
    }
    
    // MARK: - Navigation
    @objc private func registerButtonTapped() {
        presenter.didTapRegisterButton()
    }
    
    func navigateToMain() {
        let mainVC = MainViewController()
        navigationController?.setViewControllers([mainVC], animated: true)
    }
    
}

// MARK: - Setup Views and Constraints
private extension AuthViewController {
    func setupViews() {
        view.backgroundColor = .white
        view.addSubview(registerLabel)
        view.addSubview(nameTextField)
        view.addSubview(lastNameTextField)
        view.addSubview(nameHintLabel)
        view.addSubview(birthdayTextField)
        view.addSubview(passwordTextField)
        view.addSubview(confirmPasswordTextField)
        view.addSubview(passwordHintLabel)
        view.addSubview(registerButton)
    }
    
    func setupConstraints() {
        registerLabel.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(Layout.verticalSpacing)
            make.leading.trailing.equalToSuperview().inset(Layout.horizontalInset)
        }
        
        nameTextField.snp.makeConstraints { make in
            make.top.equalTo(registerLabel.snp.bottom).offset(Layout.verticalSpacing)
            make.leading.trailing.equalToSuperview().inset(Layout.horizontalInset)
            make.height.equalTo(Layout.fieldHeight)
        }
        
        lastNameTextField.snp.makeConstraints { make in
            make.top.equalTo(nameTextField.snp.bottom).offset(Layout.verticalSpacing)
            make.leading.trailing.equalToSuperview().inset(Layout.horizontalInset)
            make.height.equalTo(Layout.fieldHeight)
        }
        
        nameHintLabel.snp.makeConstraints { make in
            make.top.equalTo(lastNameTextField.snp.bottom).offset(Layout.verticalSpacing)
            make.leading.trailing.equalToSuperview().inset(Layout.horizontalInset)
        }
        
        birthdayTextField.snp.makeConstraints { make in
            make.top.equalTo(nameHintLabel.snp.bottom).offset(Layout.verticalSpacing)
            make.leading.trailing.equalToSuperview().inset(Layout.horizontalInset)
            make.height.equalTo(Layout.fieldHeight)
        }
        
        passwordTextField.snp.makeConstraints { make in
            make.top.equalTo(birthdayTextField.snp.bottom).offset(Layout.verticalSpacing)
            make.leading.trailing.equalToSuperview().inset(Layout.horizontalInset)
            make.height.equalTo(Layout.fieldHeight)
        }
        
        confirmPasswordTextField.snp.makeConstraints { make in
            make.top.equalTo(passwordTextField.snp.bottom).offset(Layout.verticalSpacing)
            make.leading.trailing.equalToSuperview().inset(Layout.horizontalInset)
            make.height.equalTo(Layout.fieldHeight)
        }
        
        passwordHintLabel.snp.makeConstraints { make in
            make.top.equalTo(confirmPasswordTextField.snp.bottom).offset(Layout.verticalSpacing)
            make.leading.trailing.equalToSuperview().inset(Layout.horizontalInset)
        }
        
        registerButton.snp.makeConstraints { make in
            make.top.equalTo(passwordHintLabel.snp.bottom).offset(Layout.verticalSpacing * 2)
            make.leading.trailing.equalToSuperview().inset(Layout.horizontalInset)
            make.height.equalTo(Layout.fieldHeight)
        }
        
    }
}
