# LearnTesting

Proyecto de ejemplo que demuestra una arquitectura MVVM sencilla con servicios mock y dos enfoques de pruebas: Swift Testing (moderno) y XCTest (clásico).

## Estructura

- Modelo
  - `Models/Person.swift`: `Person` (`Identifiable`, `Equatable`, `Codable`).
- Servicios
  - `Services/PersonServices.swift` (o equivalente):
    - `PersonListService` y `PersonNameService` (protocolos).
    - `MockPersonListService` y `MockPersonNameService` (implementaciones mock usadas en tests y en la app).
- ViewModel
  - `ViewModels/PersonViewModel.swift`: `@MainActor` y `@Observable` (nuevo sistema de Observación). Expone `persons`, `selectedName` e `isLoading` y métodos `loadPersons()` y `loadName(for:)`.
- Vista
  - `ContentView.swift`: Usa el nuevo sistema de Observación con `@State` + `@Bindable` para el `PersonViewModel`.

## Pruebas incluidas

Este proyecto incluye tests escritos con ambos frameworks para que puedas comparar estilos y ergonomía:

- Swift Testing (moderno)
  - Archivo: `LearnTestingTests/PersonServicesTests.swift`
  - Características:
    - Usa anotaciones `@Suite` y `@Test`.
    - Aserciones con macros `#expect`.
    - Integración natural con `async/await`.

- XCTest (clásico)
  - Archivo: `LearnTestingTests/PersonServicesXCTests.swift`
  - Características:
    - Basado en clases que heredan de `XCTestCase`.
    - Aserciones `XCTAssert...`.
    - Soporte para `async/await` en métodos de test async.

### Qué prueban los tests

- `MockPersonListService.fetchPersons()` devuelve una lista predefinida con 3 personas: Alice, Bob y Charlie.
- `MockPersonNameService.fetchName(for:)` devuelve:
  - El nombre correcto para un id conocido (por ejemplo, `2 -> "Bob"`).
  - Un texto de fallback para ids desconocidos (por ejemplo, `42 -> "Unknown #42"`).

## Cómo ejecutar los tests

- En Xcode: Product > Test (⌘U). Esto ejecutará tanto los tests de Swift Testing como los de XCTest en el target `LearnTestingTests`.
- Para ejecutar un archivo o suite concreta:
  - Abre el archivo de tests y pulsa el botón de ejecutar al lado de cada test o suite.
- Desde la línea de comandos (opcional):
  - `xcodebuild test -scheme LearnTesting -destination 'platform=iOS Simulator,name=iPhone 16'`

## Diferencias clave entre Swift Testing y XCTest

- Estilo
  - Swift Testing: funciones anotadas con `@Suite` y `@Test`; no requiere herencia.
  - XCTest: clases que heredan de `XCTestCase` con métodos `test...()`.
- Aserciones
  - Swift Testing: `#expect`, `#require`, etc., con mensajes inline.
  - XCTest: `XCTAssertEqual`, `XCTAssertTrue`, `XCTFail`, etc.
- Concurrencia
  - Ambos soportan `async/await`, pero Swift Testing fue diseñado con concurrencia moderna desde el inicio.
- Organización y descubrimiento
  - Swift Testing: basado en anotaciones; más declarativo.
  - XCTest: basado en convención de nombres y herencia.

## Requisitos

- Xcode 15+ (Swift 5.9+) para usar Swift Testing.
- iOS/macOS de destino compatibles con el proyecto.

## Próximos pasos sugeridos

- Añadir tests del `PersonViewModel` para cubrir `loadPersons()` y `loadName(for:)` con los servicios mock.
- Simular errores en los servicios mock y verificar estados de error en el ViewModel.
- Añadir pruebas de UI si procede.
