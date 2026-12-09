# Matriz de permisos (Entregable 1)

| Permiso | Tipo | Justificación funcional | Plan ante rechazo |
|---|---|---|---|
| CAMERA | Peligroso | Escaneo de códigos QR | Ingreso manual de folio |
| FINE_LOCATION | Peligroso | Geolocalización de reporte | Selección manual en mapa |
| RECORD_AUDIO | Peligroso | Dictado de observaciones | Entrada por teclado |
| INTERNET | Normal | Sincronización con API Cloud | Modo Offline-First local |

## Anti-patrones evitados

- **Sin avalancha:** ningún permiso se pide al abrir la app; solo al tocar la acción.
- **Sin bucle:** tras una denegación no se vuelve a pedir automáticamente.
- **Sin permisos huérfanos:** solo se declaran los 5 usados.
- **Sin crash:** el estado se relee al volver de Ajustes (`didChangeAppLifecycleState`).

## Pruebas (Entregable 3: capturas)

1. **Flujo aprobado:** "Escanear QR" → Continuar → Permitir.
2. **Flujo rechazado:** repetir y elegir "No permitir" → aparece "Alternativa".
3. **Ajustes:** Android: rechazar dos veces; iOS: una vez. Aparece el SnackBar con "Ajustes".
