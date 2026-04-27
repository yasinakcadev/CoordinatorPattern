//
//  AppCoordinator.swift
//  CoordinatorPattern
//
//  Created by Yasin AKÇA (Mobil Uygulamalar Uygulama Geliştirme Müdürlüğü) on 26.04.2026.
//

import UIKit

protocol Coordinator: AnyObject {
    var childCoordinators: [Coordinator] { get set }
    func start()
}

final class AppCoordinator: Coordinator {
    var childCoordinators: [Coordinator] = []
    var window: UIWindow
    
    init(window: UIWindow) {
        self.window = window
    }
    
    func start() {
        let tabbarCoordinator = MainTabbarCoordinator(window: self.window)
        childCoordinators.append(tabbarCoordinator)
        tabbarCoordinator.start()
    }
}
