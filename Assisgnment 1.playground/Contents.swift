import UIKit

var greeting = "Hello, playground"
//
//  Assignment 1 MD103.swift
//  Project103 CH4
//
//  Created by Ramone Hayes on 11/4/25.
//
    // 1 Array of student names
    let students = ["Norman", "Brendon", "Kevin", "Tommy", "Ethan"]

    // 2 Dictionary of grades (key: student name, value: array of Ints)
    let studentGrades: [String: [Int]] = [
        "Norman": [85, 90, 78],
        "Brendon": [92, 88, 95],
        "Kevin": [70, 75, 68],
        "Tommy": [88, 82, 91],
        "Ethan": [95, 97, 93]
    ]

    // 3 Print summary
    print("Student Record Summary:\n")

    for student in students {
        if let grades = studentGrades[student] {
            // Calculate the average using reduce
            let total = grades.reduce(0, +)
            let average = Double(total) / Double(grades.count)
            
            // Print details
            print("Student: \(student)")
            print("Grades: \(grades)")
            print(String(format: "Average: %.2f", average))
            print("") // extra line for readability
        } else {
            // Handle if student name not found in dictionary
            print("No grades found for \(student)\n")
        }
    }
