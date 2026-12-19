
# Assignment 1 - Operators

# Q1
r = 5
area = 3.14 * r ** 2
print(area)

# Q2
p = 10000
r = 5
t = 2
si = (p * r * t) / 100
print(si)

# Q3
a = 17
b = 5
print(a % b)

# Q4
a = 17
b = 5
print(a // b)

# Q5
p = 10000
r = 5
t = 2
ci = p * (1 + r / 100) ** t - p
print(round(ci, 2))

# Q6
a = 10
b = 20
a = a + b
b = a - b
a = a - b
print(a, b)

# Q7
n = 5
fact = 1
for i in range(1, n + 1):
    fact = fact * i
print(fact)

# Q8
num = 30
if num % 3 == 0 and num % 5 == 0:
    print("Divisible by both 3 and 5")
else:
    print("Not divisible")

# Q9
a = 10
a += 1
print(a)
a -= 1
print(a)

# Q10
a = [1, 2, 3]
b = [1, 2, 3]
print(a == b)
print(a is b)

# Q11
a = 17
b = 5
print(divmod(a, b))

# Q12
a = 10
a += 5
a -= 2
a *= 3
a /= 2
print(a)

# Q13
num = 50
if 10 <= num <= 100:
    print("Within range")
else:
    print("Outside range")

# Q14
a = True
print(not a)

# Q15
a = 10
b = 25
print(abs(a - b))

# Q16
a = 10 + 5 * 2 ** 2
b = (10 + 5) * 2 ** 2
print(a)
print(b)

# Q17
a = 10
b = 20
c = 30
if a > 0 and b > 0 and c > 0:
    print("All conditions are true")
else:
    print("False")

# Q18
a = 10
b = -5
if a > 0 or b > 0:
    print("At least one condition is true")
else:
    print("False")

# Q19
marks = 420
total = 500
percentage = marks / total * 100
print(percentage)

# Q20
total = 0
for i in range(1, 6):
    total += i
print(total)

# Q21
a = 48
b = 18
while b != 0:
    temp = b
    b = a % b
    a = temp
print("GCD:", a)

# Q22
c = 37
f = (c * 9 / 5) + 32
print(f)

# Q23
num = 17
flag = True

if num <= 1:
    flag = False
else:
    for i in range(2, num):
        if num % i == 0:
            flag = False
            break

if flag:
    print("Prime number")
else:
    print("Not a prime number")

# Q24
numbers = [10, 20, 30, 40, 50]
total = 0
count = 0

for i in numbers:
    total += i
    count += 1

avg = total / count
print(avg)

# Q25
a = 0
print(a != 0 and 10 / a > 2)
print(a == 0 or 10 / a > 2)

# Q26
age = int(input("Enter age: "))
if 0 <= age <= 120:
    print("Valid age")
else:
    print("Invalid age")

# Q27
year = 2028
if year % 400 == 0 or (year % 4 == 0 and year % 100 != 0):
    print("Leap year")
else:
    print("Not a leap year")

# Q28
price = 1000
discount = 10
tax = 18

price = price - price * discount / 100
price = price + price * tax / 100
print(price)

# Q29
ch = "A"
if "A" <= ch <= "Z":
    print("Uppercase")
elif "a" <= ch <= "z":
    print("Lowercase")
else:
    print("Invalid character")

# Q30
username = "admin"
password = "1234"

if username == "admin" and password == "1234":
    print("Login successful")
else:
    print("Invalid username or password")
