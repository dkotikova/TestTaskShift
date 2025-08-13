//
//  ViewController.swift
//  TestTaskShift
//
//  Created by Дарья on 12.08.2025.
//

import SnapKit
import UIKit

class MainViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        setupViews()
        setupConstraints()
        setupTargets()
        // Do any additional setup after loading the view.
    }
    
    lazy var tableView: UITableView = {
        let tableView = UITableView()
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        tableView.tableFooterView = UIView()
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 60
        return tableView
    }()
    
    lazy var greetingButton: UIButton = {
        let button = UIButton()
        button.setTitle("Приветствие", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .systemBlue
        button.layer.cornerRadius = 8
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
// MARK: - Methods
    @objc func greetingButtonTapped() {
        print("Приветики")
    }
    
    func setupTargets() {
        greetingButton.addTarget(self, action: #selector(greetingButtonTapped), for: .touchUpInside)
    }
    
}

// MARK: - Setup Views and Constraints
private extension MainViewController {
    func setupViews() {
        view.addSubview(tableView)
        view.addSubview(greetingButton)
    }
    
    func setupConstraints() {
        
        greetingButton.snp.makeConstraints { make in
            make.leading.trailing.equalToSuperview().inset(Layout.horizontalInset)
            make.bottom.equalTo(view.safeAreaLayoutGuide).inset(Layout.verticalSpacing)
            make.height.equalTo(Layout.fieldHeight)
        }
        
        tableView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(Layout.verticalSpacing)
            make.leading.trailing.equalToSuperview().inset(Layout.horizontalInset)
            make.bottom.equalTo(greetingButton.snp.top).offset(-Layout.verticalSpacing)
        }
        
        
    }
}


