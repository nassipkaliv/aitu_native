// 5.3 Traffic signal with switch
func printSignalInstruction(signalColor: String) {
    switch signalColor {
    case "Red":
        print("\(signalColor): Stop")
    case "Yellow":
        print("\(signalColor): Wait")
    case "Green":
        print("\(signalColor): Go")
    default:
        print("\(signalColor): Invalid signal")
    }
}

var signalColor = "Red"
printSignalInstruction(signalColor: signalColor)
signalColor = "Yellow"
printSignalInstruction(signalColor: signalColor)
signalColor = "Green"
printSignalInstruction(signalColor: signalColor)
signalColor = "Blue"
printSignalInstruction(signalColor: signalColor)

// 5.4 Student grade with switch and ranges
func printGrade(score: Double) {
    switch score {
    case 0..<50:
        print("\(score): Fail")
    case 50..<75:
        print("\(score): Pass")
    case 75..<90:
        print("\(score): Good")
    case 90...100:
        print("\(score): Excellent")
    default:
        print("\(score): Invalid score")
    }
}

var score: Double = 42.0
printGrade(score: score)
score = 68.5
printGrade(score: score)
score = 89.9
printGrade(score: score)
score = 96.0
printGrade(score: score)
score = 120.0
printGrade(score: score)
