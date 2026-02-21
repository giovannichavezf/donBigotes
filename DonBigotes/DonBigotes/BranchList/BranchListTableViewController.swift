//
//  BranchListTableViewController.swift
//  DonBigotes
//
//  Created by Giovanni Chávez Flores on 23/01/26.
//

import UIKit

final class BranchListTableViewController: UITableViewController {

    private let viewModel: BranchListViewModel

    init(store: Store) {
        self.viewModel = BranchListViewModel(branches: store.branches)
        super.init(style: .plain)
        title = "Branches"
    }

    required init?(coder: NSCoder) { fatalError() }

    override func tableView(_ tableView: UITableView,
                            numberOfRowsInSection section: Int) -> Int {
        viewModel.branches.count
    }

    override func tableView(_ tableView: UITableView,
                            cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = UITableViewCell(style: .subtitle, reuseIdentifier: nil)
        let branch = viewModel.branches[indexPath.row]
        cell.textLabel?.text = branch.name
        cell.detailTextLabel?.text = branch.address
        cell.accessoryType = .disclosureIndicator
        return cell
    }

    override func tableView(_ tableView: UITableView,
                            didSelectRowAt indexPath: IndexPath) {

        let branch = viewModel.branches[indexPath.row]
        let vc = BranchDetailViewController(branch: branch)
        navigationController?.pushViewController(vc, animated: true)
    }
}

