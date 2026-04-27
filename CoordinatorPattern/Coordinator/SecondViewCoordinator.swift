//
//  SecondViewCoordinator.swift
//  CoordinatorPattern
//
//  Created by Yasin AKÇA (Mobil Uygulamalar Uygulama Geliştirme Müdürlüğü) on 27.04.2026.
//

import UIKit

final class SecondViewCoordinator: Coordinator {
    var childCoordinators: [Coordinator] = []
    var navigationController: UINavigationController
    
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }
    
    func start() {
        let viewModel = SecondViewModel()
        let controller = SecondViewController(viewModel: viewModel)
        controller.tabBarItem = UITabBarItem(title: "Second", image: UIImage(systemName: "person"), tag: 1)
        navigationController.pushViewController(controller, animated: true)
    }
    
}
