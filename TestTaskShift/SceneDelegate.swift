//
//  SceneDelegate.swift
//  TestTaskShift
//
//  Created by Дарья on 12.08.2025.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?


    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        
        guard let windowScene = (scene as? UIWindowScene) else { return }
        window = UIWindow(windowScene: windowScene)
        
        
        if StorageManager.shared.isRegistered() {
            let mainVC = MainViewController()
            window?.rootViewController = UINavigationController(rootViewController: mainVC)
        } else {
            let authVC = AuthViewController()
            window?.rootViewController = UINavigationController(rootViewController: authVC)
        }
        
        window?.makeKeyAndVisible()
        
    }

}

