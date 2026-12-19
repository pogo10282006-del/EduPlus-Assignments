# Assignment 13 - OOPS

# Q1 - Create a class and object
class Student:
    def display(self):
        print("Hello Student")

a = Student()
a.display()

# Q2 - Create a class with attributes
class Student:
    name = "Ganesh"
    age = 20

a = Student()
print(a.name)
print(a.age)

# Q3 - Create a constructor
class Student:
    def __init__(self, name, age):
        self.name = name
        self.age = age

a = Student("Ganesh", 20)
print(a.name, a.age)

# Q4 - Create multiple objects
class Student:
    def __init__(self, name):
        self.name = name

a = Student("Ganesh")
b = Student("Aditya")

print(a.name)
print(b.name)

# Q5 - Calculate area using class
class Rectangle:
    def __init__(self, length, width):
        self.length = length
        self.width = width

    def area(self):
        return self.length * self.width

a = Rectangle(10, 5)
print(a.area())

# Q6 - Create a calculator class
class Calculator:
    def add(self, a, b):
        return a + b

    def subtract(self, a, b):
        return a - b

    def multiply(self, a, b):
        return a * b

    def divide(self, a, b):
        if b != 0:
            return a / b
        return "Cannot divide by zero"

a = Calculator()

print(a.add(20, 10))
print(a.subtract(20, 10))
print(a.multiply(20, 10))
print(a.divide(20, 10))

# Q7 - Class and instance variables
class Student:
    college = "GSMCOE"

    def __init__(self, name):
        self.name = name

a = Student("Ganesh")
b = Student("Aditya")

print(a.name, a.college)
print(b.name, b.college)

# Q8 - Update object attributes
class Employee:
    def __init__(self, salary):
        self.salary = salary

a = Employee(25000)
print(a.salary)

a.salary = 30000
print(a.salary)

# Q9 - Single inheritance
class Parent:
    def show(self):
        print("Parent class")

class Child(Parent):
    def display(self):
        print("Child class")

a = Child()
a.show()
a.display()

# Q10 - Multilevel inheritance
class Grandfather:
    def show1(self):
        print("Grandfather")

class Father(Grandfather):
    def show2(self):
        print("Father")

class Child(Father):
    def show3(self):
        print("Child")

a = Child()
a.show1()
a.show2()
a.show3()

# Q11 - Multiple inheritance
class Father:
    def show1(self):
        print("Father class")

class Mother:
    def show2(self):
        print("Mother class")

class Child(Father, Mother):
    def show3(self):
        print("Child class")

a = Child()
a.show1()
a.show2()
a.show3()

# Q12 - Hierarchical inheritance
class Parent:
    def show(self):
        print("Parent class")

class Child1(Parent):
    def display1(self):
        print("First child")

class Child2(Parent):
    def display2(self):
        print("Second child")

a = Child1()
b = Child2()

a.show()
a.display1()

b.show()
b.display2()

# Q13 - Use super()
class Parent:
    def __init__(self, name):
        self.name = name

class Child(Parent):
    def __init__(self, name, age):
        super().__init__(name)
        self.age = age

a = Child("Ganesh", 20)
print(a.name, a.age)

# Q14 - Method overriding
class Animal:
    def sound(self):
        print("Animal sound")

class Dog(Animal):
    def sound(self):
        print("Bark")

a = Dog()
a.sound()

# Q15 - Method overloading using default arguments
class Calculator:
    def add(self, a, b=0, c=0):
        return a + b + c

a = Calculator()

print(a.add(10))
print(a.add(10, 20))
print(a.add(10, 20, 30))

# Q16 - Polymorphism
class Dog:
    def sound(self):
        print("Bark")

class Cat:
    def sound(self):
        print("Meow")

a = Dog()
b = Cat()

for i in [a, b]:
    i.sound()

# Q17 - Encapsulation
class Student:
    def __init__(self, marks):
        self.__marks = marks

    def display(self):
        print(self.__marks)

a = Student(85)
a.display()

# Q18 - Getter and setter methods
class Student:
    def __init__(self, marks):
        self.__marks = marks

    def get_marks(self):
        return self.__marks

    def set_marks(self, marks):
        if 0 <= marks <= 100:
            self.__marks = marks

a = Student(85)

print(a.get_marks())

a.set_marks(95)
print(a.get_marks())

# Q19 - Public, protected and private variables
class Student:
    def __init__(self):
        self.name = "Ganesh"
        self._age = 20
        self.__marks = 85

    def display(self):
        print(self.name)
        print(self._age)
        print(self.__marks)

a = Student()
a.display()

# Q20 - Abstraction
from abc import ABC, abstractmethod

class Shape(ABC):
    @abstractmethod
    def area(self):
        pass

class Square(Shape):
    def __init__(self, side):
        self.side = side

    def area(self):
        return self.side ** 2

a = Square(5)
print(a.area())

# Q21 - Static method
class Calculator:
    @staticmethod
    def add(a, b):
        return a + b

print(Calculator.add(10, 20))

# Q22 - Class method
class Student:
    college = "GSMCOE"

    @classmethod
    def change_college(cls, name):
        cls.college = name

print(Student.college)

Student.change_college("PICT")
print(Student.college)

# Q23 - Count number of objects
class Student:
    count = 0

    def __init__(self):
        Student.count += 1

a = Student()
b = Student()
c = Student()

print("Total objects:", Student.count)

# Q24 - Use __str__ method
class Student:
    def __init__(self, name, age):
        self.name = name
        self.age = age

    def __str__(self):
        return f"{self.name} - {self.age}"

a = Student("Ganesh", 20)
print(a)

# Q25 - Operator overloading
class Number:
    def __init__(self, n):
        self.n = n

    def __add__(self, other):
        return self.n + other.n

a = Number(10)
b = Number(20)

print(a + b)

# Q26 - Check object type
class Student:
    pass

a = Student()

print(type(a))
print(isinstance(a, Student))

# Q27 - Composition
class Engine:
    def start(self):
        print("Engine started")

class Car:
    def __init__(self):
        self.engine = Engine()

    def start(self):
        self.engine.start()
        print("Car started")

a = Car()
a.start()

# Q28 - Bank account using encapsulation
class BankAccount:
    def __init__(self, balance):
        self.__balance = balance

    def deposit(self, amount):
        if amount > 0:
            self.__balance += amount

    def withdraw(self, amount):
        if 0 < amount <= self.__balance:
            self.__balance -= amount
        else:
            print("Invalid amount or insufficient balance")

    def display(self):
        print("Balance:", self.__balance)

a = BankAccount(5000)

a.deposit(2000)
a.withdraw(1000)
a.display()

# Q29 - Employee salary calculation
class Employee:
    def __init__(self, name, salary):
        self.name = name
        self.salary = salary

    def annual_salary(self):
        return self.salary * 12

a = Employee("Ganesh", 100000)

print(a.name)
print("Monthly salary:", a.salary)
print("Annual salary:", a.annual_salary())

# Q30 - Student result management
class Student:
    def __init__(self, name, marks):
        self.name = name
        self.marks = marks

    def total(self):
        return sum(self.marks)

    def average(self):
        return sum(self.marks) / len(self.marks)

    def result(self):
        for i in self.marks:
            if i < 40:
                return "Fail"

        return "Pass"

a = Student("Ganesh", [85, 90, 80, 95, 88])

print("Name:", a.name)
print("Total:", a.total())
print("Average:", a.average())
print("Result:", a.result())