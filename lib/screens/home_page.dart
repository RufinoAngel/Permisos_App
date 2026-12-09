import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

import '../models/permiso_info.dart';
import '../theme/app_colors.dart';
import '../widgets/accion_sheet.dart';
import '../widgets/encabezado.dart';
import '../widgets/permiso_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with WidgetsBindingObserver {
  final Map<Recurso, PermissionStatus> _estados = {};
  bool _cargandoEstados = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _refrescar();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Al volver desde Ajustes se vuelve a leer el estado (revocación externa).
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _refrescar();
  }

  Future<void> _refrescar() async {
    for (final p in catalogo) {
      if (p.permiso != null) _estados[p.id] = await p.permiso!.status;
    }
    if (mounted) {
      setState(() => _cargandoEstados = false);
    }
  }

  bool _concedido(PermisoInfo p) =>
      p.permiso != null && (_estados[p.id]?.isGranted ?? false);

  int get _activos => _cargandoEstados
      ? 0
      : catalogo.where((p) => p.permiso != null).where(_concedido).length;

  int get _totalSolicitable =>
      catalogo.where((p) => p.permiso != null).length;

  // ── Flujo: verificar → diálogo educativo → request → manejar respuesta ──

  Future<void> _gestionar(PermisoInfo p) async {
    if (p.permiso == null) {
      _abrirAccion(p, concedido: true);
      return;
    }

    // 1. Verificar estado
    final status = await p.permiso!.status;
    if (!mounted) return;
    setState(() => _estados[p.id] = status);

    if (status.isGranted) {
      _abrirAccion(p, concedido: true);
      return;
    }
    // Bloqueado: no insistir, guiar a Ajustes
    if (status.isPermanentlyDenied || status.isRestricted) {
      _mostrarBloqueo(p);
      return;
    }

    // 2-3. Diálogo educativo (explica el valor antes del prompt del sistema)
    final continuar = await _dialogoEducativo(p);
    if (continuar != true || !mounted) {
      _snack('Sin problema, puedes usar la alternativa: ${p.alternativa}.');
      return;
    }

    // 4. Prompt del sistema
    final res = await p.permiso!.request();
    if (!mounted) return;
    setState(() => _estados[p.id] = res);

    // 5. Manejar respuesta
    if (res.isGranted) {
      _abrirAccion(p, concedido: true);
    } else if (res.isPermanentlyDenied) {
      _mostrarBloqueo(p);
    } else {
      _snack(
        'Permiso denegado. Puedes reintentar más tarde.',
        label: 'Alternativa',
        onPressed: () => _abrirAccion(p, concedido: false),
      );
    }
  }

  Future<bool?> _dialogoEducativo(PermisoInfo p) {
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        icon: Container(
          width: 56,
          height: 56,
          decoration: const BoxDecoration(
            color: AppColors.mist,
            shape: BoxShape.circle,
          ),
          child: Icon(p.icono, color: AppColors.emerald, size: 28),
        ),
        title: Text(p.dialogoTitulo, textAlign: TextAlign.center),
        content: Text(
          p.dialogoTexto,
          textAlign: TextAlign.center,
          style: const TextStyle(color: AppColors.muted, height: 1.4),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Ahora no'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Continuar'),
          ),
        ],
      ),
    );
  }

  void _mostrarBloqueo(PermisoInfo p) {
    _snack(
      'Permiso de ${p.nombre.toLowerCase()} bloqueado. Habilítalo en Ajustes.',
      label: 'Ajustes',
      onPressed: openAppSettings,
    );
  }

  void _snack(String msg, {String? label, VoidCallback? onPressed}) {
    final m = ScaffoldMessenger.of(context);
    m.hideCurrentSnackBar();
    m.showSnackBar(
      SnackBar(
        content: Text(msg),
        action: label == null
            ? null
            : SnackBarAction(label: label, onPressed: onPressed ?? () {}),
      ),
    );
  }

  void _abrirAccion(PermisoInfo p, {required bool concedido}) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => AccionSheet(info: p, concedido: concedido),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Encabezado(activos: _activos, total: _totalSolicitable),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
            sliver: SliverList.separated(
              itemCount: catalogo.length,
              separatorBuilder: (_, __) => const SizedBox(height: 14),
              itemBuilder: (_, i) {
                final p = catalogo[i];
                return PermisoCard(
                  info: p,
                  status: _estados[p.id],
                  onPrincipal: () => _gestionar(p),
                  onAlternativa: () => _abrirAccion(p, concedido: false),
                );
              },
            ),
          ),
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(28, 12, 28, 36),
              child: Text(
                'Solo pedimos un permiso cuando lo necesitas. '
                'Puedes cambiarlo cuando quieras desde Ajustes.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.muted, height: 1.4),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
