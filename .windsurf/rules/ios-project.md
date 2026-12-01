
# Reglas del proyecto iOS

## Objetivo
Desarrollar una aplicación nativa para iPhone utilizando Swift y SwiftUI,
con la posibilidad de compilar y generar un archivo IPA para instalar
o distribuir la aplicación.

## Tecnologías
- Swift
- SwiftUI
- Xcode
- iOS SDK
- Swift Package Manager cuando se requieran dependencias

## Reglas de desarrollo
- Utilizar SwiftUI como framework principal de interfaz.
- Mantener una arquitectura organizada, modular y escalable.
- Separar vistas, modelos, servicios y lógica de negocio.
- Evitar archivos excesivamente grandes.
- Utilizar nombres claros y descriptivos.
- No duplicar código innecesariamente.
- Mantener compatibilidad con la versión de iOS definida en el proyecto.
- No agregar dependencias externas sin justificar su necesidad.
- No modificar configuraciones de firma sin autorización.
- No reemplazar funcionalidades existentes al implementar nuevas.
- Antes de modificar archivos, analizar la estructura existente.
- Verificar errores de compilación después de cada cambio importante.

## Interfaz
- Diseñar interfaces modernas, intuitivas y adaptadas a iPhone.
- Utilizar componentes reutilizables.
- Considerar modo claro y modo oscuro.
- Respetar Safe Areas.
- Evitar interfaces saturadas.
- Utilizar navegación nativa de SwiftUI.

## Compilación
- El proyecto debe ser compatible con Xcode.
- Utilizar configuración Debug para desarrollo.
- Utilizar configuración Release para distribución.
- Mantener correctamente Bundle Identifier y Signing.
- Preparar el proyecto para generar un IPA mediante Archive y Export.

## Entrega
- Mantener el código fuente completo.
- Documentar configuraciones necesarias.
- No afirmar que el IPA fue generado si la compilación no se ejecutó correctamente.
- Informar errores, dependencias y requisitos pendientes.

## Compatibilidad con iPad

- La aplicación debe ser compatible con iPhone y iPad.
- Debe soportar específicamente iPad de 9.ª generación.
- Debe utilizar SwiftUI con diseño adaptativo.
- No diseñar exclusivamente para pantallas de iPhone.
- Considerar la pantalla de 10.2 pulgadas del iPad 9.
- Aprovechar el espacio adicional en pantalla.
- Permitir orientación vertical y horizontal, salvo que el módulo requiera restricciones.
- Adaptar navegación, formularios, tablas y paneles según el tamaño de pantalla.
- Evitar estirar interfaces de iPhone para llenar la pantalla del iPad.
- Utilizar layouts adaptativos, GeometryReader cuando sea necesario,
  ViewThatFits y Grid.
- Validar visualmente la aplicación en un simulador de iPad 9.
- Considerar interacción táctil y tamaños apropiados de botones.
- Mantener compatibilidad con iPadOS definido en el proyecto.
