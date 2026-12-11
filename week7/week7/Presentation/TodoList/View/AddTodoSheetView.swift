//
//  AddTodoSheetView.swift
//  week7
//
//  Created by dayeon on 12/12/26.
//

import SwiftUI

struct AddTodoSheetView: View {
    @Binding var title: String
    let canAdd: Bool
    let onAdd: () -> Void
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("TODO 추가")
                .paperlogy(.regular, 24)
                .padding(.bottom, 12)
                .padding(.top, 20)
            
            TextField(
                "",
                text: $title,
                prompt: Text("할 일을 입력하세요")
                    .foregroundStyle(.gray)
            )
            .foregroundStyle(.black)
            .paperlogy(.light, 16)
            .padding(.vertical, 6)
            .padding(.horizontal, 4)
            .frame(maxWidth: .infinity)
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .padding(.bottom, 24)
            
            Button {
                onAdd()
            } label: {
                Text("추가")
                    .paperlogy(.semiBold, 12)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(canAdd ? Color.pointRed : Color.gray.opacity(0.4))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .disabled(!canAdd)
        }
        .padding(.horizontal, 24)
    }
}
