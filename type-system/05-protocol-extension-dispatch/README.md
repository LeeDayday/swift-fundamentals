# Protocol Extension & Method Dispatch

## Question

```swift
let a = Dog()
let b: any Animal = Dog()

a.speak()
a.move()

b.speak()
b.move()
```

`speak()` 와 `move()` 는 모두 `Dog` 와 `Animal` 의 extension에 구현되어 있다.
하지만 `speak()` 만 프로토콜의 요구사항으로 정의되어 있다.
이 차이가 실제 메서드 호출 결과에 어떤 영향을 미칠까?

## My Prediction

a 와 b 모두 실제로는 Dog 타입을 가지고 있다.
a 는 타입을 명시하지 않았으므로 런타임에 타입이 결정될 것이라고 생각했다.
따라서 a.speak() 와 a.move() 는 모두 Dog의 구현을 호출할 것으로 예상했다.
반면 b는 any Animal 로 선언되어 있어 어떤 구현이 호출될지 판단하기 어려웠다.

## What I Missed

### 타입 명시 여부와 정적 타입은 별개의 개념이다.

```swift
let a = Dog()
let b: any Animal = Dog()
```

| 변수 | 정적 타입 | 실제 구체 타입 |
| -- | -- | -- |
| a | Dog | Dog |
| b | any Animal | Dog |

타입을 명시하지 않아도 컴파일러가 타입을 추론한다.
따라서 a의 정적 타입은 컴파일 시점에 Dog 로 결정된다.
타입을 명시하지 않았다고 해서 런타임에 타입이 결정되는 것은 아니다.

### 프로토콜 요구사항과 Extension 메서드는 다르다.

```swift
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
```

- speak(): 프로토콜 요구사항이며, extension 에서 기본 구현을 제공한다.
- move(): 프로토콜 요구사항이 아니며, extension에서 추가로 제공하는 메서드다.

이 차이가 메서드 호출 결정 방식에 영향을 준다.

## Principle

### Method Dispatch

Method Dispatch란 메서드를 호출할 때 어떤 구현을 실행할지 결정하는 방식이다.

### Static Dispatch

컴파일 시점에 정적 타입을 기준으로 호출할 구현을 결정한다.

### Dynamic Dispatch

런타임에 실제 타입에 대응하는 구현을 선택할 수 있다. 프로토콜 요구사항을 존재 타입을 통해 호출할 때는 Protocol Witness Table을 통해 해당 타입의 프로토콜 구현을 찾는다.

## Result

```swift
a.speak() // Dog speaks
a.move() // Dog moves

b.speak() // Dog speaks
b.move() // Animal moves
```

b.speak() 는 프로토콜 요구사항이므로 Dog 가 제공하는 프로토콜 구현을 호출한다.

반면 b.move() 는 프로토콜 extension에만 정의된 메서드이므로 정적 타입을 기준으로 Animal extension의 구현을 호출한다.

| 구분 | b.speak() | b.move() |
| -- | -- | -- |
| 프로토콜 요구사항 | O | X |
| Dispatch 방식 | Dynamic | Static |
| 호출되는 구현 | Dog | Animal extension |

## Experiment

프로토콜 선언부에 move()를 추가한다.

```swift
protocol Animal {
    func speak()
    func move()
}
```

이제 move() 도 프로토콜의 요구사항이 된다.
나머지 코드를 변경하지 않아도 다음과 같은 결과를 얻을 수 있다.

```swift
b.speak() // Dog speaks
b.move() // Dog moves
```

프로토콜 요구사항으로 선언했는지에 따라 호출되는 구현이 달라진다.

## Important Distinction

- Type Annotation: 개발자가 타입을 명시하는 것
- Type Inference: 컴파일러가 타입을 추론하는 것
- Static Type: 컴파일 시점에 결정되는 타입
- Dynamic Type: 런타임에 실제 값이 가진 타입
- Method Dispatch: 호출할 메서드 구현을 결정하는 방식

타입을 결정하는 것과 메서드의 구현을 선택하는 것은 서로 다른 문제다.

## Design Takeaway

프로토콜을 설계할 때 다음을 고려한다.

1. 각 구현체가 자신만의 메서드 구현을 제공해야 하는가?
2. 프로토콜 타입을 통해 호출하더라도 구체 타입의 구현이 선택되어야 하는가?
3. 단순히 모든 구현체에서 사용할 수 있는 공통 기능을 제공하려는 것인가?

구체 타입에 따라 다른 구현이 호출되어야 한다면 프로토콜의 요구사항으로 선언하고, 필요한 경우 extension에서 기본 구현을 제공한다.

> 프로토콜 요구사항에 메서드를 선언하는 것과 extension에만 메서드를 정의하는 것은 다르며, 이 차이는 Method Dispatch에 영향을 준다.
