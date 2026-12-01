# JJ-iOS-001

Aplicación nativa para iPhone y iPad desarrollada con **Swift** y **SwiftUI**.
Estado actual: **base del proyecto** (sin funcionalidad de negocio todavía).

## Requisitos

| Herramienta        | Versión                 | Uso                             |
| ------------------ | ----------------------- | ------------------------------- |
| macOS              | 13 (Ventura) o superior | Obligatorio para compilar       |
| Xcode              | 14 o superior           | Compilación, simulador, Archive |
| Swift              | 5.x (incluido en Xcode) | Lenguaje                        |
| Destino iOS/iPadOS | **16.0+**               | Deployment target del proyecto  |

> El desarrollo del código puede hacerse en cualquier editor (p. ej. Windsurf),
> pero la **compilación, el simulador y la generación del IPA requieren macOS + Xcode**.

## Estructura del proyecto

Arquitectura **MVVM + capa de servicios**.

```
JJ-iOS-001/
├── JJ-iOS-001.xcodeproj/            Proyecto de Xcode (esquema compartido incluido)
├── JJ-iOS-001/                      Código fuente y recursos
│   ├── App/                         Punto de entrada (@main) e inyección de dependencias
│   ├── Models/                      Modelos de datos (Structs/Codable)
│   ├── ViewModels/                  Lógica de presentación (ObservableObject, @Published)
│   ├── Views/                       Pantallas (SwiftUI)
│   ├── Components/                  Componentes de UI reutilizables
│   ├── Services/                    Servicios (red, persistencia) — protocolos + implementaciones
│   ├── Utilities/                   Constantes, extensiones y helpers
│   └── Resources/Assets.xcassets    AppIcon, AccentColor, recursos gráficos
├── JJ-iOS-001Tests/                 Pruebas unitarias (XCTest)
├── JJ-iOS-001UITests/               Pruebas de UI (XCUITest)
└── Config/
    ├── Debug.xcconfig               Configuración de compilación Debug
    ├── Release.xcconfig             Configuración de compilación Release (Archive/IPA)
    └── ExportOptions.plist          Opciones para exportar el IPA con xcodebuild
```

### Convenciones

- Las **Views** no contienen lógica de negocio; consumen un `ViewModel`.
- Los **ViewModels** son `ObservableObject` y publican estado con `@Published`.
- Los **Services** se definen con protocolos para permitir inyección y mocks en tests.
- Los componentes reutilizables van en `Components/` y las constantes en `Utilities/`.
- iOS 16 como mínimo: se usa `NavigationSplitView` (navegación adaptativa iPhone/iPad)
  y `ObservableObject` (no `@Observable`, que requiere iOS 17).

## Cómo ejecutar (en un Mac con Xcode)

1. Abrir el proyecto:
   ```bash
   open JJ-iOS-001/JJ-iOS-001.xcodeproj
   ```
2. Seleccionar el esquema **JJ-iOS-001** (ya viene compartido).
3. Elegir destino: simulador de **iPhone** (p. ej. iPhone 15) o de **iPad (9.ª generación)**.
4. Ejecutar con `Cmd + R`. Ejecutar pruebas con `Cmd + U`.

Por línea de comandos (simulador):

```bash
xcodebuild -project JJ-iOS-001/JJ-iOS-001.xcodeproj \
  -scheme JJ-iOS-001 \
  -destination 'platform=iOS Simulator,name=iPhone 15' \
  build test
```

## Generación del IPA (Release / Archive)

1. Completar el **Team ID** de Apple Developer en `Config/Debug.xcconfig`
   y `Config/Release.xcconfig` (`DEVELOPMENT_TEAM`) y en `Config/ExportOptions.plist` (`teamID`).
2. Crear el archivo:
   ```bash
   xcodebuild -project JJ-iOS-001/JJ-iOS-001.xcodeproj \
     -scheme JJ-iOS-001 \
     -configuration Release \
     -archivePath build/JJ-iOS-001.xcarchive \
     archive
   ```
