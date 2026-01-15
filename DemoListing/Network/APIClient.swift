//
//  APIClient.swift
//  DemoListing
//
//  Created by Happy Guleria on 15/01/26.
//

import Combine
import Foundation

protocol APIClientProtocal {
    func request<T: Decodable>(_ url: URL) -> AnyPublisher<T, Error>
}


final class APIClient: APIClientProtocal {
    func request<T: Decodable>(_ url: URL) -> AnyPublisher<T, Error> {
        URLSession.shared.dataTaskPublisher(for: url)
            .handleEvents(receiveOutput:{ output in
                let data = output.data
                print(String(data: data, encoding: .utf8) ?? "Invalid Data")
            })
            .map(\.data)
            .decode(type: T.self, decoder: JSONDecoder())
            .receive(on: DispatchQueue.main)
            .eraseToAnyPublisher()
    }    
}
