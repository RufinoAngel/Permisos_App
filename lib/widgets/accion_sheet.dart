import 'package:flutter/material.dart';

import '../models/permiso_info.dart';
import '../theme/app_colors.dart';

/// Hoja inferior: acción habilitada (permiso concedido) o alternativa manual.
class AccionSheet extends StatefulWidget {
  final PermisoInfo info;
  final bool concedido;
  const AccionSheet({super.key, required this.info, required this.concedido});

  @override
  State<AccionSheet> createState() => _AccionSheetState();
}

class _AccionSheetState extends State<AccionSheet> {
  final _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.info;
    final usaCampo = !widget.concedido && p.campoManual.isNotEmpty;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        24,
        20,
        24,
        24 + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.mist,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Icon(
                widget.concedido ? Icons.check_circle_rounded : p.icono,
                color: AppColors.emerald,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  widget.concedido ? '${p.nombre} listo' : p.alternativa,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (widget.concedido)
            Text(
              'El permiso está activo. Aquí conectas la función real: '
              '${p.funcion.toLowerCase()}.',
              style: const TextStyle(color: AppColors.muted, height: 1.4),
            )
          else if (usaCampo) ...[
            const Text(
              'La app sigue funcionando sin este permiso.',
              style: TextStyle(color: AppColors.muted, height: 1.4),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _ctrl,
              maxLines: p.id == Recurso.microfono ? 3 : 1,
              decoration: InputDecoration(
                labelText: p.campoManual,
                filled: true,
                fillColor: AppColors.bg,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ] else
            const Text(
              'Los datos se guardan en el dispositivo y se sincronizan '
              'cuando haya conexión.',
              style: TextStyle(color: AppColors.muted, height: 1.4),
            ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () => Navigator.pop(context),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.emerald,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(usaCampo ? 'Guardar' : 'Listo'),
            ),
          ),
        ],
      ),
    );
  }
}
