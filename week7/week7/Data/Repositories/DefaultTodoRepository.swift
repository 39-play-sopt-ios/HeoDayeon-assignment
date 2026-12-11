//
//  DefaultTodoRepository.swift
//  week7
//
//  Created by dayeon on 12/11/26.
//

final class DefaultTodoRepository: TodoRepository {
    private let service: TodoService
    
    init(service: TodoService) {
        self.service = service
    }
    
    func fetchTodos() -> [TodoItem] {
        service.fetchTodos().map { $0.toEntity() }
    }
    
    func addTodo(title: String) -> TodoItem? {
        service.createTodo(content: title).toEntity()
    }
    
    func updateTodo(_ item: TodoItem) {
        service.updateTodo(TodoDTO(entity: item))
    }
}
