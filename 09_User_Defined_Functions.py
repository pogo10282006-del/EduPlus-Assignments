# Assignment 9 - User Defined Functions

# Q1
def total(*args):
    return sum(args)

print(total(10, 20, 30))

# Q2
def display(*args):
    for i in args:
        print(i)

display(10, 20, "Python")

# Q3
def details(**kwargs):
    return kwargs

print(details(name="Ganesh", age=20))

# Q4
def display(*args, **kwargs):
    for i in args:
        print(i)

    for key, value in kwargs.items():
        print(key, value)

display(10, 20, name="Ganesh", age=20)

# Q5
def show(*args, **kwargs):
    print(args)
    print(kwargs)

def display(*args, **kwargs):
    show(*args, **kwargs)

display(10, 20, name="Ganesh")

# Q6
def outer(*args):
    def inner():
        print(sum(args))

    inner()

outer(10, 20, 30)

# Q7
def add(a, b, c):
    print(a + b + c)

a = [10, 20, 30]
add(*a)

# Q8
def student(name, age):
    print(name, age)

a = {"name": "Ganesh", "age": 20}
student(**a)

# Q9
def average(*args):
    if len(args) > 0:
        return sum(args) / len(args)
    return 0

print(average(10, 20, 30, 40))

# Q10
def outer():
    a = 10

    def inner():
        nonlocal a
        a = 20

    inner()
    print(a)

outer()

# Q11
def outer(*args):
    def inner(*values):
        print(values)

    inner(*args)

outer(10, 20, 30)

# Q12
def display(name="Student", *args):
    print(name)
    print(args)

display()
display("Ganesh", 85, 90, 95)

# Q13
def display(*args):
    for i in args:
        print(i)

display(10, 20)
display("Python", "SQL", "Java")

# Q14
def outer(*args):
    def inner():
        return min(args), max(args), sum(args)

    return inner()

print(outer(10, 20, 30))

# Q15
def details(**kwargs):
    for key, value in kwargs.items():
        print(f"{key}: {value}")

details(name="Ganesh", age=20, city="Pune")

# Q16
def student(name, *args, **kwargs):
    print(name)
    print(args)
    print(kwargs)

student("Ganesh", 85, 90, city="Pune")

# Q17
def search(data, **kwargs):
    for i in data:
        match = True

        for key, value in kwargs.items():
            if i.get(key) != value:
                match = False

        if match:
            print(i)

students = [
    {"name": "Ganesh", "city": "Pune"},
    {"name": "Aditya", "city": "Mumbai"}
]

search(students, city="Pune")

# Q18
def outer(**kwargs):
    def config():
        return kwargs

    return config()

print(outer(host="localhost", port=3306))

# Q19
def display(a, b, c):
    print(a, b, c)

x = [10, 20, 30]
y = {"a": 40, "b": 50, "c": 60}

display(*x)
display(**y)

# Q20
def display(a, b):
    for i in a:
        print(i)

    for key, value in b.items():
        print(key, value)

display([10, 20, 30], {"name": "Ganesh", "age": 20})

# Q21
def join_words(*args):
    return " ".join(args)

print(join_words("I", "am", "learning", "Python"))

# Q22
def outer(*args):
    def inner():
        return sum(args)

    return inner

a = outer(10, 20, 30)
print(a())

# Q23
def command(*args):
    for i in args:
        print(i)

command("python", "main.py", "--help")

# Q24
def report(*args, **kwargs):
    for key, value in kwargs.items():
        print(key, ":", value)

    print("Marks:", args)
    print("Total:", sum(args))

report(85, 90, 80, name="Ganesh", subject="Python")

# Q25
def total(*args):
    for i in args:
        if not isinstance(i, (int, float)):
            return "Invalid input"

    return sum(args)

print(total(10, 20, 30))
print(total(10, "Python"))

# Q26
def outer(*args, **kwargs):
    def inner():
        print(args)
        print(kwargs)

    return inner

a = outer(10, 20, name="Ganesh")
a()

# Q27
def display(name, *args, **kwargs):
    print(name)
    print(args)
    print(kwargs)

display("Ganesh", 10, 20, age=20, city="Pune")

# Q28
def merge(*args, **kwargs):
    print(args)
    print(kwargs)

a = [10, 20]
b = [30, 40]
c = {"name": "Ganesh"}
d = {"age": 20}

merge(*a, *b, **c, **d)

# Q29
def create_list(*args):
    return list(args)

print(create_list(10, 20, 30, 40))

# Q30
def wrapper(func):
    def inner(*args, **kwargs):
        return func(*args, **kwargs)

    return inner

def add(a, b):
    return a + b

a = wrapper(add)
print(a(10, b=20))