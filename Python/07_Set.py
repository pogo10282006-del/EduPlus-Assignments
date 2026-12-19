# Assignment 7 - Set

# Q1
countries = {"India", "Japan", "China", "USA", "Australia"}
print(countries)

# Q2
a = {10, 20, 10, 30, 20}
print(a)

# Q3
fruits = ["apple", "banana", "mango"]
a = set(fruits)
print(a)

# Q4
a = {10, 20, 30}
a.add(40)
print(a)

# Q5
a = {10, 20, 30}
a.update([40, 50, 60])
print(a)

# Q6
a = {10, 20, 30}
a.add(20)
print(a)

# Q7
a = {10, 20, 30}
a.remove(20)
print(a)

# Q8
a = {10, 20, 30}
a.discard(50)
print(a)

# Q9
a = {10, 20, 30, 40}
b = a.pop()
print("Removed element:", b)
print(a)

# Q10
a = {10, 20, 30}
a.clear()
print(a)

# Q11
a = {10, 20, 30}
b = {30, 40, 50}
print(a.union(b))

# Q12
a = {10, 20, 30}
b = {20, 30, 40}
print(a.intersection(b))

# Q13
a = {10, 20, 30}
b = {20, 30, 40}
print(a.difference(b))

# Q14
a = {10, 20, 30}
b = {20, 30, 40}
print(a.symmetric_difference(b))

# Q15
a = {10, 20}
b = {10, 20, 30, 40}
print(a.issubset(b))

# Q16
a = {10, 20, 30, 40}
b = {10, 20}
print(a.issuperset(b))

# Q17
a = {10, 20, 30}
b = {40, 50, 60}
print(a.isdisjoint(b))

# Q18
a = {10, 20, 30}
print(20 in a)

# Q19
a = {10, 20, 30}
print(50 not in a)

# Q20
a = {10, 20, 30, 40, 50}
print(len(a))

# Q21
a = {10, 50, 30, 80, 20}
print(max(a))
print(min(a))

# Q22
a = {10, 20, 30, 40, 50}
print(sum(a))

# Q23
a = {50, 20, 40, 10, 30}
print(sorted(a))

# Q24
a = {50, 20, 40, 10, 30}
print(sorted(a, reverse=True))

# Q25
a = {True, False}
print(any(a))

# Q26
a = {True, False}
print(all(a))

# Q27
a = {10, 20, 30}
b = a.copy()
b.add(40)
print(a)
print(b)

# Q28
a = {10, 20, 30}
del a

try:
    print(a)
except NameError as e:
    print(e)

# Q29
a = [10, 20, 10, 30, 20, 40]
b = set(a)
print(b)

# Q30
class_a = {"Ganesh", "Aditya", "Suraj"}
class_b = {"Suraj", "Soham", "Rahul"}

print("Common students:", class_a.intersection(class_b))
print("Only class A:", class_a.difference(class_b))
print("All students:", class_a.union(class_b))