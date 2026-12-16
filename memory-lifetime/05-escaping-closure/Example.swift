final class Handler {
    var action: (() -> Void)?

    func execute(_ closure: () -> Void) {
        closure()
    }

    func register(_ closure: @escaping () -> Void) {
        action = closure
    }
}

let handler = Handler()

handler.execute {
    print("A")
}

handler.register {
    print("B")
}

print("C")

handler.action?()
