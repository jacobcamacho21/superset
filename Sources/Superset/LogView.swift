import SwiftUI

struct LogView: View {
    let exercise: Exercise
    @ObservedObject var store: WorkoutStore
    var exerciseSets: [LoggedSet] {
        store.sets.filter { $0.exerciseName == exercise.name }
    }
    @State private var weight = ""
    @State private var reps = ""
    @State private var rir = 2

    //Set modal
    var body: some View {
        Form {
            TextField("Weight (lbs)", text: $weight)
                .keyboardType(.decimalPad)
            TextField("Reps", text: $reps)
                .keyboardType(.numberPad)
            Stepper("RIR: \(rir)", value: $rir, in: 0...5)
            Button("Add set") { addSet()}

            ForEach(exerciseSets.indices, id: \.self) { i in
                Text("\(exerciseSets[i].weight.formatted()) lb × \(exerciseSets[i].reps)")
            }

        }
        .navigationTitle(exercise.name)
    }

    //adds a set to the loggedSets array
    func addSet() {
    if let w = Double(weight), let r = Int(reps) {
        store.add(LoggedSet(exerciseName: exercise.name, date: Date(), weight: w, reps: r, rir: rir))
        }
    }
}