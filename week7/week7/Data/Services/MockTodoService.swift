//
//  MockTodoService.swift
//  week7
//
//  Created by dayeon on 12/11/26.
//

final class MockTodoService: TodoService {
    private var storage: [TodoDTO] = [
        TodoDTO(todoID: 1, content: "7셈 기본 과제", isDone: true),
        TodoDTO(todoID: 2, content: "왕초스 과제", isDone: false),
        TodoDTO(todoID: 3, content: "교수님께 메일 드리기", isDone: false),
        TodoDTO(todoID: 4, content: "재활용 버리기", isDone: false),
        TodoDTO(todoID: 5, content: "키친타올 사기", isDone: false),
        TodoDTO(todoID: 6, content: "심화 과제 도전", isDone: false),
    ]
    
    func fetchTodos() -> [TodoDTO] {
        storage
    }
    
    func createTodo(content: String) -> TodoDTO {
        let newID = (storage.map(\.todoID).max() ?? 0) + 1
        let newTodo = TodoDTO(todoID: newID, content: content, isDone: false)
        storage.append(newTodo)
        return newTodo
    }
    
    func updateTodo(_ dto: TodoDTO) {
        guard let index = storage.firstIndex(where: { $0.todoID == dto.todoID }) else { return }
        storage[index] = dto
    }
}
