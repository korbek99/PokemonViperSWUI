# 🐉 PokemonViperSWUI

[![Swift Version](https://img.shields.io/badge/Swift-6.0-orange.svg?style=flat&logo=swift)](https://swift.org)
[![Platform](https://img.shields.io/badge/Platform-iOS%2017%2B-blue.svg?style=flat&logo=apple)](https://developer.apple.com/ios/)
[![Architecture](https://img.shields.io/badge/Architecture-VIPER-red.svg?style=flat)](https://en.wikipedia.org/wiki/VIPER)

> **"Pokédex profesional construida con arquitectura VIPER y SwiftUI."**

`PokemonViperSWUI` es una aplicación de demostración técnica que rompe con el estándar MVVM para explorar el patrón **VIPER**.
Utiliza la [PokeAPI](https://pokeapi.co/) para mostrar información detallada de Pokémon en una interfaz moderna, escalable y altamente testeable.

---

## 🏗️ Implementación de VIPER en SwiftUI

A diferencia de las implementaciones tradicionales, este proyecto adapta VIPER a las bondades de **SwiftUI**:

* **View:** Declarativa y reactiva, conectada al Presenter mediante `ObservedObject`.
* **Interactor:** Encargado de la lógica de negocio pura (Llamadas a la API y parseo de datos).
* **Presenter:** Actúa como el puente, formateando los datos para la vista y gestionando el estado de la UI.
* **Entity:** Modelos de datos (`Pokemon`, `Species`) que representan los objetos de la PokeAPI.
* **Router (Wireframe):** Gestiona la navegación entre la lista y los detalles, además de inyectar las dependencias necesarias.

---

## 🚀 Características Clave
- **Consumo de PokeAPI:** Manejo de endpoints complejos y datos anidados.
- **Dependency Injection:** Ensamblaje modular a través del Router.
- **Async/Await:** Uso de concurrencia moderna de Swift para peticiones de red.
- **UI Dinámica:** Listado con imágenes y detalles técnicos de cada Pokémon.
- **Clean Architecture:** Código organizado para facilitar las pruebas unitarias.

---

## 📸 Capturas de Pantalla

| Pokedex Main | Pokemon Detail |
| :---: | :---: |

---

## 📖 Notas para Estudiantes
Si estás estudiando cómo separar responsabilidades en una app grande, revisa estos archivos:
1.  **`PokemonRouter.swift`**: Mira cómo se crean las instancias de cada capa y cómo se conectan.
2.  **`PokemonInteractor.swift`**: Aquí es donde ocurre la "magia" de la red, sin saber nada de la interfaz de usuario.
3.  **`PokemonPresenter.swift`**: Observa cómo el Presenter maneja la lógica de "Cargando..." o "Error".

---

## 🛠️ Instalación y Uso

1.  Clona el repositorio:
2.  Abre `PokemonViperSWUI.xcodeproj` en Xcode 15 o superior.
3.  Selecciona un simulador con iOS 17+.
4.  Presiona `Cmd + R` para ejecutar.

---

## 👤 Autor
**Korbek99**
- [GitHub Profile](https://github.com/korbek99)

---
*Si te gusta este enfoque de arquitectura, ¡dale una ⭐️ al repo para seguir creando contenido educativo!*
