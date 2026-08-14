# Swift 6, SwiftUI & UIKit Modern Development Knowledge Base

## 1. Swift 6 Concurrency & Strict Memory Safety
- **Actors & Isolation**: Use `actor` for thread-safe shared mutable state. Mark UI-updating code and ViewModels with `@MainActor`.
- **Structured Concurrency**: Prefer `async let` and `withTaskGroup` over unstructured `Task { }`.
- **Sendable Types**: Ensure types passed across concurrency boundaries conform to `Sendable` (immutable structs, actors, or final classes with immutable properties).
- **AsyncStream**: Use `AsyncStream` / `AsyncThrowingStream` to bridge delegate callbacks and notification patterns into modern async iteration.

## 2. Modern SwiftUI State & Navigation (iOS 17/18+)
- **Observation Framework (`@Observable`)**:
  - Use `@Observable final class MyViewModel` instead of legacy `ObservableObject` and `@Published`.
  - In Views, use `@State` to instantiate the model, or `@Bindable` when creating bindings to its properties.
  - Avoid `@ObservedObject` and `@StateObject` in modern codebases.
- **NavigationStack**:
  - Use typed navigation with `.navigationDestination(for: DestinationType.self)`.
  - Maintain navigation state in a NavigationPath or typed array in the ViewModel.
- **Animations & Fluid UI**:
  - Use `.animation(.spring(response: 0.35, dampingFraction: 0.8), value: property)`
  - Use `matchedGeometryEffect(id:in:)` for hero transitions.
  - Use `.contentTransition(.numericText())` and `.symbolEffect()` for SF Symbols.

## 3. UIKit Integration & Interoperability
- **UIViewRepresentable / UIViewControllerRepresentable**:
  - Implement `makeUIView`, `updateUIView`, and `makeCoordinator` to handle delegate callbacks cleanly.
  - Clean up resources in `dismantleUIView`.
- **Programmatic AutoLayout**:
  - Set `translatesAutoresizingMaskIntoConstraints = false`.
  - Activate constraints in batch via `NSLayoutConstraint.activate([...])`.

## 4. Architecture & Testing
- **Clean MVVM / Clean Architecture**:
  - **View**: Pure declarative presentation layer.
  - **ViewModel**: Manages UI state, annotated with `@Observable` and `@MainActor`.
  - **Service / Repository**: Protocol-oriented, async, injected via initializers.
- **Swift Testing Framework**:
  - Use `@Test` and `#expect(result == expected)` instead of `XCTestCase` and `XCTAssertEqual`.
  - Use `@Suite` for grouping and parameterized testing with `@Test(arguments: [...])`.
