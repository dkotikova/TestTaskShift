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

final class MainPresenter {
        
    let mockProducts = [
            Product(id: 1, title: "Футболка", price: 111.11),
            Product(id: 2, title: "Штаны", price: 22.22),
            Product(id: 3, title: "Носки", price: 33.33)
        ]
    
    func loadProducts() {
        //
    }
        
    weak var view: MainViewProtocol?
    init(view: MainViewProtocol) {
        self.view = view
    }
}
