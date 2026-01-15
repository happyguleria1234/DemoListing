//
//  GithubUsers.swift
//  DemoListing
//
//  Created by Happy Guleria on 15/01/26.
//

import Foundation

struct GithubUsers: Decodable {
    let id: Int
    let login: String
    let avatar_url: String
    
    enum CoadingKeys: String, CodingKey {
        case id = "id"
        case login = "login"
        case avatar_url = "avatar_url"
    }
}
