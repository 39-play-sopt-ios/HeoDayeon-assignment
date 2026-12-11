//
//  ToggleTodoCompletionUseCase.swift
//  week7
//
//  Created by dayeon on 12/11/26.
//

protocol ToggleTodoCompletionUseCase {
    func execute(_ item: TodoItem) -> TodoItem
}

final class DefaultToggleTodoCompletionUseCase: ToggleTodoCompletionUseCase {
    private let repository: TodoRepository
    
    init(repository: TodoRepository) {
        self.repository = repository
    }
    
    func execute(_ item: TodoItem) -> TodoItem {
        var updatedItem = item
        updatedItem.isCompleted.toggle()
        repository.updateTodo(updatedItem)
        return updatedItem
    }
}
