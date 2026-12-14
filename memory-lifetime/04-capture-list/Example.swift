// MARK: - Value Type Capture

func run() {
    var count = 0

    let closureA = {
        print(count)
    }

    let closureB = { [count] in
        print(count)
    }

    count = 10

    closureA()
    closureB()

    count = 20

    closureA()
    closureB()
}

run()

// MARK: - Reference Type Capture

final class Counter {
    var count = 0
}

let counter = Counter()

let closure = { [counter] in
    print(counter.count)
}

counter.count = 10

closure()
