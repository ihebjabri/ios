//
//  IdentifiableDate.swift
//  ToDoList
//
//

import Foundation

struct IdentifiableDate: Identifiable {
    let id = UUID()
    let date: Date
}
