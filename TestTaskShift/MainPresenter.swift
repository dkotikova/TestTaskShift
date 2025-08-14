//
//  MainPresenter.swift
//  TestTaskShift
//
//  Created by Дарья on 13.08.2025.
//

import Foundation

@MainActor
protocol MainViewProtocol: AnyObject {
    func reloadData()
    func showLoading(_ isLoading: Bool)
    func showError(_ message: String)
    func showGreeting(name: String)
}

@MainActor
protocol MainPresenterProtocol: AnyObject {
    func viewDidLoad()
    func didTapGreetingButton()
    func numberOfProducts() -> Int
    func product(at index: Int) -> Product
}

@MainActor
final class MainPresenter: MainPresenterProtocol {
    
    weak var view: MainViewProtocol?
    private var products: [Product] = []
    
    init(view: MainViewProtocol) {
        self.view = view
    }
    
    func viewDidLoad() {
        Task {
            await loadData()
        }
    }
    
    private func loadData() async {
        guard let url = URL(string: "https://fakestoreapi.com/products") else {
            view?.showError("Invalid URL")
            print("Invalid URL")
            return
        }
        
        view?.showLoading(true)
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            
            if let decodedProducts = try? JSONDecoder().decode([Product].self, from: data) {
                products = decodedProducts
                
                view?.showLoading(false)
                view?.reloadData()
                
            }
        } catch {
            view?.showLoading(false)
            view?.showError("Invalid Data: \(error.localizedDescription)")
            print("Invalid Data")
        }
        
    }
    
    func didTapGreetingButton() {
        let name = StorageManager.shared.getUserName()
        view?.showGreeting(name: name)
    }
    
    func numberOfProducts() -> Int {
        return products.count
    }
    
    func product(at index: Int) -> Product {
        return products[index]
    }
}
