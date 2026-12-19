# Assignment 6 - Tuple

# Q1
fruits = ("apple", "banana", "mango", "orange", "grapes")
print(fruits)

# Q2
a = ("Python", 10, 5.5, True)
print(a[0])
print(a[1])
print(a[2])
print(a[3])

# Q3
a = ("India", ("Maharashtra", "Gujarat", "Goa"))
print(a)

# Q4
a = (10, 20, 30, 40)
print(a[-1])

# Q5
a = (10, 20, 30, 40, 50)
print(a[:3])

# Q6
students = ("Ganesh", "Aditya", "Suraj", "Soham")
print(len(students))

# Q7
marks = (75, 85, 60, 95, 80)
print(max(marks))
print(min(marks))

# Q8
sales = (1000, 2000, 1500, 3000)
print(sum(sales))

# Q9
a = (50, 20, 40, 10, 30)
b = tuple(sorted(a))
print(b)

# Q10
a = (50, 20, 40, 10, 30)
b = tuple(sorted(a, reverse=True))
print(b)

# Q11
a = (10, 20, 10, 30, 10)
print(a.count(10))

# Q12
a = (10, 20, 30, 40)
print(a.index(30))

# Q13
a = ("Python", "Java", "HTML")
print("Python" in a)

# Q14
a = ("Python", "Java", "HTML")
print("C++" not in a)

# Q15
a = tuple(range(1, 11))
print(a)

# Q16
a = (False, True, False)
print(any(a))

# Q17
a = (True, True, False)
print(all(a))

# Q18
a = ("Ganesh", "Aditya")
b = ("Panhalkar", "Ghadge")
print(a + b)

# Q19
a = ("AI", "ML")
print(a * 3)

# Q20
names = ("Ganesh", "Aditya", "Suraj")
scores = (85, 90, 75)
a = tuple(zip(names, scores))
print(a)

# Q21
a = (10, 20, 30, 40)
b = tuple(reversed(a))
print(b)

# Q22
a = ("mango", "apple", "banana", "orange")
print(min(a))
print(max(a))

# Q23
a = (10, 20, 30)
x, y, z = a
print(x)
print(y)
print(z)

# Q24
a = (10, 20, 30)

try:
    a[0] = 50
except TypeError as e:
    print(e)

# Q25
import sys

a = [10, 20, 30, 40]
b = (10, 20, 30, 40)

print(sys.getsizeof(a))
print(sys.getsizeof(b))

# Q26
a = (10, 20, 30, 40, 50, 60, 70, 80, 90, 100)
avg = sum(a) / len(a)
print(avg)

# Q27
cities = ("Pune", "Mumbai", "Nashik", "Nagpur")
print(cities[::-1])

# Q28
a = (10, 20, 30)
b = list(a)
b.append(40)
a = tuple(b)
print(a)

# Q29
employee = ("Ganesh", 20, "IT")
name, age, dept = employee

print(name)
print(age)
print(dept)

# Q30
products = ("Laptop", "Mobile", "Keyboard")
prices = (50000, 25000, 2000)

a = tuple(zip(products, prices))
b = sorted(a, key=lambda x: x[1], reverse=True)
print(b)