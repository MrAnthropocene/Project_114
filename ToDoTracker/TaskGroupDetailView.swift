//
//  TaskGroupDetailView.swift
//  ToDoTracker
//
//  Created by Saul Herrera on 5/4/26.
//

import SwiftUI

struct TaskGroupDetailView: View {
    @Binding var group: TaskGroup
    @Environment(\.horizontalSizeClass) var sizeClass
    
    var body: some View {
        List {
            Section{
                if sizeClass == .regular {
                    GroupStatsView(tasks: group.tasks)
                        .listRowInsets(EdgeInsets())
                        .listRowBackground(Color(.systemGroupedBackground))
                    }
                }
                ForEach($group.tasks) { $task in
                    HStack {
                        Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                            .foregroundStyle(task.isCompleted ? .blue : .gray)
                            .onTapGesture {
                                withAnimation{
                                    task.isCompleted.toggle()
                                }
                            }
                        TextField("Task title", text: $task.title)
                            .strikethrough(task.isCompleted)
                            .foregroundStyle(task.isCompleted ? .gray : .primary)
                        
                    }
                }
                .onDelete{ index in
                    group.tasks.remove(atOffsets: index)
                }
            }
            .navigationTitle(group.title)
            .toolbar{
                Button("Add Task") {
                    withAnimation{
                        group.tasks.append(TaskItem(title: ""))
                    }
                }
            }
        }
}
