//
//  StatisticsView.swift
//  library
//
//  Created by Will Peterson on 11/22/26.
//

import SwiftUI

struct StatisticsView: View {
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Text("Statistics")
                    .font(.title)
                    .fontWeight(.bold)
                Spacer()
            }
            
            Spacer()
        }
        .padding()
    }
}

#Preview {
    StatisticsView()
}
