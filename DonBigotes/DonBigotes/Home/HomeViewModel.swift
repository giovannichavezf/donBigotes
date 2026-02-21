//
//  HomeViewModel.swift
//  DonBigotes
//
//  Created by Giovanni Chávez Flores on 23/01/26.
//

import Foundation

final class HomeViewModel {

    private(set) var store: Store?

    func loadData() {
        guard let url = Bundle.main.url(forResource: "don_bigotes", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let response = try? JSONDecoder().decode(StoreResponse.self, from: data)
        else { return }

        store = response.store
    }
}

