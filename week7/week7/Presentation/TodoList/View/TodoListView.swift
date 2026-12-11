//
//  TodoListView.swift
//  week7
//
//  Created by dayeon on 12/11/26.
//

import SwiftUI

struct TodoListView: View {
    @State var viewModel: TodoListViewModel
    
    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            ScrollView {
                VStack(alignment: .trailing) {
                    TodoHeaderView(
                        remainingCount: viewModel.remainingCount,
                        totalCount: viewModel.totalCount
                    )
                    
                    VStack(spacing: 8) {
                        ForEach(viewModel.todos) { item in
                            TodoRowView(item: item) {
                                viewModel.toggle(item)
                            }
                        }
                    }
                }
            }
            
            AddTodoButton(onTab: viewModel.openSheet)
        }
        .padding(.vertical, 16)
        .padding(.horizontal, 12)
        .onAppear {
            viewModel.load()
        }
        .background(.bgGray)
        .sheet(isPresented: $viewModel.isSheetPresented) {
            AddTodoSheetView(title: $viewModel.newTitle, canAdd: viewModel.canAdd, onAdd: viewModel.addTodo)
                .presentationDetents([.height(200)])
                .presentationDragIndicator(.visible)
                .presentationBackground(.white)
        }
        
    }
}
