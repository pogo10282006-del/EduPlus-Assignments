# Assignment 11 - Iterator, Closure, Generator and Decorator

# Q1
class Numbers:
    def __init__(self, n):
        self.n = n
        self.i = 1

    def __iter__(self):
        return self

    def __next__(self):
        if self.i > self.n:
            raise StopIteration

        a = self.i
        self.i += 1
        return a

for i in Numbers(5):
    print(i)

# Q2
class Fibonacci:
    def __init__(self, limit):
        self.limit = limit
        self.a = 0
        self.b = 1

    def __iter__(self):
        return self

    def __next__(self):
        if self.a > self.limit:
            raise StopIteration

        n = self.a
        self.a, self.b = self.b, self.a + self.b
        return n

for i in Fibonacci(50):
    print(i)

# Q3
def even(n):
    for i in range(2, n + 1, 2):
        yield i

for i in even(10):
    print(i)

# Q4
def multiplier(n):
    def inner(a):
        return a * n

    return inner

double = multiplier(2)
print(double(10))

# Q5
def read_lines(lines):
    for i in lines:
        yield i

a = ["Hello", "Good Morning", "Python"]

for i in read_lines(a):
    print(i)

# Q6
def decorator(func):
    def inner():
        print("Before function")
        func()
        print("After function")

    return inner

@decorator
def display():
    print("Hello Python")

display()

# Q7
a = [10, 20, 30]
b = iter(a)

print(next(b))
print(next(b))
print(next(b))

# Q8
def counter(func):
    count = 0

    def inner():
        nonlocal count
        count += 1
        func()
        print("Function calls:", count)

    return inner

def display():
    print("Hello")

a = counter(display)
a()
a()
a()

# Q9
a = [10, 15, 20, 25, 30]
b = (i for i in a if i % 2 == 0)

for i in b:
    print(i)

# Q10
import time

def timer(func):
    def inner():
        start = time.time()
        func()
        end = time.time()
        print("Execution time:", end - start)

    return inner

@timer
def display():
    for i in range(5):
        print(i)

display()

# Q11
a = [10, 20, 30]
b = iter(a)

print("Iterable:", a)
print("Iterator:", b)
print(next(b))
print(next(b))

# Q12
def calculator(a, b):
    def inner(op):
        if op == "+":
            return a + b
        elif op == "-":
            return a - b
        elif op == "*":
            return a * b
        elif op == "/":
            if b != 0:
                return a / b
            return "Cannot divide by zero"

    return inner

a = calculator(20, 10)

print(a("+"))
print(a("-"))
print(a("*"))
print(a("/"))

# Q13
def combine(*args):
    for a in args:
        for i in a:
            yield i

for i in combine([10, 20], [30, 40]):
    print(i)

# Q14
def logger(func):
    def inner():
        print("Calling:", func.__name__)
        func()

    return inner

@logger
def display():
    print("Hello")

display()

# Q15
def numbers():
    for i in range(1, 6):
        yield i

for index, value in enumerate(numbers()):
    print(index, value)

# Q16
def outer():
    count = 0

    def increase():
        nonlocal count
        count += 1
        return count

    def decrease():
        nonlocal count
        count -= 1
        return count

    return increase, decrease

a, b = outer()

print(a())
print(a())
print(b())

# Q17
def counter():
    n = 1

    while True:
        yield n
        n += 1

a = counter()

for i in range(5):
    print(next(a))

# Q18
def validate(func):
    def inner(a, b):
        if a < 0 or b < 0:
            print("Invalid input")
        else:
            print(func(a, b))

    return inner

@validate
def add(a, b):
    return a + b

add(10, 20)
add(-5, 10)

# Q19
class Students:
    def __init__(self, names):
        self.names = names
        self.i = 0

    def __iter__(self):
        return self

    def __next__(self):
        if self.i >= len(self.names):
            raise StopIteration

        name = self.names[self.i]
        self.i += 1
        return name

a = Students(["Ganesh", "Aditya", "Suraj"])

for i in a:
    print(i)

# Q20
def machine():
    state = "OFF"

    def change():
        nonlocal state

        if state == "OFF":
            state = "ON"
        else:
            state = "OFF"

        return state

    return change

a = machine()

print(a())
print(a())
print(a())

# Q21
def prime(n):
    for i in range(2, n + 1):
        count = 0

        for j in range(1, i + 1):
            if i % j == 0:
                count += 1

        if count == 2:
            yield i

for i in prime(20):
    print(i)

# Q22
def repeat(n):
    def decorator(func):
        def inner():
            for i in range(n):
                func()

        return inner

    return decorator

@repeat(3)
def display():
    print("Hello Python")

display()

# Q23
def numbers():
    for i in range(1, 4):
        yield i

def letters():
    for i in ["A", "B", "C"]:
        yield i

for a, b in zip(numbers(), letters()):
    print(a, b)

# Q24
def cache():
    data = {}

    def square(n):
        if n in data:
            print("From cache")
            return data[n]

        data[n] = n ** 2
        return data[n]

    return square

a = cache()

print(a(5))
print(a(10))
print(a(5))

# Q25
def combine():
    yield from [10, 20, 30]
    yield from [40, 50, 60]

for i in combine():
    print(i)

# Q26
def handle_error(func):
    def inner(a, b):
        try:
            print(func(a, b))
        except Exception as e:
            print(e)

    return inner

@handle_error
def divide(a, b):
    return a / b

divide(10, 2)
divide(10, 0)

# Q27
class Numbers:
    def __init__(self):
        self.i = 1

    def __iter__(self):
        return self

    def __next__(self):
        if self.i > 3:
            raise StopIteration

        a = self.i
        self.i += 1
        return a

a = Numbers()

try:
    while True:
        print(next(a))
except StopIteration:
    print("Iteration completed")

# Q28
def config(host, port):
    def connect():
        print("Host:", host)
        print("Port:", port)

    return connect

a = config("localhost", 3306)
a()

# Q29
def process(n):
    for i in range(n):
        yield i ** 2

a = process(1000000)

for i in range(5):
    print(next(a))

# Q30
def keyword_only(func):
    def inner(*args, **kwargs):
        if args:
            raise TypeError("Use keyword arguments only")

        return func(**kwargs)

    return inner

@keyword_only
def add(a, b):
    return a + b

print(add(a=10, b=20))