3. Exportar el IPA:
   ```bash
   xcodebuild -exportArchive \
     -archivePath build/JJ-iOS-001.xcarchive \
     -exportPath build/ \
     -exportOptionsPlist Config/ExportOptions.plist
   ```

El método de exportación actual es `development` (instalación directa sin App Store).
Para distribución por App Store o Ad-Hoc, ajustar `method` en `Config/ExportOptions.plist`.

## CI/CD con GitHub Actions

El repositorio incluye el workflow `.github/workflows/ios-ci.yml` (debe quedar en la
raíz del repositorio Git) con dos trabajos:

1. **Build y Tests** — Automático en cada `push`/`pull_request`. Compila en Debug
   y ejecuta los tests unitarios y de UI en un simulador de iPhone (runner `macos-14`).
   No requiere cuenta de Apple ni certificados.

2. **Archive y exportación de IPA** — Manual: pestaña _Actions_ → _iOS CI_ →
   _Run workflow_ → activar **Generar IPA firmado**. Requiere una cuenta de
   Apple Developer (de pago) y estos secretos configurados en el repositorio
   (_Settings → Secrets and variables → Actions_):

| Secreto                           | Contenido                                                |
| --------------------------------- | -------------------------------------------------------- |
| `IOS_TEAM_ID`                     | Team ID de Apple Developer (10 caracteres)               |
| `IOS_CERT_P12_BASE64`             | Certificado de distribución (.p12) codificado en Base64  |
| `IOS_P12_PASSWORD`                | Contraseña del archivo .p12                              |
| `IOS_PROVISIONING_PROFILE_BASE64` | Perfil de aprovisionamiento (.mobileprovision) en Base64 |
| `IOS_PROVISIONING_PROFILE_NAME`   | Nombre del perfil de aprovisionamiento                   |

Para codificar los archivos en Base64 desde Windows (PowerShell):

```powershell
[Convert]::ToBase64String([IO.File]::ReadAllBytes("certificado.p12"))
[Convert]::ToBase64String([IO.File]::ReadAllBytes("perfil.mobileprovision"))
```

El IPA firmado (método `ad-hoc`) queda disponible como **artefacto descargable**
de la ejecución durante 14 días. El workflow usa firma manual con keychain temporal
y limpia el keychain al finalizar.

## Configuración clave

| Parámetro         | Valor                                                      | Ubicación           |
| ----------------- | ---------------------------------------------------------- | ------------------- |
| Bundle ID         | `com.jj.ios001`                                            | `Config/*.xcconfig` |
| Versión           | 1.0 (build 1)                                              | `Config/*.xcconfig` |
| Deployment target | iOS 16.0                                                   | `Config/*.xcconfig` |
| Dispositivos      | iPhone + iPad (`TARGETED_DEVICE_FAMILY = 1,2`)             | `Config/*.xcconfig` |
| Info.plist        | Generado automáticamente (`GENERATE_INFOPLIST_FILE = YES`) | `Config/*.xcconfig` |
| Firma             | Automática, Team ID **pendiente**                          | `Config/*.xcconfig` |

## Pendientes antes de distribuir

- [ ] Asignar **DEVELOPMENT_TEAM** (Team ID de Apple Developer) en los `.xcconfig`.
- [ ] Definir el método de distribución en `Config/ExportOptions.plist`.
- [ ] Añadir el icono de la app (1024x1024) en `Assets.xcassets/AppIcon.appiconset`.
- [ ] Verificar errores de compilación (GitHub Actions o Xcode en Mac).
- [ ] Subir el proyecto a un repositorio GitHub (el workflow iOS CI corre automáticamente).
- [ ] Configurar los secretos de firma para habilitar la generación del IPA en CI.
- [ ] Definir las funcionalidades de negocio (siguiente etapa).
