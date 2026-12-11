//
//  AddTodoButton.swift
//  week7
//
//  Created by dayeon on 12/12/26.
//

import SwiftUI

struct AddTodoButton: View {
    let onTab: () -> Void
    
    var body: some View {
        Button {
            onTab()
        } label: {
            Image(systemName: "pencil")
                .font(.system(size: 30))
                .foregroundStyle(.white)
                .frame(width: 60, height: 60)
                .background(.pointRed)
                .clipShape(Circle())
                .padding(.trailing, 12)
        }
    }
}
