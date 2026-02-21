//
//  BranchDetailViewModel.swift
//  DonBigotes
//
//  Created by Giovanni Chávez Flores on 23/01/26.
//

import Foundation

final class BranchDetailViewModel {
    let branch: Branch

    init(branch: Branch) {
        self.branch = branch
    }

    func hoursText(_ day: DayHours?) -> String {
        guard let day else { return "Closed" }
        return "\(day.open) - \(day.close)"
    }
}



