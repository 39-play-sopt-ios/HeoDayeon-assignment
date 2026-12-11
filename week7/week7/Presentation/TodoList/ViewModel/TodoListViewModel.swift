//
//  TodoListViewModel.swift
//  week7
//
//  Created by dayeon on 12/11/26.
//

import SwiftUI
import Observation

@Observable
final class TodoListViewModel {
    private(set) var todos: [TodoItem] = []
    
    var isSheetPresented = false
    var newTitle = ""
    var remainingCount: Int {
        todos.filter { !$0.isCompleted }.count
    }
    var totalCount: Int {
        todos.count
    }
    var canAdd: Bool {
        !newTitle.trimmingCharacters(in: .whitespaces).isEmpty
    }
    
    @ObservationIgnored private let fetchTodoUseCase: FetchTodoUseCase
    @ObservationIgnored private let addTodoUseCase: AddTodoUseCase
    @ObservationIgnored private let toggleTodoCompletionUseCase: ToggleTodoCompletionUseCase
    
    init(
        fetchTodoUseCase: FetchTodoUseCase,
        addTodoUseCase: AddTodoUseCase,
        toggleTodoCompletionUseCase: ToggleTodoCompletionUseCase
    ) {
        self.fetchTodoUseCase = fetchTodoUseCase
        self.addTodoUseCase = addTodoUseCase
        self.toggleTodoCompletionUseCase = toggleTodoCompletionUseCase
    }
    
    func load() {
        todos = fetchTodoUseCase.execute()
    }
    
    func openSheet() {
        newTitle = ""
        isSheetPresented = true
    }
    
    func addTodo() {
        guard let newItem = addTodoUseCase.execute(title: newTitle) else { return }
        withAnimation { todos = (todos + [newItem]).sortedByCompletion() }
        newTitle = ""
        isSheetPresented = false
    }
    
    func toggle(_ item: TodoItem) {
        let updated = toggleTodoCompletionUseCase.execute(item)
        guard let index = todos.firstIndex(where: { $0.id == updated.id }) else { return }
        
        var newTodos = todos
        newTodos[index] = updated
        withAnimation { todos = newTodos.sortedByCompletion() }
    }
}
