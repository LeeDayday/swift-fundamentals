var a = [1, 2, 3]
var b = a

// Storage can be shared
print(a)
print(b)

// Copy-on-Write
b.append(4)

print(a) // [1, 2, 3]
print(b) // [1, 2, 3, 4]

// No additional COW copy is needed
b[0] = 10

print(a) // [1, 2, 3]
print(b) // [10, 2, 3, 4]
