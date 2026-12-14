# Closure Capture & Capture List

## Question

```swift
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
```

Capture List의 사용 여부에 따라 출력 결과가 어떻게 달라질까?

## My Prediction

```
10
0
20
0
```

closureB는 정의되는 시점의 count를 캡쳐하는 Capture List를 사용한다.

클로저가 정의되는 시점에 count 는 0으로 초기화되어 있었으므로, 이후 외부의 count 가 변경되더라도 0이 출력될 것이라고 예상했다.

## Principle

Capture List 는 클로저가 생성되는 시점의 값을 별도의 상수로 캡쳐한다.

```swift
let closureA = {
    print(count)
}

let closureB = { [count] in 
    print(count)
}
```

- closureA: 외부 변수의 저장 공간을 공유한다.
- closureB: 생성 시점의 count 값을 캡처하낟.

## Experiment: Reference Type

```swift
final class Counter {
    var count = 0
}

let counter = Counter()

let closure = { [counter] in
    print(counter.count)
}

counter.count = 10

closure()
```

## My Prediction

10 이 출력될 것으로 예상. 참조한 것을 가리킬 것으로 예상

## Principle

참조 타입에서 캡처하는 값은 인스턴스에 대한 참조다.

따라서 [counter] 는 인스턴스 자체를 복제하지 않으며, 동일한 인스턴스를 기본적으로 강하게 참조한다.

## Important Distinction

| Capture List | 캡쳐 대상 | 외부 상태 변경 반영 |
| -- | -- | -- |
| [count] (Int) | 정수 값 | X |
| [counter] (Class) | 인스턴스에 대한 참조 | O |

## Takeaway

Capture List 는 클로스 생성 시점의 값을 고정하는 것이지, 참조 대상의 내부 상태까지 고정하는 것은 아니다.
