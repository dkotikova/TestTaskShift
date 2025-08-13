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
        
        let authVC = AuthViewController()
        let mainVC = MainViewController()
        
        let navController = UINavigationController(rootViewController: authVC)
//        window?.rootViewController = navController
        window?.rootViewController = mainVC
        window?.makeKeyAndVisible()
        
    }

}

