/*
 Assignment 2. Swift Fundamentals
 Student: Yernur Nassipkali, SE-2517
 This file covers comments, variables, data types,
 operators, conditional statements and loops.
*/

// Prints a greeting to the console
print("Hello, Swift!")

/// Returns a greeting for the given student.
/// - Parameter name: The student's name.
/// - Returns: A ready-to-print greeting.
func makeGreeting(name: String) -> String {
    return "Hello, \(name)!"
}

print(makeGreeting(name: "Yernur"))
