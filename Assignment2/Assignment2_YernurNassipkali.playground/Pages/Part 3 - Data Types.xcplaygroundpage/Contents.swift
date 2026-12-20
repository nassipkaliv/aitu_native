// 1. Explicit and inferred types
let currentTrimester: Int = 5                 // explicit Int
var averageGrade = 88.5                       // inferred Double
var isStudent: Bool = true                    // explicit Bool
let fullName: String = "Yernur Nassipkali"    // explicit String
let favoriteSymbol: Character = "🚀"          // explicit Character

print(currentTrimester)
print(averageGrade)
print(isStudent)
print(fullName)
print(favoriteSymbol)

// 2. String interpolation: several values in one message
print("\(fullName) is in trimester \(currentTrimester), sample grade: \(averageGrade) \(favoriteSymbol)")

// 3. Type safety check: see the next page
