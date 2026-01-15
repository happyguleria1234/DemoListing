//
//  GitHubUserRow.swift
//  DemoListing
//
//  Created by Happy Guleria on 15/01/26.
//

import SwiftUI

struct GitHubUserRow: View {
    
    let user: GithubUsers
    
    var body: some View {
        HStack(spacing: 12) {
            
            AsyncImage(url: URL(string: user.avatar_url)) { image in
                image
                    .resizable()
                    .scaledToFill()
            }
            placeholder: {
                Color.gray.opacity(0.3)
            }
            .frame(width: 50,height: 50)
            .clipShape(.circle)
            
            VStack(alignment: .leading, spacing: 5) {
                Text(user.login.capitalized)
                    .font(.headline)
                
                Text("GitHub ID: \(user.id)")
                    .foregroundColor(.secondary)
                    .font(.subheadline)
            }
            Spacer()
        }
        .padding(.vertical, 8)
    }
}
