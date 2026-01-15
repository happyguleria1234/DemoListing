//
//  GithubUserRouter.swift
//  DemoListing
//
//  Created by Happy Guleria on 15/01/26.
//

import UIKit

protocol GitHubUsersRouterProtocol {}

final class GithubUserRouter: GitHubUsersRouterProtocol {
    
    static func createModule() -> UIViewController {
        let view = ViewController()
        let apiClient = APIClient()
        let service = GithubServices(apiClient: apiClient)
        let interactor = GithubUserInteractor(service: service)
        let router = GithubUserRouter()
        
        let presenter = GitHubUsersPresenter(
            view: view,
            interactor: interactor,
            router: router)
        
        view.presenter = presenter
        interactor.output = presenter
        return view
    }
    
}
