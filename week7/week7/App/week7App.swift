//
//  week7App.swift
//  week7
//
//  Created by dayeon on 12/11/26.
//

import SwiftUI

@main
struct week7App: App {
    @State private var viewModel: TodoListViewModel = {
        let service = MockTodoService()
        let repository = DefaultTodoRepository(service: service)
        
        let fetchUseCase = DefaultFetchTodoUseCase(repository: repository)
        let addUseCase = DefaultAddTodoUseCase(repository: repository)
        let toggleUseCase = DefaultToggleTodoCompletionUseCase(repository: repository)
        
        return TodoListViewModel(
            fetchTodoUseCase: fetchUseCase,
            addTodoUseCase: addUseCase,
            toggleTodoCompletionUseCase: toggleUseCase
        )
    }()
    
    var body: some Scene {
        WindowGroup {
            TodoListView(viewModel: viewModel)
        }
    }
}
