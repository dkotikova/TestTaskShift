//
//  AuthViewController.swift
//  TestTaskShift
//
//  Created by Дарья on 12.08.2025.
//

import SnapKit
import UIKit

class AuthViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupViews()
        setupConstraints()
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
    
    lazy var nameTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Имя"
        textField.borderStyle = .roundedRect
        textField.backgroundColor = .systemGray6
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()
        
    lazy var lastNameTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Фамилия"
        textField.borderStyle = .roundedRect
        textField.backgroundColor = .systemGray6
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()
    
    lazy var nameHintLabel: UILabel = {
        let label = UILabel()
        label.text = "Укажите имя и фамилию"
        label.numberOfLines = 0
        label.font = .systemFont(ofSize: 12)
        label.textColor = .secondaryLabel
        return label
    }()
    
    lazy var birthdayTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Дата рождения"
        textField.borderStyle = .roundedRect
        textField.backgroundColor = .systemGray6
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()
    
    lazy var passwordTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Пароль"
        textField.borderStyle = .roundedRect
        textField.backgroundColor = .systemGray6
        textField.isSecureTextEntry = true
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()
    
    lazy var confirmPasswordTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Повторите пароль"
        textField.borderStyle = .roundedRect
        textField.backgroundColor = .systemGray6
        textField.isSecureTextEntry = true
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()
    
    lazy var passwordHintLabel: UILabel = {
        let label = UILabel()
        label.text = "Пароль должен содержать не менее 8 символов. Используйте латинские буквы и цифры"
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

    
    // MARK: - Navigation
    
    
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
