//
//  TodoRepository.swift
//  week7
//
//  Created by dayeon on 12/11/26.
//

protocol TodoRepository {
    func fetchTodos() -> [TodoItem]
    func addTodo(title: String) -> TodoItem?
    func updateTodo(_ item: TodoItem)
}
