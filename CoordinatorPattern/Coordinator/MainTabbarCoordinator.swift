//
//  MainTabbarCoordinator.swift
//  CoordinatorPattern
//
//  Created by Yasin AKÇA (Mobil Uygulamalar Uygulama Geliştirme Müdürlüğü) on 27.04.2026.
//

import UIKit

final class MainTabbarCoordinator: Coordinator {
    var childCoordinators: [Coordinator] = []
    var tabbarController: UITabBarController
    var window: UIWindow
    
    init(window: UIWindow) {
        self.tabbarController = UITabBarController()
        self.window = window
        setupWindow() 
    }
    
    private func setupWindow() {
        window.rootViewController = tabbarController
        window.makeKeyAndVisible()
    }
    
    func start() {
        let firstNavigationController = UINavigationController()
        let firstCoordinator = FirstViewCoordinator(navigationController: firstNavigationController)
        
        let secondNavigationController = UINavigationController()
        let secondCoordinator = SecondViewCoordinator(navigationController: secondNavigationController)
        
        childCoordinators.append(firstCoordinator)
        childCoordinators.append(secondCoordinator)
        
        firstCoordinator.start()
        secondCoordinator.start()
        
        tabbarController.viewControllers = [firstNavigationController, secondNavigationController]
    }
}
