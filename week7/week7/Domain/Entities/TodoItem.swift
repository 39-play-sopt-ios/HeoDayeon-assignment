//
//  TodoItem.swift
//  week7
//
//  Created by dayeon on 12/11/26.
//

struct TodoItem: Identifiable {
    let id: Int
    let title: String
    var isCompleted: Bool
}

extension Array where Element == TodoItem {
    func sortedByCompletion() -> [TodoItem] {
        sorted { ($0.isCompleted ? 1 : 0, $0.id) < ($1.isCompleted ? 1 : 0, $1.id) }
    }
}
