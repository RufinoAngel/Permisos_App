import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

import '../models/permiso_info.dart';
import '../theme/app_colors.dart';

class PermisoCard extends StatelessWidget {
  final PermisoInfo info;
  final PermissionStatus? status;
  final VoidCallback onPrincipal;
  final VoidCallback onAlternativa;

  const PermisoCard({
    super.key,
    required this.info,
    required this.status,
    required this.onPrincipal,
    required this.onAlternativa,
  });

  ({String texto, Color color}) get _estado {
    if (info.permiso == null) {
      return (texto: 'Automático', color: AppColors.emerald);
    }
    final s = status;
    if (s == null) return (texto: 'Sin solicitar', color: AppColors.muted);
    if (s.isGranted) return (texto: 'Concedido', color: AppColors.emerald);
    if (s.isPermanentlyDenied) return (texto: 'Bloqueado', color: AppColors.warn);
    if (s.isRestricted || s.isLimited) {
      return (texto: 'Restringido', color: AppColors.warn);
    }
    return (texto: 'Sin conceder', color: AppColors.muted);
  }

  @override
  Widget build(BuildContext context) {
    final e = _estado;
    final concedido = info.permiso == null || (status?.isGranted ?? false);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.mist, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: AppColors.forest.withAlpha(18),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.emerald, AppColors.forest],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(info.icono, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      info.nombre,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${info.codigo} · ${info.peligroso ? 'Peligroso' : 'Normal'}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: e.color.withAlpha(28),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  e.texto,
                  style: TextStyle(
                    color: e.color,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _Linea(titulo: 'Para qué', texto: info.funcion),
          const SizedBox(height: 6),
          _Linea(titulo: 'Si lo rechazas', texto: info.alternativa),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: FilledButton(
                  onPressed: onPrincipal,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.emerald,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(info.accionLabel),
                ),
              ),
              if (!concedido) ...[
                const SizedBox(width: 10),
                OutlinedButton(
                  onPressed: onAlternativa,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.forest,
                    side: const BorderSide(color: AppColors.emerald),
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 18,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text('Alternativa'),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _Linea extends StatelessWidget {
  final String titulo;
  final String texto;
  const _Linea({required this.titulo, required this.texto});

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: '$titulo: ',
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: AppColors.ink,
            ),
          ),
          TextSpan(text: texto, style: const TextStyle(color: AppColors.muted)),
        ],
      ),
      style: const TextStyle(fontSize: 14, height: 1.35),
    );
  }
}
