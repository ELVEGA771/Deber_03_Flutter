# Deber 03 - Flutter

Este repositorio contiene una pequeña aplicación Flutter de ejemplo que muestra
una lista de elementos con imagen y un botón de favorito, y una segunda pantalla
con los elementos marcados como favoritos. El estado de favoritos se maneja con
`Provider`.

## Capturas

Este README originalmente mostraba capturas de la app. Si quieres que las
añada al repositorio, sube las imágenes o dime y yo las incluiré en
`docs/screenshots/`.
## Estructura relevante

- `lib/main.dart` — entrada de la app y `BottomAppBar` con navegación entre
  pantallas.
- `lib/screens/home/home_screen.dart` — pantalla principal (GridView de items).
- `lib/screens/favorite/favorite_screen.dart` — pantalla con favoritos.
- `lib/providers/favorites_provider.dart` — Provider que gestiona favoritos.
- `assets/images/imagen.jpg` — imagen usada para los items (declarada en
  `pubspec.yaml`).

## Cómo ejecutar

En Windows PowerShell, desde la raíz del proyecto:

```powershell
cd "c:\Users\andyv\Documents\Flutter\deber_03"
flutter pub get
flutter run
```

Nota: Si quieres generar una build para Android o iOS sigue los comandos
normales de Flutter (`flutter build apk`, `flutter build ios`, etc.).

## Dependencias

La app usa la librería `provider` para manejar el estado. Está ya incluida en
`pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.5+1
```

## Créditos

Proyecto de ejemplo preparado como ejercicio — ajusta imágenes y textos según
necesites.


