// 1. Arithmetic operators
let a = 17
let b = 4
print("Arithmetic:", a + b, a - b, a * b, a / b, a % b)

// 2. Comparison operators
print("Comparison:", a == b, a != b, a > b, a < b, a >= b, a <= b)

// 3. Compound assignment
var points = 10
points += 5     // 15
points -= 3     // 12
points *= 2     // 24
points /= 4     // 6
print("Compound assignment:", points)

// 4. Logical operators
let hasID = true
let hasTicket = false
print("Logical:", hasID && hasTicket, hasID || hasTicket, !hasTicket)

// Ranges
let closedRange = 1...5      // 1, 2, 3, 4, 5
let halfOpenRange = 1..<5    // 1, 2, 3, 4
print("Ranges:", Array(closedRange), Array(halfOpenRange))
