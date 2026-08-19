//
//  HomescreenView.swift
//  ProductV3
//
//  Created by Design on 18/8/26.
//
import UIKit

class HomeViewController: UIViewController {

    private let tableView = UITableView()
    private let viewModel = HomeViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()

        print("HomeViewController loaded")

        view.backgroundColor = .white

        setupTableView()

        Task {
            await loadHomePage()
        }
    }

    private func setupTableView() {
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.dataSource = self
        view.addSubview(tableView)
        tableView.register(
            UITableViewCell.self,
            forCellReuseIdentifier: "sectionCell"
        )
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }

    private func loadHomePage() async {

        print("Starting Home API...")

        do {
            try await viewModel.fetchHomePage()

            print("API SUCCESS")
            print("Total sections:", viewModel.sections.count)

            await MainActor.run {
                self.tableView.reloadData()
            }

        } catch {
            print("HOME API ERROR:")
            print(error)
        }
    }
}

extension HomeViewController: UITableViewDataSource {

    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        return viewModel.sections.count
    }

    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(
            withIdentifier: "sectionCell",
            for: indexPath
        )
        let section = viewModel.sections[indexPath.row]

        cell.textLabel?.text =
            "Section \(indexPath.row + 1) - \(section.sectionType)"

        return cell
    }
}
