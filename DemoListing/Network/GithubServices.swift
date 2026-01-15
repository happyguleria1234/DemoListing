//
//  GithubServices.swift
//  DemoListing
//
//  Created by Happy Guleria on 15/01/26.
//

import Combine
import Foundation

protocol GithubServicesProtocol {
    func fetchUsers() ->AnyPublisher<[GithubUsers] ,Error>
}

final class GithubServices: GithubServicesProtocol {
    
    private let apiClient: APIClientProtocal
    
    init(apiClient: APIClientProtocal) {
        self.apiClient = apiClient
    }
    
    func fetchUsers() -> AnyPublisher<[GithubUsers], any Error> {
        let url = URL(string: "https://api.github.com/users")!
        return apiClient.request(url)
    }
    
}
