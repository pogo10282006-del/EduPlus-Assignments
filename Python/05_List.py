# Assignment 5 - List

# Q1
a = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
print(a)

# Q2
a = [10, 5.5, "Python", True]
print(type(a))

# Q3
a = [10, 20, 30, 40, 50]
print(a[0])
print(a[len(a) // 2])
print(a[-1])

# Q4
a = [10, 20, 30, 40, 50, 60]
print(a[:3])
print(a[-3:])

# Q5
a = [10, 20, 30, 40]
a[1] = 25
print(a)

# Q6
a = [10, 20, 30]
a.append(40)
print(a)

# Q7
a = [10, 20, 30, 40]
a.insert(2, 25)
print(a)

# Q8
a = [10, 20, 30]
b = [40, 50, 60]
a.extend(b)
print(a)

# Q9
a = [10, 20, 30, 40]
a.remove(20)
print(a)

# Q10
a = [10, 20, 30, 40, 50]
b = a.pop(3)
print("Removed element:", b)
print(a)

# Q11
a = [10, 20, 30, 40]
del a[0]
print(a)

# Q12
a = [10, 20, 30]
a.clear()
print(a)

# Q13
fruits = ["apple", "banana", "mango"]
print("apple" in fruits)

# Q14
fruits = ["apple", "banana", "mango"]
print(fruits.index("banana"))

# Q15
a = [10, 20, 10, 30, 10]
print(a.count(10))

# Q16
a = [50, 20, 40, 10, 30]
a.sort()
print(a)

# Q17
a = ["apple", "mango", "banana", "orange"]
a.sort(reverse=True)
print(a)

# Q18
a = [10, 20, 30, 40]
a.reverse()
print(a)

# Q19
a = [10, 20, 30]
b = a.copy()
b.append(40)
print(a)
print(b)

# Q20
a = [10, 20, 30]
b = [40, 50, 60]
c = a + b
print(c)