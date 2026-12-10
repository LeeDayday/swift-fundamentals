// MARK: - Early Return
func process(_ value: Int) {
    print("A")

    defer {
        print("B")
    }

    guard value > 0 else {
        print("C")
    }

    print("D")
}

process(-1)
print("E")

// MARK: - Review: Nested Scope & LIFO

func reviewScope() {
    defer {
        print("A")
    }

    print("B")

    if true {
        defer {
            print("C")
        }

        print("D")
    }

    defer {
        print("E")
    }

    print("F")
}

reviewScope()
