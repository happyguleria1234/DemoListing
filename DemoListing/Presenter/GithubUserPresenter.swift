//
//  GithubUserPresenter.swift
//  DemoListing
//
//  Created by Happy Guleria on 15/01/26.
//

import Foundation

protocol GitHubUsersPresenterProtocol {
    func viewDidLoad()
}

protocol GitHubUsersViewProtocol: AnyObject {
    func showGithubUser(_ user: [GithubUsers])
    func showError(_ message: String)
}


final class GitHubUsersPresenter: GitHubUsersPresenterProtocol {

    weak var view: GitHubUsersViewProtocol?
    private let interactor: GitHubUsersInteractorProtocol
    private let router: GitHubUsersRouterProtocol

    init(
        view: GitHubUsersViewProtocol,
        interactor: GitHubUsersInteractorProtocol,
        router: GitHubUsersRouterProtocol
    ) {
        self.view = view
        self.interactor = interactor
        self.router = router
    }

    func viewDidLoad() {
        interactor.fetchUsers()
    }
}

extension GitHubUsersPresenter: GitHubUsersInteractorOutput {
    
    func didFetchUsers(_ users: [GithubUsers]) {
        view?.showGithubUser(users)
    }

    func didFailtoFetchUsers(_ error: Error) {
        view?.showError(error.localizedDescription)
    }
}
