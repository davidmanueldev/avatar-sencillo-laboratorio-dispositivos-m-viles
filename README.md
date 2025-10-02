# Aplicación Flutter - Avatar y Formularios

## NOTA: Por problemas de la plataforma (adjunto captura) no puedo subir el proyecto comprimido en ningún formato (.zip, .rar, .7z, .tar.gz, etc). Asi que lo subí a GitHub y dejo el enlace aquí.

![alt text](image.png)

## Enlace al repositorio de GitHub: Descargue el .zip desde allí.

![alt text](image-1.png)

[Esto es el repositorio de GitHub https://github.com/davidmanueldev/avatar-sencillo-laboratorio-dispositivos-m-viles](https://github.com/davidmanueldev/avatar-sencillo-laboratorio-dispositivos-m-viles)


## Capturas de Pantalla

![alt text](1.jpg)
![alt text](2.jpg)
![alt text](3.jpg)
![alt text](4.jpg)
![alt text](5.jpg)

Aplicación Flutter simple con funcionalidad de avatar y formularios con validación.

## Características Implementadas

### 1. Avatar - Subir y Guardar Imagen
- Permite al usuario subir una imagen de perfil
- Opciones para seleccionar desde galería o tomar foto con cámara
- **Guardado automático de la imagen en el dispositivo**
- **Carga automática de la imagen guardada al abrir la app**
- Visualización en formato circular con diseño profesional
- Funcionalidad para eliminar la imagen guardada
- Validación y manejo de errores

### 2. Formularios
- Formulario completo de registro con validación
- Campos validados:
  - Nombre y Apellido
  - Email (con validación de formato)
  - Teléfono (mínimo 10 dígitos)
  - Edad (rango 18-120 años)
  - Género (dropdown)
  - Dirección (campo de texto multilínea)
  - Checkbox de términos y condiciones
- Estilos centralizados aplicados
- Funcionalidad de limpiar y enviar formulario

### Estilos Centralizados
**Ubicación:** `lib/styles/input_styles.dart`

Clase `AppInputStyles` que centraliza:
- Colores del tema de la aplicación
- Estilos de `InputDecoration` para campos de texto
- Estilos de botones (`ElevatedButton`)
- Tema general de la aplicación

**Beneficios:**
- Consistencia visual en toda la aplicación
- Fácil mantenimiento y actualización de estilos
- Código más limpio y reutilizable

## Estructura del Proyecto

```
lib/
├── main.dart                  # Punto de entrada y navegación
├── styles/
│   └── input_styles.dart     # Estilos centralizados
└── screens/
    ├── avatar_screen.dart    # Pantalla de avatar con guardado
    └── form_screen.dart      # Pantalla de formularios
```

## Dependencias

```yaml
dependencies:
  flutter:
    sdk: flutter
  image_picker: ^1.0.7        # Para subir imágenes
  path_provider: ^2.1.2       # Para guardar imágenes en el dispositivo
```

## Instalación

1. Clonar el repositorio
2. Ejecutar `flutter pub get`
3. Ejecutar `flutter run`

## Uso

### Permisos necesarios (Android)

Ya configurados en `android/app/src/main/AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.CAMERA"/>
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"/>
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE"/>
<uses-permission android:name="android.permission.READ_MEDIA_IMAGES"/>
```

### Permisos necesarios (iOS)

Ya configurados en `ios/Runner/Info.plist`:
```xml
<key>NSCameraUsageDescription</key>
<string>Necesitamos acceso a la cámara para tomar fotos del avatar</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>Necesitamos acceso a la galería para seleccionar fotos</string>
```

## Navegación

La aplicación cuenta con una pantalla principal que presenta un menú con dos funcionalidades:

1. **Avatar** - Subir, guardar y cargar imagen de perfil automáticamente
2. **Formularios** - Registro con validación completa

## Características Técnicas

### Almacenamiento
- **Persistencia de imagen**: La imagen del avatar se guarda automáticamente en el almacenamiento del dispositivo
- **Carga automática**: Al abrir la app, se carga la imagen guardada anteriormente
- **Eliminación**: Opción para eliminar la imagen guardada

### Diseño
- Material Design 3
- Colores personalizados del tema
- Interfaz responsiva
- Animaciones suaves
- Feedback visual para todas las acciones

### Validaciones
- Validación de formularios en tiempo real
- Mensajes de error descriptivos
- Feedback visual para estados de carga

## Licencia

Este proyecto es de uso académico y educativo.
