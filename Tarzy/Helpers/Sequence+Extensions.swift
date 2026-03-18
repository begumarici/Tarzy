//
//  Sequence+Extensions.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 15.03.2026.
//

// NOT using right now
extension Sequence where Element: Hashable {
    /// a cloth can be exist in more than one outfit
    /// used to eliminate repetitions when calculating statistics
    func uniqued() -> [Element] {
        var seen = Set<Element>()
        return filter { seen.insert($0).inserted }
    }
}
