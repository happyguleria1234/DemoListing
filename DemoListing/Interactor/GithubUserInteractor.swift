//
//  GithubUserInteractor.swift
//  DemoListing
//
//  Created by Happy Guleria on 15/01/26.
//

import Combine

protocol GitHubUsersInteractorProtocol {
    func fetchUsers()
}

protocol GitHubUsersInteractorOutput: AnyObject {
    func didFetchUsers(_ users: [GithubUsers])
    func didFailtoFetchUsers(_ error: Error)
}

class GithubUserInteractor: GitHubUsersInteractorProtocol {
   
    weak var output: GitHubUsersInteractorOutput?
    private let service: GithubServicesProtocol
    private var cancellables = Set<AnyCancellable>()
    
    init(service: GithubServicesProtocol) {
        self.service = service
    }
    
    func fetchUsers(){
        service.fetchUsers()
            .sink(receiveCompletion: { [weak self] completion in
                if case .failure(let failure) = completion {
                    self?.output?.didFailtoFetchUsers(failure)
                }
            },
            receiveValue: { [weak self] users in
                self?.output?.didFetchUsers(users)
                
            })
            .store(in: &cancellables)
    }
}

