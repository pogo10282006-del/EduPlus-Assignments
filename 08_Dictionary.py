# Assignment 8 - Dictionary

# Q1
students = {"Ganesh": 85, "Aditya": 90, "Suraj": 75,
            "Soham": 80, "Rahul": 95}
print(students)

# Q2
print(students["Ganesh"])

# Q3
students["Amit"] = 88
print(students)

# Q4
students["Ganesh"] = 92
print(students)

# Q5
del students["Amit"]
print(students)

# Q6
print(students.keys())

# Q7
print(students.values())

# Q8
print(students.items())

# Q9
print("Ganesh" in students)

# Q10
print(90 in students.values())

# Q11
print(students.get("Aditya"))
print(students.get("Amit", "Not found"))

# Q12
employees = {"Ganesh": "IT", "Aditya": "HR",
             "Suraj": "Sales", "Soham": "Finance"}
print(employees)

# Q13
print(employees["Ganesh"])

# Q14
employees["Rahul"] = "Marketing"
print(employees)

# Q15
employees["Aditya"] = "IT"
print(employees)

# Q16
del employees["Rahul"]
print(employees)

# Q17
a = dict(sorted(employees.items()))
print(a)

# Q18
a = dict(sorted(employees.items(), key=lambda x: x[1]))
print(a)

# Q19
a = dict(sorted(employees.items(), reverse=True))
print(a)

# Q20
a = dict(sorted(employees.items(), key=lambda x: x[1], reverse=True))
print(a)

# Q21
for key, value in employees.items():
    if value == "IT":
        print(key)

# Q22
count = 0

for marks in students.values():
    if marks > 80:
        count += 1

print(count)

# Q23
students = {
    "Ganesh": {"age": 20, "grade": "A", "dept": "Computer"},
    "Aditya": {"age": 21, "grade": "B", "dept": "IT"},
    "Suraj": {"age": 20, "grade": "A", "dept": "Mechanical"}
}

print(students)

# Q24
print(students["Ganesh"]["grade"])

# Q25
students["Suraj"]["dept"] = "Computer"
print(students)

# Q26
for name, details in students.items():
    print(name, details["grade"])

# Q27
a = {"Ganesh": 85, "Aditya": 90}
b = {"Suraj": 75, "Soham": 80}

a.update(b)
print(a)

# Q28
a = {"Ganesh": 85, "Aditya": 90}
a.clear()
print(a)

# Q29
a = {"Ganesh": 85, "Aditya": 90}
b = a.copy()
b["Ganesh"] = 95

print(a)
print(b)

# Q30
a = {}

for i in range(1, 6):
    a[i] = i ** 2

print(a)