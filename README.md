# Swift Fundamentals

다양한 Swift 코드를 관찰하고 동작을 추론하며, 그 과정에서 Swift의 핵심 원리를 학습하고 기록하는 저장소입니다. 

## Learning Areas

- Type System
- Memory & Lifetime
- Concurrency
- State & Mutation
- Error & Control Flow

## Learning Log

### Type System

| Topic | Learning Objective | 
| -- | -- |
| [Static Type & Dynamic Type](./type-system/01-static-dynamic-type) |  Static type과 dynamic type이 함수 및 메서드 선택에 어떤 영향을 주는지 구분한다. |
| [Generics & Type Constraint](./type-system/02-generics-type-constraint) | Generic type parameter와 constraint의 역할을 이해하고, Generic과 `any Protocol`이 구체 타입 정보를 다루는 차이를 구분한다. |
| [Optional & Optional Binding](./type-system/03-optional-binding) | `Optional<T>` 의 구조를 이해하고, `if let` 이 기존 Optional 의 타입을 변경하는 것이 아니라, unwrap된 값을 현재 scope에서 사용할 수 있게 하는 과정임을 이해한다. |
| [Opaque Type vs Existential Type](./type-system/04-some-vs-any) | some 과 any 의 구체 타입 처리 방식과 타입 정체성의 차이를 이해하고, 컴파일러가 아는 타입과 호출자에게 공개되는 인터페이스를 구분한다. |
| [Protocol Extension & Method Dispatch](./type-system/05-protocol-extension-dispatch) | 프로토콜 요구사항과 Extension 메서드의 차이를 이해하고, 정적 타입과 실제 구체 타입에 따른 Static/Dynamic Dispatch 를 구분한다. |


### Memory & Lifetime

| Topic | Learning Objective | 
| -- | -- |
| [Closure Capture & weak self](./memory-lifetime/01-closure-capture-weak-self) | Closure capture와 ARC의 관계를 이해하고, strong/weak reference가 객체의 lifetime에 미치는 영향을 판단한다. |
| [weak & unowned](./memory-lifetime/02-weak-unowned) | `weak`과 `unowned`가 표현하는 lifetime 가정의 차이를 이해하고, 객체 간 생애주기 관계에 따라 적절한 참조 방식을 판단한다. |
| [Closure Capture & Capture List](./memory-lifetime/04-capture-list)  | Capture List의 캡처 시점을 이해하고, 값 타입과 참조 타입의 캡처 방식 차이를 구분한다. |
| [Escaping vs Non-escaping Closure](./memory-lifetime/05-escaping-closure) | `@escaping` 의 의미를 이해하고, 함수의 실행 범위와 클로저의 생명주기를 구분한다. |

### Concurrency

| Topic | Learning Objective | 
| -- | -- |
| [async/await & Suspension](./concurrency/01-async-await-suspension) | `async/await`의 역할과 suspension을 이해하고, Task와 Thread 및 비동기와 동시성을 구분한다. |
| [async let](./concurrency/02-async-let) | 여러 비동기 작업을 먼저 시작하고 나중에 결과를 기다리는 흐름과 child task의 관계를 이해한다. |
| [Task Cancellation](./concurrency/03-task-cancellation) | Task cancellation이 강제 종료가 아닌 취소 요청임을 이해하고, Task가 취소에 협력하여 종료되는 흐름을 이해한다. |
| [Actor Isolation](./concurrency/04-actor-isolation/) | `actor` 가 공유 상태에 대한 접근을 조정하는 원리를 이해하고, Actor Isolation과 Access Control의 차이를 구분한다. |
| [Actor Reentrancy](/concurrency/05-actor-reentrancy/) | `await`에서 Task 가 suspend 되는 동안 다른 Task 가 같은 actor 에 진입할 수 있음을 이해하고, 상태 검사와 변경 사이의 일관성 문제를 구분한다. |
| [Task Context Inheritance](/concurrency/06-task-detached/) | `Task{}`와 Task.detached{}` 의 Actor Isolation 상속 여부를 비교하고, self, await, nonisolated의 역할 및 Task 실행 순서를 구분한다. |

### State & Mutation

| Topic | Learning Objective | 
| -- | -- |
| [Value Semantics & Mutation](./state-mutation/01-value-semantics-mutation) | Value type과 reference type의 상태 변경 차이를 이해하고, struct에서 `mutating`이 필요한 이유를 설명한다. |
| [Property Observers](./state-mutation/02-property-observers) | `willSet`과 `didSet`의 실행 시점을 이해하고, 상태 변경 전후의 값을 구분한다. |
| [inout & Exclusive Access](./state-mutation/03-inout-exclusive-access) | `inout`을 통해 호출자의 값을 변경하는 방식과 변경 중 exclusive access가 필요한 이유를 이해한다. |
| [Copy-on-Write](./state-mutation/04-copy-on-write) | Value Semantics와 물리적인 메모리 복사를 구분하고, 저장 공간의 공유 여부에 따른 COW의 동작 원리를 이해한다. |

### Error & Control Flow

| Topic | Learning Objective | 
| -- | -- |
| [defer](./error-control-flow/01-defer) | `defer`의 실행 등록 조건, Scope에 따른 실행 시점 및 LIFO 실행 순서를 이해한다. |
| [defer](./error-control-flow/01-defer) | `defer`가 등록되는 시점과 scope 종료 시 실행되는 시점을 구분한다. |
| [throws & Error Propagation](./error-control-flow/02-throws-error-propagation) | `throw`, `throws`, `try`의 역할을 구분하고 오류가 호출자를 따라 전파되는 흐름을 이해한다. |
| [Result](./error-control-flow/03-result) | 성공과 실패를 값으로 표현하는 `Result`를 이해하고, 실패를 control flow로 표현하는 `throws` 와의 차이를 구분한다. |
