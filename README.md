# Reporte de Campo: gestión de permisos

Aplicación de ejemplo en Flutter para mostrar cómo solicitar permisos móviles
solo cuando una acción los necesita, explicar su propósito y ofrecer una
alternativa cuando el usuario los rechaza.

## Permisos incluidos

| Permiso | Uso en la aplicación | Alternativa |
|---|---|---|
| Cámara | Escaneo de códigos QR | Ingreso manual del folio |
| Ubicación | Geolocalización del reporte | Selección manual en mapa |
| Micrófono | Dictado de observaciones | Entrada por teclado |
| Internet | Sincronización | Modo local |

La aplicación presenta el flujo educativo y de solicitud de permisos; las
integraciones de escaneo QR, mapas, dictado y sincronización se proponen como
funciones futuras.

## Requisitos

- Flutter con Dart SDK 3.3 o posterior.
- Android Studio o un dispositivo/emulador Android.

## Ejecutar

```bash
flutter pub get
flutter run
```

Para ejecutar las pruebas:

```bash
flutter test
```

## Estructura

- `lib/`: aplicación, catálogo de permisos, pantallas y widgets.
- `config/`: fragmentos de configuración de permisos para Android e iOS y una
  configuración de ejemplo para CocoaPods.
- `docs/matriz_permisos.md`: matriz funcional y flujos de prueba.

El proyecto incluye configuración nativa de Android. Los archivos de `config/`
son fragmentos de referencia; para habilitar permisos en una plataforma, integra
las claves correspondientes en la configuración nativa de esa plataforma.
