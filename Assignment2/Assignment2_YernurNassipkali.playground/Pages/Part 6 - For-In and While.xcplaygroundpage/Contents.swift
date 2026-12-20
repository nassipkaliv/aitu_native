// 6.1 Sequence of numbers with for-in
print("1...10:")
for number in 1...10 {
    print(number, terminator: " ")
}

print("\n1...5:")
for number in 1...5 {
    print(number, terminator: " ")
}

print("\n0..<5:")
for number in 0..<5 {
    print(number, terminator: " ")
}
print()

// 6.2 Multiplication table
let multiplier = 7
for i in 1...10 {
    print("\(multiplier) x \(i) = \(multiplier * i)")
}

// 6.3 Countdown with while
var countdown = 5
while countdown > 0 {
    print(countdown)
    countdown -= 1
}
print("Lift off!")
