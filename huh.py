with open('input.txt') as f:
    l = [line for line in f]

print(l)

with open('input.txt') as f:
    l = [line.rstrip() for line in f]

print(l)

file = open("input.txt", "r")
content = file.read()
lines = content.splitlines()
dict = {}
for line in lines:
    number = int(line)
    dict[number] = dict.get(number, 0) + 1
most_frequents = sorted(
    dict.items(),
    key=lambda element: element[1],
    reverse=True

)

numbers = most_frequents[:3]
products = numbers[0][0] * numbers[1][0] * numbers[2][0]
print(f"{products}")
