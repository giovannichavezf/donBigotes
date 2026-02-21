//
//  BranchDetailViewController.swift
//  DonBigotes
//
//  Created by Giovanni Chávez Flores on 23/01/26.
//
import Foundation
import CoreLocation
import MapKit
import UIKit


final class BranchDetailViewController: UIViewController {

    private let viewModel: BranchDetailViewModel
    private let scrollView = UIScrollView()
    private let contentStack = UIStackView()
    private let mapView = MKMapView()

    init(branch: Branch) {
        self.viewModel = BranchDetailViewModel(branch: branch)
        super.init(nibName: nil, bundle: nil)
        title = branch.name
    }

    required init?(coder: NSCoder) { fatalError() }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupUI()
        setupMap()
    }

    private func setupUI() {
        contentStack.axis = .vertical
        contentStack.spacing = 12
        contentStack.translatesAutoresizingMaskIntoConstraints = false

        scrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        scrollView.addSubview(contentStack)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            contentStack.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            contentStack.topAnchor.constraint(equalTo: scrollView.topAnchor, constant: 16),
            contentStack.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor)
        ])

        addSectionLabel(text: "Address")
        addLabel(viewModel.branch.address)
        addSeparator()

        addSectionLabel(text: "Phone")
        addLabel(viewModel.branch.phone)
        addSeparator()

        addSectionLabel(text: "Opening Hours")
        addLabel("Monday - Friday: \(viewModel.hoursText(viewModel.branch.openingHours.weekdays))")
        addLabel("Saturday: \(viewModel.hoursText(viewModel.branch.openingHours.saturday))")
        addLabel("Sunday: \(viewModel.hoursText(viewModel.branch.openingHours.sunday))")
        addSeparator()

        addSectionLabel(text: "Services")
        addLabel(viewModel.branch.services.joined(separator: " • "))
        addSeparator()

        mapView.heightAnchor.constraint(equalToConstant: 300).isActive = true
        contentStack.addArrangedSubview(mapView)

    }

    private func addLabel(_ text: String) {
        let label = UILabel()
        label.text = text
        label.numberOfLines = 0
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 16)
        contentStack.addArrangedSubview(label)
    }


    private func setupMap() {
        let coord = CLLocationCoordinate2D(
            latitude: viewModel.branch.location.latitude,
            longitude: viewModel.branch.location.longitude
        )

        let annotation = MKPointAnnotation()
        annotation.coordinate = coord
        annotation.title = viewModel.branch.name
        mapView.addAnnotation(annotation)

        mapView.setRegion(
            MKCoordinateRegion(
                center: coord,
                latitudinalMeters: 800,
                longitudinalMeters: 800
            ),
            animated: false
        )
    }
    
    private func addSectionLabel(text: String) {
        let label = UILabel()
        label.text = text
        label.font = .boldSystemFont(ofSize: 18)
        label.textColor = .secondaryLabel
        label.textAlignment = .center
        contentStack.addArrangedSubview(label)
    }

    private func addSeparator() {
        let view = UIView()
        view.backgroundColor = .systemGray5
        view.heightAnchor.constraint(equalToConstant: 1).isActive = true
        contentStack.addArrangedSubview(view)
        contentStack.setCustomSpacing(20, after: view)
    }

}

