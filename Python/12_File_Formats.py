# Assignment 12 - File Formats

# Q1 - Create a text file
f = open("sample.txt", "w")
f.write("Hello Python")
f.close()

# Q2 - Read a text file
f = open("sample.txt", "r")
print(f.read())
f.close()

# Q3 - Append data to a file
f = open("sample.txt", "a")
f.write("\nI am learning Python")
f.close()

# Q4 - Read file using with
with open("sample.txt", "r") as f:
    print(f.read())

# Q5 - Read first five characters
with open("sample.txt", "r") as f:
    print(f.read(5))

# Q6 - Read first line
with open("sample.txt", "r") as f:
    print(f.readline())

# Q7 - Read all lines
with open("sample.txt", "r") as f:
    print(f.readlines())

# Q8 - Write multiple lines
a = ["Python\n", "SQL\n", "Java\n"]

with open("languages.txt", "w") as f:
    f.writelines(a)

# Q9 - Read file using loop
with open("languages.txt", "r") as f:
    for i in f:
        print(i.strip())

# Q10 - Count lines in a file
with open("languages.txt", "r") as f:
    a = f.readlines()
    print("Lines:", len(a))

# Q11 - Count words in a file
with open("sample.txt", "r") as f:
    a = f.read()
    print("Words:", len(a.split()))

# Q12 - Count characters in a file
with open("sample.txt", "r") as f:
    a = f.read()
    print("Characters:", len(a))

# Q13 - Search a word in a file
with open("sample.txt", "r") as f:
    a = f.read()

    if "Python" in a:
        print("Word found")
    else:
        print("Word not found")

# Q14 - Copy contents to another file
with open("sample.txt", "r") as f:
    a = f.read()

with open("copy.txt", "w") as f:
    f.write(a)

# Q15 - Replace a word in a file
with open("copy.txt", "r") as f:
    a = f.read()

a = a.replace("Python", "Java")

with open("copy.txt", "w") as f:
    f.write(a)

# Q16 - Check if file exists
import os

print(os.path.exists("sample.txt"))

# Q17 - Find file size
print(os.path.getsize("sample.txt"))

# Q18 - Handle file not found error
try:
    with open("unknown.txt", "r") as f:
        print(f.read())
except FileNotFoundError:
    print("File not found")

# Q19 - Use tell() and seek()
with open("sample.txt", "r") as f:
    print(f.read(5))
    print(f.tell())

    f.seek(0)
    print(f.read())

# Q20 - Create a CSV file
import csv

with open("students.csv", "w", newline="") as f:
    a = csv.writer(f)
    a.writerow(["Name", "Marks"])
    a.writerow(["Ganesh", 85])
    a.writerow(["Aditya", 90])

# Q21 - Read a CSV file
with open("students.csv", "r") as f:
    a = csv.reader(f)

    for i in a:
        print(i)

# Q22 - Write multiple rows in CSV
a = [
    ["Name", "Marks"],
    ["Ganesh", 85],
    ["Aditya", 90],
    ["Suraj", 75]
]

with open("marks.csv", "w", newline="") as f:
    b = csv.writer(f)
    b.writerows(a)

# Q23 - Append data to CSV
with open("marks.csv", "a", newline="") as f:
    a = csv.writer(f)
    a.writerow(["Soham", 95])

# Q24 - Read CSV using DictReader
with open("marks.csv", "r") as f:
    a = csv.DictReader(f)

    for i in a:
        print(i["Name"], i["Marks"])

# Q25 - Create a JSON file
import json

a = {"name": "Ganesh", "age": 20, "city": "Pune"}

with open("student.json", "w") as f:
    json.dump(a, f, indent=4)

# Q26 - Read a JSON file
with open("student.json", "r") as f:
    a = json.load(f)
    print(a)

# Q27 - Convert dictionary to JSON string
a = {"name": "Ganesh", "marks": 85}
b = json.dumps(a)

print(b)

# Q28 - Convert JSON string to dictionary
a = '{"name": "Ganesh", "marks": 85}'
b = json.loads(a)

print(b)
print(type(b))

# Q29 - Write a binary file
with open("data.bin", "wb") as f:
    f.write(b"Hello Python")

# Q30 - Read a binary file
with open("data.bin", "rb") as f:
    print(f.read())