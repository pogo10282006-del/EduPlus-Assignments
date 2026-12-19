# Assignment 10 - Variable Scope

# Q1
a = 10

def display():
    b = 20
    print("Local:", b)
    print("Global:", a)

display()

# Q2
a = 50

def display():
    print(a)

display()

# Q3
a = 10

def change():
    global a
    a = 20

change()
print(a)

# Q4
def outer():
    a = 100

    def inner():
        print(a)

    inner()

outer()

# Q5
def outer():
    a = 10

    def inner():
        a = 20
        print(a)

    inner()
    print(a)

outer()

# Q6
def outer():
    a = 10

    def inner():
        nonlocal a
        a = 50

    inner()
    print(a)

outer()

# Q7
def first():
    a = 10
    print(a)

def second():
    a = 20
    print(a)

first()
second()

# Q8
def outer():
    a = "Hello Python"

    def inner():
        print(a)

    return inner

b = outer()
b()

# Q9
a = "Global"

def outer():
    a = "Enclosing"

    def inner():
        a = "Local"
        print(a)

    inner()
    print(a)

outer()
print(a)
print(len(a))

# Q10
def display():
    a = [10, 20, 30]
    print(len(a))

display()

# Q11
def first():
    a = 10

    def second():
        b = 20

        def third():
            c = 30
            print(a, b, c)

        third()

    second()

first()

# Q12
def outer():
    a = 10
    b = 20

    def inner():
        a = 30
        b = 40
        print(a, b)

    inner()
    print(a, b)

outer()

# Q13
def display():
    x = 100
    print(x)

display()

print("Is x available outside?", "x" in globals())

# Q14
a = 100

def display():
    a = 200
    print("Local:", a)
    print("Global:", globals()["a"])

display()

# Q15
def outer():
    a = 50

    def first():
        print(a)

    def second():
        print(a + 10)

    first()
    second()

outer()

# Q16
def counter():
    count = 0

    def inner():
        nonlocal count
        count += 1
        return count

    return inner

a = counter()
print(a())
print(a())
print(a())

# Q17
def display(n):
    n = n + 10
    print(n)

n = 20
display(n)
print(n)

# Q18
def display():
    for i in range(1, 6):
        print(i)

    print("After loop:", i)

display()

# Q19
class Student:
    college = "GSMCOE"

    def __init__(self, name):
        self.name = name

a = Student("Ganesh")
b = Student("Aditya")

print(a.name, a.college)
print(b.name, b.college)

# Q20
rate = 10

def calculate(amount):
    return amount * rate / 100

print(calculate(5000))

# Q21
def outer():
    a = 20

    def add():
        print(a + 10)

    def multiply():
        print(a * 2)

    add()
    multiply()

outer()

# Q22
def multiplier(n):
    def inner(a):
        return a * n

    return inner

double = multiplier(2)
triple = multiplier(3)

print(double(10))
print(triple(10))

# Q23
def display():
    if True:
        a = 50

    print(a)

display()

# Q24
def first():
    x = 100
    print(x)

def second():
    x = 200
    print(x)

def third():
    x = 300
    print(x)

first()
second()
third()

# Q25
a = 500

def outer():
    def inner():
        print(a)

    inner()

outer()

# Q26
def outer():
    balance = 1000

    def deposit():
        nonlocal balance
        balance += 500

    deposit()
    print(balance)

outer()

# Q27
count = 0

def increase():
    global count
    count += 1

def decrease():
    global count
    count -= 1

increase()
increase()
print(count)

decrease()
print(count)

# Q28
def outer():
    a = 0

    def increase():
        nonlocal a
        a += 1
        return a

    def decrease():
        nonlocal a
        a -= 1
        return a

    return increase, decrease

x, y = outer()

print(x())
print(x())
print(y())

# Q29
try:
    a = 10 / 0
except ZeroDivisionError as e:
    msg = str(e)
    print(msg)

print(msg)

try:
    print(e)
except NameError:
    print("Exception variable is not available outside")

# Q30
a = "Global"

def outer():
    b = "Enclosing"

    def inner():
        c = "Local"

        print(c)
        print(b)
        print(a)
        print(len(c))

    inner()

outer()