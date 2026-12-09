import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

enum Recurso { camara, ubicacion, microfono, internet }

class PermisoInfo {
  final Recurso id;
  final String nombre;
  final String codigo; // nombre técnico en Manifest
  final bool peligroso;
  final Permission? permiso; // null = permiso normal (sin runtime)
  final IconData icono;
  final String funcion; // justificación funcional
  final String alternativa; // plan ante rechazo
  final String dialogoTitulo;
  final String dialogoTexto;
  final String accionLabel;
  final String campoManual;

  const PermisoInfo({
    required this.id,
    required this.nombre,
    required this.codigo,
    required this.peligroso,
    required this.permiso,
    required this.icono,
    required this.funcion,
    required this.alternativa,
    required this.dialogoTitulo,
    required this.dialogoTexto,
    required this.accionLabel,
    required this.campoManual,
  });
}

/// Matriz de permisos (justificación + plan ante rechazo)
const List<PermisoInfo> catalogo = [
  PermisoInfo(
    id: Recurso.camara,
    nombre: 'Cámara',
    codigo: 'CAMERA',
    peligroso: true,
    permiso: Permission.camera,
    icono: Icons.qr_code_scanner_rounded,
    funcion: 'Escaneo de códigos QR',
    alternativa: 'Ingreso manual de folio',
    dialogoTitulo: 'Acceso a cámara requerido',
    dialogoTexto:
        'Necesitamos la cámara solo para escanear el código QR de tu reporte. '
        'No guardamos fotos ni video.',
    accionLabel: 'Escanear QR',
    campoManual: 'Folio del reporte',
  ),
  PermisoInfo(
    id: Recurso.ubicacion,
    nombre: 'Ubicación precisa',
    codigo: 'FINE_LOCATION',
    peligroso: true,
    permiso: Permission.location,
    icono: Icons.my_location_rounded,
    funcion: 'Geolocalización del reporte',
    alternativa: 'Selección manual en mapa',
    dialogoTitulo: 'Ubicación para tu reporte',
    dialogoTexto:
        'Usamos tu ubicación una sola vez para marcar dónde ocurrió el reporte. '
        'No la compartimos ni la seguimos en segundo plano.',
    accionLabel: 'Obtener ubicación',
    campoManual: 'Dirección o coordenadas',
  ),
  PermisoInfo(
    id: Recurso.microfono,
    nombre: 'Micrófono',
    codigo: 'RECORD_AUDIO',
    peligroso: true,
    permiso: Permission.microphone,
    icono: Icons.mic_rounded,
    funcion: 'Dictado de observaciones',
    alternativa: 'Entrada por teclado',
    dialogoTitulo: 'Micrófono para dictar',
    dialogoTexto:
        'El micrófono se activa únicamente mientras dictas una observación. '
        'Si prefieres, puedes escribirla.',
    accionLabel: 'Dictar nota',
    campoManual: 'Observación',
  ),
  PermisoInfo(
    id: Recurso.internet,
    nombre: 'Internet',
    codigo: 'INTERNET',
    peligroso: false,
    permiso: null,
    icono: Icons.cloud_sync_rounded,
    funcion: 'Sincronización con API Cloud',
    alternativa: 'Modo Offline-First local',
    dialogoTitulo: '',
    dialogoTexto: '',
    accionLabel: 'Sincronizar',
    campoManual: '',
  ),
];
