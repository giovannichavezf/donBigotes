//
//  HomeViewController.swift
//  DonBigotes
//
//  Created by Giovanni Chávez Flores on 23/01/26.
//

import UIKit


final class HomeViewController: UIViewController {
    
    private let logoImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.heightAnchor.constraint(equalToConstant: 120).isActive = true
        return imageView
    }()

    private let viewModel = HomeViewModel()

    private let titleLabel = UILabel()
    private let sloganLabel = UILabel()
    private let descriptionLabel = UILabel()
    private let button = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        title = "Don Bigotes"

        viewModel.loadData()
        setupUI()
        configure()
    }

    private func setupUI() {
        titleLabel.font = .boldSystemFont(ofSize: 32)
        addSeparator()
        sloganLabel.font = .italicSystemFont(ofSize: 18)
        sloganLabel.textAlignment = .justified
        addSeparator()
        descriptionLabel.numberOfLines = 0
        var config = UIButton.Configuration.tinted()
        config.title = "View Branches"
        config.cornerStyle = .capsule
        
        let button = UIButton(configuration: config)
        
        
        button.addTarget(self, action: #selector(showBranches), for: .touchUpInside)

        let stack = UIStackView(arrangedSubviews: [
            logoImageView ,titleLabel, sloganLabel, descriptionLabel, button
        ])
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
    
    
    private func loadLogo(from urlString: String) {
        guard let url = URL(string: urlString) else {
            logoImageView.image = UIImage(systemName: "dog")
            return
        }

        URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
            guard let data, let image = UIImage(data: data) else {
                DispatchQueue.main.async {
                    self?.logoImageView.image = UIImage(systemName: "dog")
                }
                return
            }

            DispatchQueue.main.async {
                self?.logoImageView.image = image
            }
        }.resume()
    }
    
    private func addSeparator() {
        let view = UIView()
        view.backgroundColor = .systemGray5
        view.heightAnchor.constraint(equalToConstant: 1).isActive = true
    }


    private func configure() {
        guard let store = viewModel.store else { return }
        titleLabel.text = store.name
        sloganLabel.text = store.slogan
        descriptionLabel.text = store.description
        loadLogo(from: store.logoURL)
    }

    @objc private func showBranches() {
        let vc = BranchListTableViewController(store: viewModel.store!)
        navigationController?.pushViewController(vc, animated: true)
    }
    
}




