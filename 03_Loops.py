# Assignment 3 - Loops

# Q1
i = 1
while i <= 10:
    print(i)
    i += 1

# Q2
i = 2
while i <= 20:
    print(i)
    i += 2

# Q3
s = input("Enter something: ")
while s != "quit":
    print(s)
    s = input("Enter something: ")

# Q4
n = int(input("Enter number: "))
i = 1
total = 0

while i <= n:
    total += i
    i += 1
print(total)

# Q5
n = int(input("Enter number: "))
i = 1

while i <= 10:
    print(n, "x", i, "=", n * i)
    i += 1

# Q6
num = 5
count = 0
i = 1

while i <= 5:
    guess = int(input("Guess the number: "))
    if guess == num:
        count += 1
    i += 1

print("Correct guesses:", count)

# Q7
i = 1
while i <= 5:
    print(i ** 2)
    i += 1

# Q8
i = 10
while i >= 1:
    print(i)
    i -= 1
print("Blast off!")

# Q9
password = input("Enter password: ")

while password != "1234":
    print("Wrong password")
    password = input("Enter password: ")

print("Correct password")

# Q10
i = 1
count = 0

while i <= 15:
    print(i)
    count += 1
    i += 2

print("Count:", count)

# Q11
while True:
    n = int(input("Enter number: "))
    if n == 0:
        break
    print(n)

# Q12
while True:
    print("1. Hello")
    print("2. Exit")
    ch = int(input("Enter choice: "))

    if ch == 1:
        print("Hello")
    elif ch == 2:
        break
    else:
        print("Invalid choice")

# Q13
import random

while True:
    n = random.randint(1, 6)
    print(n)
    if n == 6:
        break

# Q14
while True:
    n = int(input("Enter positive number: "))
    if n > 0:
        print(n)
        break
    print("Try again")

# Q15
num = 7

while True:
    guess = int(input("Guess the number: "))
    if guess == num:
        print("Correct guess")
        break
    else:
        print("Try again")

# Q16
while True:
    marks = int(input("Enter marks: "))
    if marks == -1:
        break
    print(marks)

# Q17
while True:
    print("1. Addition")
    print("2. Subtraction")
    print("3. Quit")

    ch = int(input("Enter choice: "))

    if ch == 3:
        break

    if ch == 1 or ch == 2:
        a = int(input("Enter first number: "))
        b = int(input("Enter second number: "))

        if ch == 1:
            print(a + b)
        else:
            print(a - b)
    else:
        print("Invalid choice")

# Q18
while True:
    email = input("Enter email: ")

    if "@" in email and "." in email.split("@")[-1]:
        print("Valid email")
        break
    else:
        print("Invalid email")

# Q19
for i in range(1, 21):
    print(i)

# Q20
for i in range(0, 21, 2):
    print(i)

# Q21
for i in range(1, 11):
    print("7 x", i, "=", 7 * i)

# Q22
names = ["Ganesh", "Aditya", "Suraj", "Soham"]

for i in names:
    print(i)

# Q23
numbers = [10, 20, 30, 40, 50]
total = 0

for i in numbers:
    total += i

print(total)

# Q24
s = "Python"

for i in s:
    print(i)

# Q25
names = ["Ganesh", "Aditya", "Suraj"]

for i, name in enumerate(names):
    print(i, name)

# Q26
for i in range(5, 51, 5):
    print(i)

# Q27
student = {"Name": "Ganesh", "Age": 20, "Marks": 85}

for key, value in student.items():
    print(key, value)

# Q28
numbers = [10, 50, 30, 80, 20]
largest = numbers[0]

for i in numbers:
    if i > largest:
        largest = i

print(largest)

# Q29
numbers = [10, 20, 30, 40, 50]
result = []

for i in range(len(numbers) - 1, -1, -1):
    result.append(numbers[i])

print(result)

# Q30
s = "banana"
freq = {}

for i in s:
    if i in freq:
        freq[i] += 1
    else:
        freq[i] = 1

print(freq)