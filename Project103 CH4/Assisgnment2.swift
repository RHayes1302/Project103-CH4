//
//  Assisgnment2.swift
//  Project103 CH4
//
//  Created by Ramone Hayes on 11/6/25.
//

import SwiftUI

struct Student: Identifiable {
    let id = UUID()
    var name: String
    var grades: [Double]
    
    var average: Double {
        grades.reduce(0, +) / Double(grades.count)
    }
}

struct StudentGradesView: View {
    // 1. State variables
    @State private var students: [Student] = [
        Student(name: "Norman", grades: [85, 90, 80]),
        Student(name: "Brendon", grades: [88, 76, 92]),
        Student(name: "Kevin", grades: [95, 89, 93]),
        Student(name: "Tommy", grades: [72, 78, 70]),
        Student(name: "Ethan", grades: [90, 94, 88])
    ]
    
    @State private var isAscending: Bool = true
    
    // 2. Computed property for course average
    var courseAverage: Double {
        let allGrades = students.flatMap { $0.grades }
        let total = allGrades.reduce(0, +)
        return total / Double(allGrades.count)
    }
    
    var body: some View {
        NavigationView {
            VStack {
                Text("Course Average: \(String(format: "%.2f", courseAverage))")
                    .font(.title2)
                    .bold()
                    .padding(.top)
                
                Divider()
                
                List {
                    ForEach(students) { student in
                        HStack {
                            Text(student.name)
                                .font(.headline)
                            Spacer()
                            Text(String(format: "%.2f", student.average))
                                .font(.subheadline)
                                .foregroundStyle(.blue)
                        }
                        .padding(.vertical, 5)
                    }
                }

                Button(action: {
                    withAnimation {
                        if isAscending {
                            students.sort { $0.average > $1.average }
                        } else {
                            students.sort { $0.average < $1.average }
                        }
                        isAscending.toggle()
                    }
                }) {
                    Label(
                        isAscending ? "Sort Descending" : "Sort Ascending",
                        systemImage: isAscending ? "arrow.down.circle" : "arrow.up.circle"
                    )
                    .padding()
                    .background(Color.blue)
                    .foregroundStyle(.white)
                    .clipShape(Capsule())
                }
                .padding(.bottom)
            }
            .navigationTitle("Student Grades")
        }
    }
}

#Preview {
    StudentGradesView()
}
