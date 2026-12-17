# Escaping vs Non-escaping Closure

## Question

```swift
func execute(_ closure: () -> Void) {
    closure()
}

func register(_ closure: @escaping () -> Void) {
    action = closure
}
```

두 메서드 모두 클로저를 매개변수로 받는데, 왜 register()에만 @escaping 이 필요할까?

## My Prediction

execute() 는 전달받은 클로저를 바로 호출하고, register 는 전달받은 클로저를 인스턴스의 action 프로퍼티에 저장한다.

따라서 A, C, B 순서로 출력될 것이라고 예상했다.

@escaping 은 약한 참조처럼 함수가 종료된 이후 클로저에 접근할 수 없도록 하는 역할이라고 생각다.

## What I Missed

@escaping 의 역할을 반대로 이해했다.

@escaping은 전달받은 클로저가 함수의 실행 범위를 벗어나 함수가 종료된 이후에도 존재하고 사용될 수 있도록 허용한다.

## Principle

- Non-escaping Closure: 전달받은 클로저가 함수의 실행 범위를 벗어날 수 없다. 클로저 매개변수의 기본 동작이다.
- Escaping Closure: 전달받은 클로저가 함수의 실행 범위를 벗어날 수 있다.

@escaping 은 함수 종료 이후의 실행을 강제하는 것이 아니라 허용하는 선언이다.

## Experiment

```swift
func register(_ closure: () -> Void) {
    closure()
    action = closure // Compile error
}
```

### Result

함수 내부에서 클로저를 호출했더라도, 해당 클로저를 프로퍼티에 저장하려면 @escaping 이 필요하다.

## Important Distinction

- @escaping: 클로저가 함수의 실행 범위를 벗어날 수 있는가?
- [weak self]: 클로저가 인스턴스를 어떤 참조 방식으로 캡처하는가?

두 개념은 생명주기와 관련되지만 관리하는 대상이 다르다.

## Takeaway

@escaping 의 필요성을 판단할 때는 클로저의 호출 시점뿐 아니라, 전달받은 함수의 실행범위를 벗어나서도 유지될 수 있는지를 확인한다.
