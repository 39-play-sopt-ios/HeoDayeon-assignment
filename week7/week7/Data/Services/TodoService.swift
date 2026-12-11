//
//  TodoService.swift
//  week7
//
//  Created by dayeon on 12/11/26.
//

protocol TodoService {
    func fetchTodos() -> [TodoDTO]
    func createTodo(content: String) -> TodoDTO
    func updateTodo(_ dto: TodoDTO)
}
