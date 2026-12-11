//
//  AddTodoUseCase.swift
//  week7
//
//  Created by dayeon on 12/12/26.
//

import Foundation

protocol AddTodoUseCase {
    func execute(title: String) -> TodoItem?
}

final class DefaultAddTodoUseCase: AddTodoUseCase {
    private let repository: TodoRepository
    
    init(repository: TodoRepository) {
        self.repository = repository
    }
    
    func execute(title: String) -> TodoItem? {
        let trimmedTitle = title.trimmingCharacters(in: .whitespaces)
        guard !trimmedTitle.isEmpty else { return nil }
        return repository.addTodo(title: trimmedTitle)
    }
}
