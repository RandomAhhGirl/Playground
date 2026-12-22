l = [1, 2, 3, 4, 5]
f = [6, 7, 8, 9, 10]

print(l + f)

def add(a, b):
    print(a + b)

def min(a, b):
    print(a - b)

def mult(a, b):
    print(a * b)

a = 20
b = 40

add(a, b)

min(a, b)

mult(a, b)

while a < 1000:
    print(a, sep="/")
    a, b = b,  b + a
