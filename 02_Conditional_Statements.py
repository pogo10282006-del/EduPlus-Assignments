
# Assignment 2 - Conditional Statements

# Q1
num = int(input("Enter number: "))
if num > 0:
    print("Positive")
elif num < 0:
    print("Negative")
else:
    print("Zero")

# Q2
age = int(input("Enter age: "))
if age >= 18:
    print("Eligible to vote")
else:
    print("Not eligible")

# Q3
s = input("Enter string: ")
if s == "":
    print("Empty string")
else:
    print("Not empty")

# Q4
a = int(input("Enter first number: "))
b = int(input("Enter second number: "))
if a > b:
    print(a)
else:
    print(b)

# Q5
num = int(input("Enter number: "))
if num % 2 == 0:
    print("Even")
else:
    print("Odd")

# Q6
age = int(input("Enter age: "))
consent = input("Parental consent (yes/no): ")
if age >= 18:
    print("Allowed")
else:
    if consent == "yes":
        print("Allowed")
    else:
        print("Not allowed")

# Q7
marks = int(input("Enter marks: "))
if marks < 0 or marks > 100:
    print("Invalid marks")
elif marks >= 90:
    print("Grade A")
elif marks >= 80:
    print("Grade B")
elif marks >= 70:
    print("Grade C")
elif marks >= 60:
    print("Grade D")
else:
    print("Grade F")

# Q8
a = int(input("Enter first side: "))
b = int(input("Enter second side: "))
c = int(input("Enter third side: "))

if a + b > c and b + c > a and a + c > b:
    print("Valid triangle")
else:
    print("Invalid triangle")

# Q9
year = int(input("Enter year: "))
if year % 400 == 0 or (year % 4 == 0 and year % 100 != 0):
    print("Leap year")
else:
    print("Not a leap year")

# Q10
s = input("Enter string: ")
ch = input("Enter starting character: ")
if s.startswith(ch):
    print("Yes")
else:
    print("No")

# Q11
num = int(input("Enter number: "))
if 100 <= num <= 200:
    print("Within range")
else:
    print("Outside range")

# Q12
num = int(input("Enter number: "))
result = "Even" if num % 2 == 0 else "Odd"
print(result)

# Q13
amount = float(input("Enter purchase amount: "))
member = input("Are you a member (yes/no): ")

if amount >= 1000 and member == "yes":
    print("Eligible for discount")
else:
    print("Not eligible")

# Q14
ch = input("Enter character: ").lower()
if len(ch) != 1 or not ch.isalpha():
    print("Invalid character")
elif ch in "aeiou":
    print("Vowel")
else:
    print("Consonant")

# Q15
a = int(input("Enter first number: "))
b = int(input("Enter second number: "))
if not a != b:
    print("Equal")
else:
    print("Not equal")

# Q16
password = input("Enter password: ")
if len(password) >= 8 and any(ch.isdigit() for ch in password):
    print("Valid password")
else:
    print("Invalid password")

# Q17
from datetime import date

a = date.fromisoformat(input("Enter first date (YYYY-MM-DD): "))
b = date.fromisoformat(input("Enter second date (YYYY-MM-DD): "))
c = date.fromisoformat(input("Enter third date (YYYY-MM-DD): "))

if a <= b and a <= c:
    print(a)
elif b <= a and b <= c:
    print(b)
else:
    print(c)

# Q18
weight = float(input("Enter weight in kg: "))
height = float(input("Enter height in meters: "))

if weight <= 0 or height <= 0:
    print("Invalid input")
else:
    bmi = weight / height ** 2

    if bmi < 18.5:
        print("Underweight")
    elif bmi < 25:
        print("Normal")
    elif bmi < 30:
        print("Overweight")
    else:
        print("Obese")

# Q19
age = int(input("Enter age: "))
student = input("Are you a student (yes/no): ")

if (age >= 18 and age <= 25) or student == "yes":
    print("Eligible")
else:
    print("Not eligible")

# Q20
email = input("Enter email: ")
if "@" in email:
    print("Valid email")
else:
    print("Invalid email")

# Q21
code = input("Enter discount code: ")
amount = float(input("Enter amount: "))

if code == "SAVE10" and amount >= 500:
    print("Valid discount code")
else:
    print("Invalid discount code")

# Q22
a = int(input("Enter subject 1 marks: "))
b = int(input("Enter subject 2 marks: "))
c = int(input("Enter subject 3 marks: "))

if a >= 40 and b >= 40 and c >= 40:
    print("Pass")
else:
    print("Fail")

# Q23
salary = float(input("Enter salary: "))

if salary < 20000:
    print("Low salary bracket")
elif salary <= 50000:
    print("Middle salary bracket")
else:
    print("High salary bracket")

# Q24
a = int(input("Enter first number: "))
b = int(input("Enter second number: "))
c = int(input("Enter third number: "))

if a >= b:
    if a >= c:
        print(a)
    else:
        print(c)
else:
    if b >= c:
        print(b)
    else:
        print(c)

# Q25
s = input("Enter word: ")
if s == s[::-1]:
    print("Palindrome")
else:
    print("Not a palindrome")

# Q26
username = input("Enter username: ")
password = input("Enter password: ")

if username == "admin" and password == "1234":
    print("Admin access granted")
else:
    print("Access denied")

# Q27
numbers = input("Enter numbers separated by spaces: ").split()
num = input("Enter number to search: ")

if num in numbers:
    print("Number found")
else:
    print("Number not found")

# Q28
phone = input("Enter phone number: ")

if len(phone) == 10 and phone.isdigit():
    print("Valid phone number")
else:
    print("Invalid phone number")

# Q29
age = int(input("Enter age: "))
salary = float(input("Enter monthly salary: "))
score = int(input("Enter credit score: "))

if age >= 21 and salary >= 25000 and score >= 700:
    print("Eligible for loan")
else:
    print("Not eligible")

# Q30
color = input("Enter traffic light color: ").lower()

if color == "red":
    print("Stop")
elif color == "yellow":
    print("Wait")
elif color == "green":
    print("Go")
else:
    print("Invalid color")
