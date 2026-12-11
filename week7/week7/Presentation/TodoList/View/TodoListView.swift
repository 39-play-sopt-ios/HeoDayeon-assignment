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
                    VStack(alignment: .trailing, spacing: 8) {
                        Text("오늘 남은 할 일")
                            .paperlogy(.light, 20)
                        
                        HStack(alignment: .lastTextBaseline, spacing: 8) {
                            Text("\(viewModel.remainingCount)")
                                .paperlogy(.semiBold, 64)
                                .foregroundStyle(.black)
                            
                            Text("/ \(viewModel.totalCount)")
                                .paperlogy(.medium, 32)
                                .foregroundStyle(.gray)
                        }
                    }
                    .padding(.top, 100)
                    .padding(.bottom, 40)
                    .padding(.trailing, 20)
                    
                    VStack(spacing: 8) {
                        ForEach(viewModel.todos) { item in
                            TodoRowView(item: item) {
                                viewModel.toggle(item)
                            }
                        }
                    }
                }
            }
            
            Button {
                viewModel.openSheet()
            } label: {
                Text("+")
                    .font(.system(size: 40))
                    .foregroundStyle(.white)
                    .frame(width: 60, height: 60)
                    .background(.pointRed)
                    .clipShape(Circle())
                    .padding(.trailing, 12)
            }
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
