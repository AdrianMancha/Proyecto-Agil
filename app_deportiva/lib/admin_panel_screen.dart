import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:deportivo_app/session_state.dart';
import 'package:deportivo_app/app_theme.dart';

class AdminPanelScreen extends ConsumerWidget {
  const AdminPanelScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Panel Administrador'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Icon(Icons.security, size: 48, color: AppTheme.neonGreen),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Modo Administrador',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            session.user?.email ?? 'Sin sesión',
                            style: const TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Gestión de Datos',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                _AdminTile(
                  icon: Icons.people,
                  title: 'Usuarios',
                  subtitle: 'Gestionar acceso',
                  onTap: () => _navTo(context, '/admin/users'),
                ),
                _AdminTile(
                  icon: Icons.groups,
                  title: 'Equipos',
                  subtitle: 'Altas y bajas',
                  onTap: () => _navTo(context, '/admin/teams'),
                ),
                _AdminTile(
                  icon: Icons.person,
                  title: 'Jugadores',
                  subtitle: 'Plantillas',
                  onTap: () => _navTo(context, '/admin/players'),
                ),
                _AdminTile(
                  icon: Icons.stadium,
                  title: 'Campos',
                  subtitle: 'Sedes',
                  onTap: () => _navTo(context, '/admin/fields'),
                ),
                _AdminTile(
                  icon: Icons.sports_soccer,
                  title: 'Partidos',
                  subtitle: 'Programación',
                  onTap: () => _navTo(context, '/admin/matches'),
                ),
                _AdminTile(
                  icon: Icons.gavel,
                  title: 'Sanciones',
                  subtitle: 'Disciplinario',
                  onTap: () => _navTo(context, '/admin/sanctions'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _navTo(BuildContext context, String route) {
    // TODO: Implementar rutas en AppRouter
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Ruta $route pendiente de implementar'),
        duration: const Duration(seconds: 1),
      ),
    );
    // context.go(route);
  }
}

class _AdminTile extends StatelessWidget {
  const _AdminTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      height: 140,
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 32, color: AppTheme.neonGreen),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.white54, fontSize: 12),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
