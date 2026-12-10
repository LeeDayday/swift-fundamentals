# defer

## Question

```swift
func process(_ value: Int) {
    print("A")

    defer {
        print("B")
    }

    guard value > 0 else {
        print("C")
        return
    }

    print("D")
}

process(-1)
print("E")
```

`guard`에서 `return`되어 함수가 종료될 때 `defer`는 실행될까?

## My Prediction

```text
A
C
B
E
```

`defer` 선언까지 이미 실행이 도달했으므로, `guard` 에서 `return` 하더라도 함수가 종료되기 전에 `defer` 가 실행될 것이라고 생각했다.

## Principle

`defer` 는 선언 지점까지 실행이 도달했다면 현재 scope를 빠져나가기 직전에 실행된다.

반대로 `defer` 에 도달하기 전에 scope를 빠져나가면 등록되지 않는다.

```swift
guard value > 0 else {
    return
}

defer {
    print("B")
}
```

## Takeaway

`defer`를 볼 때는 다음 두 가지를 확인한다.

1. 실행 흐름이 `defer` 선언 지점까지 도달했는가?
2. 어느 scope를 빠져나갈 때 실행되는 `defer`인가?

# Review: Nested Scope & LIFO

## Question

```swift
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
        print("E)
    }

    print("F")
}

reviewScope()
```

중첩된 scope 와 동일한 scope 에 여러 defer 가 존재할 때 실행 순서는 어떻게 결정될까?

## My Prediction

defer 는 해당 statement 가 선언된 scope 가 정상적으로 종료될 때 실행된다고 생각했다.
if 문의 scope 를 벗어날 때 C 가 출력되고, 이후 F 가 출력될 것으로 예상했다.
run 함수의 scope를 벗어날 때는 A, E 순으로 선언된 defer 가 Stack 처럼 역순으로 실행되므로 E, A 순으로 출력될 것이라고 판단했다.

## What I Missed

defer 는 정상적인 종료뿐 아니라 return, throw 등으로 scope를 벗어날 때도 실행된다. 단, fatalError() 와 같은 비정상적인 프로그램 종료에서는 실행이 보장되지 않는다.

## Principle

- 중첩된 scope의 defer 는 자신이 속한 scope 를 벗어날 때 실행된다.
- 동일한 scope 에 등록된 여러 defer 는 LIFO(Last In, First Out) 방식으로 실행된다.
