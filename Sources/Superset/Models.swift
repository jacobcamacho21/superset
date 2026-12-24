import Foundation

//data model for logged sets
struct LoggedSet: Codable {
    let exerciseName: String
    let date: Date
    let weight: Double
    let reps: Int
    let rir: Int
    
    var volume: Double {Double(reps) * weight}
}

//data model for exercises (ContentView.swift)
struct Exercise {
    let name: String 
    let muscleGroup: String 
    let equipment: String 
}


struct WorkoutExercise: Codable {
    var exerciseName: String
    var sets: [LoggedSet]
}

struct Workout: Codable {
    var date: Date
    var exercises: [WorkoutExercise]
}