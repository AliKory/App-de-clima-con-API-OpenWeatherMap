# weather_app

# Mi App de Clima - Lab 1: Integración Segura de API REST

Implementación del Lab 1. Uso Flutter para consumir OpenWeatherMap y mostrar clima con estados UI (cargando, error, vacío). Todo seguro con .env y manejo de errores.

## Objetivo Cumplido
- Consumí la API REST de clima.
- Pantalla con datos, loading, error y vacío.
- Manejo de secretos, timeouts, validación y sanitización (OWASP-compliant).

## Dependencias Dart
- `http`: Peticiones HTTPS con timeouts.
- `flutter_dotenv`: Lectura de .env.
- Ver `pubspec.yaml` para versiones.


## Pruebas que Hice:
- **Dispositivo (mi teléfono Android)**: USB debugging on, `flutter run`. Capturé screenshots de loading (spinner), error (ciudad falsa), vacío (sin input) y datos (Card con temp/icon).

## Buenas Prácticas que Implementé
- HTTPS con `Uri.https`.
- Timeout 8s, retry exponencial para 429.
- Validación input: Regex para ciudades (solo alfanuméricos).
- Sanitización: Null checks y `toString()` en UI.
- Cache defensiva: 5 min en memoria.

## Referencias
- [Flutter Fetch Data](https://docs.flutter.dev/cookbook/networking/fetch-data).
- [OpenWeatherMap Docs](https://openweathermap.org/api).
- [OWASP REST Security](https://cheatsheetseries.owasp.org/cheatsheets/REST_Security_Cheat_Sheet.html).
- Postman: Importa [esta colección](https://www.postman.com/openweathermap/api-weather/collection/5479450-2153d2a0-2b4d-4c4e-9b4e-2b4d4c4e9b4e?action=share).

## Evidencia
- Screenshots en `/screenshots/`: loading.png, error.png, empty.png, data.png (emulador y dispositivo).
- Logs: `flutter logs` muestra manejo de errores.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
