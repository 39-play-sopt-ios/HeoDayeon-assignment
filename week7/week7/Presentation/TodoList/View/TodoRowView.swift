//
//  TodoRowView.swift
//  week7
//
//  Created by dayeon on 12/11/26.
//

import SwiftUI

struct TodoRowView: View {
    let item: TodoItem
    let onToggle: () -> Void
    
    var body: some View {
        let color = TodoColor(id: item.id)
        
        HStack(alignment: .center) {
            Text(item.title)
                .paperlogy(.light, 24)
                .foregroundStyle(.black)
                .strikethrough(item.isCompleted)
            
            Spacer()
            
            Button {
                onToggle()
            } label: {
                Image(systemName: item.isCompleted ? "checkmark.circle.fill" : "circle")
                    .font(.system(size: 16))
            }
            .foregroundStyle(.black)
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
        .background(color.background)
        .overlay {
            if item.isCompleted {
                Color.white.opacity(0.3)
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
