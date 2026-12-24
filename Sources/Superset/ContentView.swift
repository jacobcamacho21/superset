import SwiftUI

//lists exercises
struct ContentView: View {
    let exercises = [
        Exercise(name: "Bench Press", muscleGroup: "Chest", equipment: "Barbell"),
        Exercise(name: "Incline Dumbbell Press", muscleGroup: "Chest", equipment: "Dumbbell"),
        Exercise(name: "Cable Chest Fly", muscleGroup: "Chest", equipment: "Cable Machine"),
        Exercise(name: "Hex Press", muscleGroup: "Chest", equipment: "Dumbbell"),
    ]

    @StateObject private var store = WorkoutStore()

    var body: some View {
        NavigationStack {
            List {
                Section("TEST (temporary)") {
                    Text(store.currentWorkout == nil ? "No workout running" : "Workout running")
                    Button("Start workout") { 
                        store.startWorkout() 
                        
                        }
                    Button("Discard workout") { store.discardWorkout() }
                    }   
                }
            }
            .navigationTitle("Superset")
        }
        
    }


