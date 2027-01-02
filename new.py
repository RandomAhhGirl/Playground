#This file would be a nice file to experiment with some new concepts that I've learned

#Sec.1 List's galore:

list_1 = [1,2,3,4,5]
list_2 = [6,7,8,9,10]

print(len(list_1))

print(len(list_2))

print(list_1 * 10)

print(list_2 * 10)

print(list_1 + list_2)

print(list_1 == list_2)
print(list_1 is list_2)

if len((list_1)) > 3:
    print("Wow that's long!")

if len((list_2)) > 4:
    print("Wow that's so lame...")

#Sec.2 Some weird stuff with variables:
name = "Ryley"
age = 15
if name =="Ryley" and age == 15:
    print("Wow Ryley, you're 15? You are very young!")


x = 10*10
y = 10*10

if x == 100 and y == 100:
    print("Yes both are equal")

#Sec.2,3? Maybe some stuff with strings or whatever:
dialouge_line = "Amazing day right %s? Right now it's like %d PM in the afternoon right now."
name = "Rob"
time_of_day = 2

print(dialouge_line % (name, time_of_day))

#Apparently this is the "old school" way to do it :/ 
first_name = "Tom"
last_name = "Nicholson"
convo_line = "Hey my name is %s %s"
print(convo_line % (first_name, last_name))

#And this is the cool new way to do strings lol
print("Hey I'm seeing if {fname} can work okay?".format(fname = "Mike"))

#Sec.3 If else or something:
input = "Meow"
output = "Purrrr"

if input == "Meow" and output == "Purrrr":
    print("Silly kitty meow")
    pass
else:
    print("Not a kitty meow")
    pass
#Fyi I kinda hate how weird indents are -w-

#Sec.4 Def statements meow:
def add(a, b):
    print(a + b)

a = 20
b = 40
add(a, b)

#Joke code:
true = "True"
false = "false"
if true == "True" and false == "false":
        print("Yes that's correct")
