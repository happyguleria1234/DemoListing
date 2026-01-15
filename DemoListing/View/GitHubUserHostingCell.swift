//
//  GitHubUserHostingCell.swift
//  DemoListing
//
//  Created by Happy Guleria on 15/01/26.
//

import UIKit
import SwiftUI

final class GitHubUserHostingCell: UITableViewCell {
    
    static let reuseIdentifier: String = "GitHubUserHostingCell"
 
    func configure(with user: GithubUsers) {
        contentConfiguration = UIHostingConfiguration {
            GitHubUserRow(user: user)
        }
    }
    
}
