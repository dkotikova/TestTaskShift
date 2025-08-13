//
//  MainPresenter.swift
//  TestTaskShift
//
//  Created by Дарья on 13.08.2025.
//

import Foundation

protocol MainViewProtocol: AnyObject {
    func reloadData()
    func showLoading(_ isLoading: Bool)
    func showError(_ message: String)
    func showGreeting(name: String)
}

protocol MainPresenterProtocol: AnyObject {
    func viewDidLoad()
    func didTapGreetingButton()
    func numberOfProducts() -> Int
    func product(at index: Int) -> Product
}

final class MainPresenter: MainPresenterProtocol {
    
    weak var view: MainViewProtocol?
    private var products: [Product] = []
    
    init(view: MainViewProtocol) {
        self.view = view
    }
        
        func viewDidLoad() {
            products = [
                Product(id: 1, title: "Футболка", price: 111.11),
                Product(id: 2, title: "Штаны", price: 22.22),
                Product(id: 3, title: "Носки", price: 33.33)
            ]
            view?.reloadData()
        }
        
        func didTapGreetingButton() {
            view?.showGreeting(name: "Имя Фамилия")
        }
        
        func numberOfProducts() -> Int {
            return products.count
        }
        
        func product(at index: Int) -> Product {
            return products[index]
        }
}
