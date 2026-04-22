//
//  CalendarHeaderView.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 18.03.2026.
//

import SwiftUI

struct CalendarHeaderView: View {
    let weekTitle: String
    let isCurrentWeek: Bool
    let onPrevious: () -> Void
    let onNext: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Calendar")
                .font(.custom("DMSans-Regular", size: 26))
                .foregroundStyle(Color.themeText)
                .padding(.horizontal, 20)
                .padding(.top, 16)
            
            // week nav
            HStack {
                Button {
                    onPrevious()
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundStyle(Color.themeAccent)
                        .frame(width: 34, height: 34)
                        .background(Color.themeAccentSoft)
                        .clipShape(Circle())
                }
                
                Spacer()
                
                Text(weekTitle)
                    .font(.custom("DMSans-SemiBold", size: 14))
                    .foregroundStyle(Color.themeText)
                
                Spacer()
                
                Button {
                    onNext()
                } label: {
                    Image(systemName: "chevron.right")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundStyle(isCurrentWeek ? Color.themeTextSoft : Color.themeAccent)
                        .frame(width: 34, height: 34)
                        .background(isCurrentWeek ? Color.themeSurface2 : Color.themeAccentSoft)
                        .clipShape(Circle())
                }
                .disabled(isCurrentWeek)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 12)
        }
    }
}
