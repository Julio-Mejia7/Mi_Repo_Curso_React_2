# Calculadora de IMC

Aplicación Flutter que calcula el Índice de Masa Corporal (IMC) a partir del peso y la altura del usuario.

## Requisitos

- [Flutter SDK](https://docs.flutter.dev/get-started/install/windows/android) (versión 3.24 o superior)
- [Android Studio](https://developer.android.com/studio) con un emulador configurado
- Android SDK instalado

## Cómo correr el proyecto

1. Clona el repositorio:
   ```bash
   git clone <url-del-repositorio>
   cd app_imc_flutter
   ```

2. Instala las dependencias:
   ```bash
   flutter pub get
   ```

3. Inicia un emulador Android desde Android Studio (Device Manager).

4. Corre la app:
   ```bash
   flutter run
   ```

## Funcionalidades

- Ingreso de peso (kg) y altura (m)
- Cálculo del IMC
- Clasificación: Bajo peso, Peso normal, Sobrepeso, Obesidad
- Validación de campos
