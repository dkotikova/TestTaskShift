//
//  ViewController.swift
//  TestTaskShift
//
//  Created by Дарья on 12.08.2025.
//

import SnapKit
import UIKit

@MainActor
class MainViewController: UIViewController, MainViewProtocol {
    
    private var presenter: MainPresenterProtocol!
    
    private lazy var activityIndicator: UIActivityIndicatorView = {
        let activityIndicator = UIActivityIndicatorView(style: .large)
        activityIndicator.hidesWhenStopped = true
        activityIndicator.translatesAutoresizingMaskIntoConstraints = false
        return activityIndicator
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        presenter = MainPresenter(view: self)
        
        setupViews()
        setupConstraints()
        setupTargets()
        
        presenter.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    lazy var tableView: UITableView = {
        let tableView = UITableView()
        tableView.tableFooterView = UIView()
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 60
        tableView.translatesAutoresizingMaskIntoConstraints = false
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
        presenter.didTapGreetingButton()
    }
    
    func setupTargets() {
        greetingButton.addTarget(self, action: #selector(greetingButtonTapped), for: .touchUpInside)
    }
    
    func reloadData() {
        tableView.reloadData()
    }
    
    func showLoading(_ isLoading: Bool) {
        if isLoading {
            activityIndicator.startAnimating()
        } else {
            activityIndicator.stopAnimating()
        }
    }
    
    func showError(_ message: String) {
        print("Error: \(message)")
    }
    
    func showGreeting(name: String) {
        let alert = UIAlertController(
            title: "Мы вас узнали",
            message: "Здравствуйте, \(name)",
            preferredStyle: .alert)
        
        alert.addAction(.init(title: "ОК", style: .default))
        present(alert, animated: true)
    }
    
}

// MARK: - Setup Views and Constraints
private extension MainViewController {
    func setupViews() {
        tableView.register(CustomTableViewCell.self, forCellReuseIdentifier: "CustomCell")
        tableView.dataSource = self
        
        view.addSubview(tableView)
        view.addSubview(greetingButton)
        view.addSubview(activityIndicator)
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
            make.bottom.equalTo(greetingButton.snp.top).offset(-Layout.verticalSpacing * 2)
        }
        
        activityIndicator.snp.makeConstraints { make in
            make.center.equalToSuperview()
        }
        
    }
}

extension MainViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return presenter.numberOfProducts()
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "CustomCell", for: indexPath) as! CustomTableViewCell
        let product = presenter.product(at: indexPath.row)
        
        cell.configure(with: product)
        
        return cell
    }
}

