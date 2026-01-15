//
//  ViewController.swift
//  DemoListing
//
//  Created by Happy Guleria on 09/01/26.
//

import UIKit

class ViewController: UIViewController {

    var presenter: GitHubUsersPresenterProtocol!
    
    private let tableView = UITableView()
    private var users: [GithubUsers] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "GitHub Users"
        setupTableView()
        view.backgroundColor = .white
        presenter.viewDidLoad()
    }
    
    private func setupTableView() {
        tableView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tableView)
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
        tableView.dataSource = self
        tableView.register(GitHubUserHostingCell.self, forCellReuseIdentifier: "GitHubUserHostingCell")
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 80
        
    }
}

extension ViewController: GitHubUsersViewProtocol {
    func showGithubUser(_ user: [GithubUsers]) {
        DispatchQueue.main.async {
            self.users = user
            self.tableView.reloadData()
        }
    }
    
    func showError(_ message: String) {
        let alert = UIAlertController(
            title: "Error",
            message: message,
            preferredStyle: .alert)
        alert.addAction(.init(title: "Ok", style: .default))
        present(alert, animated: true)
    }
}

extension ViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        users.count
    }
    
    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: GitHubUserHostingCell.reuseIdentifier, for: indexPath) as! GitHubUserHostingCell
        cell.configure(with: users[indexPath.row])
        return cell
    }
}

