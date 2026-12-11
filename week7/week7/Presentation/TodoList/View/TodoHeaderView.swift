//
//  TodoHeaderView.swift
//  week7
//
//  Created by dayeon on 12/12/26.
//

import SwiftUI

struct TodoHeaderView: View {
    var remainingCount: Int
    var totalCount: Int
    
    var body: some View {
        VStack(alignment: .trailing, spacing: 8) {
            Text("오늘 남은 할 일")
                .paperlogy(.light, 20)
            
            HStack(alignment: .lastTextBaseline, spacing: 8) {
                Text("\(remainingCount)")
                    .paperlogy(.semiBold, 64)
                    .foregroundStyle(.black)
                
                Text("/ \(totalCount)")
                    .paperlogy(.medium, 32)
                    .foregroundStyle(.gray)
            }
        }
        .padding(.top, 100)
        .padding(.bottom, 40)
        .padding(.trailing, 20)
    }
}
