protocol Animal {
    func speak()
}

extension Animal {
    func speak() {
        print("Animal speaks")
    }

    func move() {
        print("Animal moves")
    }
}

struct Dog: Animal {
    func speak() {
        print("Dog speaks")
    }

    func move() {
        print("Dog moves")
    }
}

let a = Dog()
let b: any Animal = Dog()

// Static type: Dog
a.speak() // Dog speaks
a.move() // Dog moves

// Static type: any Animal
// Underlying type: Dog
b.speak() // Dog speaks
b.move() // Animal moves
