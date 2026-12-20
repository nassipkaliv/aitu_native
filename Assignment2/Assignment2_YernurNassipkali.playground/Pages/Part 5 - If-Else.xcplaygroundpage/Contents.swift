// 5.1 Human status with if-else
func printHumanStatus(age: Int) {
    if age < 13 {
        print("Age \(age): Child")
    } else if age < 18 {
        print("Age \(age): Teenager")
    } else {
        print("Age \(age): Adult")
    }
}

var age = 8
printHumanStatus(age: age)
age = 15
printHumanStatus(age: age)
age = 19
printHumanStatus(age: age)

// 5.2 Temperature with an else if chain
func printTemperatureLabel(temperature: Int) {
    if temperature < 0 {
        print("\(temperature)°C: Freezing")
    } else if temperature <= 15 {
        print("\(temperature)°C: Cold")
    } else if temperature <= 30 {
        print("\(temperature)°C: Warm")
    } else {
        print("\(temperature)°C: Hot")
    }
}

var temperature = -25
printTemperatureLabel(temperature: temperature)
temperature = 8
printTemperatureLabel(temperature: temperature)
temperature = 24
printTemperatureLabel(temperature: temperature)
temperature = 35
printTemperatureLabel(temperature: temperature)
