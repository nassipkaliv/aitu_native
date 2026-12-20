// 1. Constant: the value never changes
let universityName = "Astana IT University"

// 2. Variable: the value is updated on the next line
var completedTasks = 1
completedTasks = 2

print(universityName, completedTasks)

// 3. Naming: PascalCase for a type, camelCase for properties and values
struct StudentProfile {
    var firstName: String
    var groupName: String
}

let myProfile = StudentProfile(firstName: "Yernur", groupName: "SE-2517")
print(myProfile.firstName, myProfile.groupName)

// Q3: a poor name (var x = 10) renamed to a clear one
var maxLoginAttempts = 10
print("Max login attempts:", maxLoginAttempts)
