//
//  WeatherCardView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 15.03.2026.
//

import SwiftUI
import WeatherKit
import CoreLocation

struct WeatherCardView: View {

    let temperature: String
    let condition: String
    let suggestion: String

    var body: some View {
        HStack(alignment: .center, spacing: 0) {

            // left side
            VStack(alignment: .leading, spacing: 3) {
                Text(temperature)
                    .font(.custom("DMSans-Light", size: 28))
                    .foregroundStyle(.white)

                Text(condition)
                    .font(.custom("DMSans-Medium", size: 12))
                    .foregroundStyle(.white.opacity(0.8))

                if !suggestion.isEmpty {
                    Text(suggestion)
                        .font(.custom("DMSans-Regular", size: 11))
                        .foregroundStyle(.white.opacity(0.65))
                        .padding(.top, 2)
                }
            }

            Spacer()

            // right side
            Image(systemName: weatherIcon)
                .font(.system(size: 36, weight: .light))
                .foregroundStyle(.white.opacity(0.9))
        }
        .padding(.horizontal, 18)
        .padding(.vertical, 14)
        .background(weatherGradient)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    // MARK: - Icon
    private var weatherIcon: String {
            let c = condition.lowercased()
            if c.contains("rain") || c.contains("drizzle") { return "cloud.rain.fill" }
            if c.contains("snow")                           { return "snowflake" }
            if c.contains("partly")                         { return "cloud.sun.fill" }
            if c.contains("cloud")                          { return "cloud.fill" }
            if c.contains("clear") || c.contains("sunny")  { return "sun.max.fill" }
            if c.contains("wind")                           { return "wind" }
            if c.contains("fog") || c.contains("haze")     { return "cloud.fog.fill" }
            if c.contains("thunder") || c.contains("storm"){ return "cloud.bolt.rain.fill" }
            return "cloud.sun.fill"
        }

    // MARK: - Gradient
    private var weatherGradient: LinearGradient {
        let c = condition.lowercased()
        if c.contains("rain") || c.contains("drizzle") {
            return LinearGradient(colors: [Color(hex: "#4A6FA5"), Color(hex: "#6B8EBF")],
                                  startPoint: .topLeading, endPoint: .bottomTrailing)
        }
        if c.contains("snow") {
            return LinearGradient(colors: [Color(hex: "#6B8CAE"), Color(hex: "#9BB5CC")],
                                  startPoint: .topLeading, endPoint: .bottomTrailing)
        }
        if c.contains("cloud") {
            return LinearGradient(colors: [Color(hex: "#6B7F94"), Color(hex: "#8E9FAF")],
                                  startPoint: .topLeading, endPoint: .bottomTrailing)
        }
        // default: clean weather
        return LinearGradient(colors: [Color(hex: "#4A7FA5"), Color(hex: "#6B9EBF")],
                               startPoint: .topLeading, endPoint: .bottomTrailing)
    }
}
