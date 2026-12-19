# Assignment 4 - Strings

# Q1
a = "Hello"
b = "Good"
c = "Morning"
print(a + " " + b + " " + c)

# Q2
s = "Python "
n = 3
print(s * n)

# Q3
s = "Python Programming"
print(s[0:6])

# Q4
s = "Python Programming"
print("Python" in s)

# Q5
s = "Python"
print(s[::-1])

# Q6
s = "python"
print(s.upper())

# Q7
s = "I am learning Python"
print(s.split())

# Q8
words = ["I", "am", "learning", "Python"]
print(" ".join(words))

# Q9
s = "Hello Python"
print(s.find("Python"))

# Q10
s = "I like Java and Java"
print(s.replace("Java", "Python"))

# Q11
s = "   Hello Python   "
print(s.strip())

# Q12
s = "12345"
print(s.isdigit())

# Q13
s = "banana"
print(s.count("a"))

# Q14
s = "Python"
print(s[0])
print(s[2])
print(s[4])

# Q15
s = "Python Programming"
print(s.startswith("Python"))

# Q16
s = "good morning everyone"
print(s.title())

# Q17
s = "madam"

if s == s[::-1]:
    print("Palindrome")
else:
    print("Not a palindrome")

# Q18
s = "banana"
result = ""

for i in s:
    if i not in result:
        result += i

print(result)

# Q19
name = "Ganesh"
age = 20
print(f"My name is {name} and I am {age} years old")

# Q20
s = "Python"
print(s.isalpha())

# Q21
s = "HELLO PYTHON"
print(s.lower())

# Q22
s = "Programming"
n = 2
print(s[::n])

# Q23
a = "listen"
b = "silent"

if sorted(a) == sorted(b):
    print("Anagram")
else:
    print("Not an anagram")

# Q24
s = "Python"
print(s.ljust(10, "*"))
print(s.rjust(10, "*"))

# Q25
s = "Java Java Java"
print(s.replace("Java", "Python", 1))

# Q26
s = "I am learning Python"
words = s.split()
print(len(words))

# Q27
s = "Hello Python"
print(s.endswith("Python"))

# Q28
s = "Hello PYTHON"
print(s.swapcase())

# Q29
s = "Python"
print(s.center(20, "*"))

# Q30
s = "Hello@Python#123!"
result = ""

for i in s:
    if i.isalnum() or i == " ":
        result += i

print(result)