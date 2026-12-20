// 6.4 Login attempts with repeat-while
func simulateLogin(successfulAttempt: Int) {
    var attempts = 0
    var isLoggedIn = false
    repeat {
        attempts += 1
        print("Attempt \(attempts)")
        if attempts == successfulAttempt {
            isLoggedIn = true
        }
    } while !isLoggedIn
    print("Login successful!")
}

simulateLogin(successfulAttempt: 3)
// 4.3 Changed condition: now the loop repeats 5 times
simulateLogin(successfulAttempt: 5)

// 6.5 Odd numbers from 1 to 20 with break and continue
for number in 1...100 {
    if number > 20 {
        break        // leave the loop
    }
    if number % 2 == 0 {
        continue     // skip even numbers
    }
    print(number, terminator: " ")
}
print()
