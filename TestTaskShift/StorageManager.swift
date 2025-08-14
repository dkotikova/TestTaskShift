//
//  StorageManager.swift
//  TestTaskShift
//
//  Created by Дарья on 14.08.2025.
//

import Foundation

final class StorageManager {
    
    static let shared = StorageManager()
    private let defaults = UserDefaults.standard
    private let userNameKey = "userName"
    private let isRegisteredKey = "isRegistered"
    
    private init() {}
    
    func saveUserName(_ name: String) {
        defaults.set(name, forKey: userNameKey)
    }
    
    func getUserName() -> String {
        return defaults.string(forKey: userNameKey) ?? "Неизвестный пользователь"
    }
    
    func setIsRegistered(_ isRegistered: Bool) {
        defaults.set(isRegistered, forKey: isRegisteredKey)
    }
    
    func isRegistered() -> Bool {
        return defaults.bool(forKey: isRegisteredKey)
    }
    
}
