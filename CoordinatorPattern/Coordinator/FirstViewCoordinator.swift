//
//  FirstViewCoordinator.swift
//  CoordinatorPattern
//
//  Created by Yasin AKÇA (Mobil Uygulamalar Uygulama Geliştirme Müdürlüğü) on 27.04.2026.
//

import UIKit

final class FirstViewCoordinator: Coordinator {
    var navigationController: UINavigationController
    var childCoordinators: [Coordinator] = []
    
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }
    
    func start() {
        let viewModel = FirstViewModel()
        let controller = FirstViewController(viewModel: viewModel)
        controller.tabBarItem = UITabBarItem(title: "First", image: UIImage(systemName: "house"), selectedImage: nil)
        navigationController.pushViewController(controller, animated: true)
    }
}
