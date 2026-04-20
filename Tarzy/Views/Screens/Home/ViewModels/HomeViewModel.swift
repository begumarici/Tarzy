//
//  HomeViewModel.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 7.03.2026.
//

import Foundation
import Observation
import WeatherKit
import CoreLocation
import SwiftData

@Observable
final class HomeViewModel {
    
    // MARK: - Home State
    enum HomeState {
        case empty // 0 outfit
        case partial // 1-4 outfit
        case ready // 5+ outfit
    }
    
    // MARK: - Today State
    enum TodayState {
        case suggestion(Outfit) // app suggests
        case confirmed(Outfit) // user logged an outfit today
        case noOutfits // there is no outfit to suggest
    }
    
    // MARK: - Data
    var outfits: [Outfit] = []
    var wearEntries: [WearEntry] = []
    
    // MARK: - Weather
    var temperature: String = "..."
    var weatherCondition: String = "Loading"
    var weatherSuggestion: String = ""
    
    // MARK: - Today
    var todayState: TodayState = .noOutfits
    
    // MARK: - Computed: Home State
    var homeState: HomeState {
        if outfits.isEmpty { return .empty }
        if outfits.count < 5 { return .partial }
        return .ready
    }
    
    // MARK: - Header
    var greeting: String {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 6..<12: return "Good morning"
        case 12..<17: return "Good afternoon"
        case 17..<22: return "Good evening"
        default: return "Good night"
        }
    }
    
    var dateString: String {
        Date().dateString
    }
    
    // MARK: - Nudge
    var nudgeMessage: String {
        let remaining = max(0, 5 - outfits.count)
        return "Add \(remaining) more outfit\(remaining == 1 ? "" : "s") so I can start suggesting what to wear"
    }
    
    // MARK: - Forgotten Outfit
    var forgottenOutfit: Outfit? {
        outfits
            .filter { ($0.daysSinceLastWorn ?? 0) >= 14 }
            .sorted { ($0.daysSinceLastWorn ?? 0) > ($1.daysSinceLastWorn ?? 0) }
            .first
    }
    
    // MARK: - Sync
    func update(wearEntries: [WearEntry], outfits: [Outfit]) {
        self.wearEntries = wearEntries
        self.outfits = outfits
        refreshTodayState()
    }
    
    // MARK: - Today State Logic
    private func refreshTodayState() {
        // is today already logged?
        if let todayEntry = wearEntries.first(where: { $0.date.isToday }) {
            todayState = .confirmed(todayEntry.outfit)
            return
        }
        // is there any outfit to suggest?
        if let suggested = suggestOutfit() {
            todayState = .suggestion(suggested)
        } else {
            todayState = .noOutfits
        }
    }
    
    func refreshTodayStatePublic() {
        refreshTodayState()
    }
    
    // MARK: - Suggestion Algorithm
    private var suggestionIndex: Int = 0

    private func suggestOutfit() -> Outfit? {
        guard !outfits.isEmpty else { return nil }
        
        let currentSeason = Season.current
        let recentlyWornIDs = Set(
            wearEntries
                .filter { $0.daysAgo <= 7 }
                .map { $0.outfit.persistentModelID }
        )
        
        var candidates = outfits
            .filter { !recentlyWornIDs.contains($0.persistentModelID) }
           
        if candidates.isEmpty {
            let wornVeryRecentlyIDs = Set(
                wearEntries
                    .filter { $0.daysAgo <= 1 }
                    .map { $0.outfit.persistentModelID }
                )
            candidates = outfits.filter { !wornVeryRecentlyIDs.contains($0.persistentModelID)}
        }
        
        let pool = candidates.isEmpty ? outfits : candidates
        
        let sortedPool = pool.sorted {
            let aMatch = $0.season == currentSeason
            let bMatch = $1.season == currentSeason
            
            if aMatch != bMatch { return aMatch }
            
            return ($0.daysSinceLastWorn ?? Int.max) > ($1.daysSinceLastWorn ?? Int.max)
        }
        
        let safeIndex = suggestionIndex % sortedPool.count
        return sortedPool[safeIndex]
    }

    
    // MARK: - User Actions
    /// calls on "Wear It" button
    func confirmSuggestion(_ outfit: Outfit, context: ModelContext) {
        WearService.addWear(to: outfit, date: Date(), context: context)
        todayState = .confirmed(outfit)
    }

    /// calls on "Show another" button
    func showNextSuggestion() {
        suggestionIndex += 1
        refreshTodayState()
    }
    
    /// calls on "Change" button
    func changeTodaysOutfit(context: ModelContext) {
        // find today's entry and delete it
        if let todayEntry = wearEntries.first(where: { $0.date.isToday }) {
            WearService.removeWear(todayEntry, context: context)
        }
        // back to suggestion state
        suggestionIndex = 0
        refreshTodayState()
    }

    // MARK: - Weather
    @MainActor
    func fetchWeather(for location: CLLocation) async {
        do {
            let service = WeatherService.shared
            let weather = try await service.weather(for: location)
            let temp = weather.currentWeather.temperature
            temperature = temp.converted(to: .celsius).value.formatted(.number.precision(.fractionLength(0))) + "°C"
            weatherCondition = weather.currentWeather.condition.description
            weatherSuggestion = makeSuggestion(condition: weather.currentWeather.condition,
                                               temp: temp.converted(to: .celsius).value)
        } catch {
        
        }
    }

    private func makeSuggestion(condition: WeatherCondition, temp: Double) -> String {
        if temp < 10 { return "Bundle up today, it's cold outside" }
        if temp < 16 { return "Outerwear recommended today" }
        if condition == .rain || condition == .drizzle { return "Don't forget your raincoat" }
        if temp > 28 { return "Light clothing recommended today" }
        return ""
    }
}
