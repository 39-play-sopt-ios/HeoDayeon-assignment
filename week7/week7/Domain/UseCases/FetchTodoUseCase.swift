//
//  FetchTodoUseCase.swift
//  week7
//
//  Created by dayeon on 12/11/26.
//

protocol FetchTodoUseCase {
    func execute() -> [TodoItem]
}

final class DefaultFetchTodoUseCase: FetchTodoUseCase {
    private let repository: TodoRepository
    
    init(repository: TodoRepository) {
        self.repository = repository
    }
    
    func execute() -> [TodoItem] {
        repository.fetchTodos().sortedByCompletion()
    }
}
