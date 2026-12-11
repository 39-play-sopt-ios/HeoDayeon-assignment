//
//  TodoDTO.swift
//  week7
//
//  Created by dayeon on 12/11/26.
//

struct TodoDTO: Codable {
    let todoID: Int
    let content: String
    var isDone: Bool
}

extension TodoDTO {
    func toEntity() -> TodoItem {
        TodoItem(id: todoID, title: content, isCompleted: isDone)
    }
    
    init(entity: TodoItem) {
        self.todoID = entity.id
        self.content = entity.title
        self.isDone = entity.isCompleted
    }
}
