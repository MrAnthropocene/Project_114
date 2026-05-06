//
//  TaskModels.swift
//  ToDoTracker
//
//  Created by Saul Herrera on 5/4/26.
//

import Foundation

struct TaskItem: Identifiable, Hashable, Codable {
    var id = UUID()
    var title: String
    var isCompleted: Bool = false
}

struct TaskGroup: Identifiable, Hashable, Codable {
    var id = UUID()
    var title: String
    var symbolName: String
    var tasks: [TaskItem]
}

extension TaskGroup {
    static let sampleData: [TaskGroup] = [
        TaskGroup(title: "School", symbolName: "book.fill", tasks: [
            TaskItem(title: "Do homework"),
            TaskItem(title: "Submit assignment", isCompleted: true)
        ]),
        TaskGroup(title: "home", symbolName: "house.fill", tasks: [
            TaskItem(title: "Buy groceries")
        ])
    ]
}
