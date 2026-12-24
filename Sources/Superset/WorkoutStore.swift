import SwiftUI

// stores LoggedSets
@MainActor
class WorkoutStore: ObservableObject {
    @Published var sets: [LoggedSet] = []
    @Published var currentWorkout: Workout? = nil
    @Published var history: [Workout] = []

    //file path for saves
    let fileUrl = URL.documentsDirectory.appending(path: "loggedSets.json")
    let historyUrl = URL.documentsDirectory.appending(path: "workoutHistory.json")
    let workoutUrl = URL.documentsDirectory.appending(path: "currentWorkout.json")

    init() {
        load()
        loadCurrentWorkout()
        loadHistory()
    }

    //adds set to the LoggedSets array
    func add(_ set: LoggedSet) {
        sets.append(set)
        save()
    }

    func startWorkout() {
        currentWorkout = Workout(date: Date(), exercises: [])
        saveCurrentWorkout()
    }

    func discardWorkout() {
        currentWorkout = nil
        saveCurrentWorkout()
    }

    func finishWorkout() {
        if let workout = currentWorkout { 
            history.append(workout)
            currentWorkout = nil
            saveCurrentWorkout()
            saveHistory()
        }
        
    }

    //saves LoggedSets to file
    func save() {
        do {
            let data = try JSONEncoder().encode(sets)
            try data.write(to: fileUrl)
        } catch {
            print("Saving sets failed: \(error)")
        }
    }

    //save current workout to file
    func saveHistory() {
        do {
            let data = try JSONEncoder().encode(history)
            try data.write(to: historyUrl)
        } catch {
            print("Saving history failed: \(error)")
        }
    }

    //save current workout to file 
    func saveCurrentWorkout() {
        do {
            let data = try JSONEncoder().encode(currentWorkout)
            try data.write(to: workoutUrl)
        } catch {
            print("Saving current workout failed: \(error)")
        }
    }

    //loads LoggedSets from file
    func load() {
        do {
            let data = try Data(contentsOf: fileUrl)
            sets = try JSONDecoder().decode([LoggedSet].self, from: data)
        } catch {
            print("Loading sets failed: \(error)")
        }
    }

    func loadCurrentWorkout() {
        do {
            let data = try Data(contentsOf: workoutUrl)
            currentWorkout = try JSONDecoder().decode(Workout?.self, from: data)
        } catch {
            print("Loading current workout failed: \(error)")
        }
    }

    func loadHistory() {
        do {
            let data = try Data(contentsOf: historyUrl)
            history = try JSONDecoder().decode([Workout].self, from: data)
        } catch {
            print("Loading history failed: \(error)")
        }
    }




}