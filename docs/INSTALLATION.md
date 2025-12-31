# 📦 Guía de Instalación

Guía paso a paso para configurar el proyecto desde cero.

## Requisitos Previos

### 1. Docker Desktop

**Windows:**

1. Descarga [Docker Desktop](https://www.docker.com/products/docker-desktop/)
2. Ejecuta el instalador
3. Reinicia tu computadora
4. Abre Docker Desktop y espera a que inicie

Verifica la instalación:

```bash
docker --version
docker-compose --version
```

### 2. Flutter SDK

**Windows:**

Opción A - Con Chocolatey:

```bash
choco install flutter
```

Opción B - Manual:

1. Descarga Flutter desde [flutter.dev](https://flutter.dev/docs/get-started/install/windows)
2. Extrae en `C:\flutter`
3. Agrega `C:\flutter\bin` al PATH del sistema

Verifica la instalación:

```bash
flutter doctor
```

### 3. Android Studio

1. Descarga [Android Studio](https://developer.android.com/studio)
2. Instala con las opciones por defecto
3. Abre Android Studio > SDK Manager
4. Instala Android SDK 34 (o superior)
5. Instala Android SDK Build-Tools
6. Instala Android Emulator

### 4. Configurar emulador Android

1. Android Studio > Device Manager
2. Create Device
3. Selecciona un dispositivo (ej: Pixel 6)
4. Selecciona una imagen del sistema (API 34)
5. Finish

---

## Instalación del Backend

### Paso 1: Navegar al directorio

```bash
cd c:\ACode\program\flutter\appFirst\backend
```

### Paso 2: Configurar variables de entorno

```bash
# El archivo .env ya está creado con valores por defecto
# Puedes editarlo si necesitas cambiar algo
```

### Paso 3: Iniciar con Docker

```bash
# Construir e iniciar los contenedores
docker-compose up -d

# Ver logs
docker-compose logs -f backend
```

### Paso 4: Verificar

Abre en el navegador: http://localhost:8000/docs

Deberías ver la documentación Swagger de la API.

---

## Instalación de Flutter App

### Paso 1: Navegar al directorio

```bash
cd c:\ACode\program\flutter\appFirst\flutter_app
```

### Paso 2: Instalar dependencias

```bash
flutter pub get
```

### Paso 3: Configurar Google Maps API Key

1. Ve a [Google Cloud Console](https://console.cloud.google.com/)
2. Crea un proyecto nuevo
3. Habilita "Maps SDK for Android"
4. Crea una API Key

5. Edita `android/app/src/main/AndroidManifest.xml`:

```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="TU_API_KEY_AQUI"/>
```

### Paso 4: Ejecutar la app

```bash
# Listar dispositivos disponibles
flutter devices

# Ejecutar en emulador o dispositivo
flutter run
```

---

## Verificación Final

### Backend

- [ ] Docker Desktop corriendo
- [ ] `docker-compose up -d` ejecutado sin errores
- [ ] http://localhost:8000/docs muestra Swagger
- [ ] http://localhost:8000/health retorna `{"status": "healthy"}`

### Flutter

- [ ] `flutter doctor` sin errores críticos
- [ ] Emulador o dispositivo disponible
- [ ] Google Maps API Key configurada
- [ ] `flutter run` inicia la app

---

## Solución de Problemas

### Docker no inicia

- Verifica que la virtualización esté habilitada en BIOS
- Reinicia Docker Desktop
- Reinicia tu computadora

### Flutter doctor muestra errores

```bash
# Aceptar licencias de Android
flutter doctor --android-licenses

# Actualizar Flutter
flutter upgrade
```

### La app no conecta al backend

- Verifica que el backend esté corriendo: `docker-compose ps`
- En emulador Android, usa `10.0.2.2` en lugar de `localhost`
- Verifica que el firewall no bloquee el puerto 8000

### Google Maps no carga

- Verifica que la API Key sea correcta
- Verifica que "Maps SDK for Android" esté habilitado
- Revisa los logs: `flutter run --verbose`

---

## Comandos Útiles

### Backend

```bash
# Iniciar
docker-compose up -d

# Detener
docker-compose down

# Ver logs
docker-compose logs -f backend

# Reiniciar
docker-compose restart backend

# Reconstruir
docker-compose up -d --build
```

### Flutter

```bash
# Limpiar y reinstalar
flutter clean
flutter pub get

# Ejecutar en modo release
flutter run --release

# Compilar APK
flutter build apk
```
