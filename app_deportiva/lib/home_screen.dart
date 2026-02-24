import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:deportivo_app/session_state.dart';
import 'package:deportivo_app/app_theme.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Deportivo'),
        actions: [
          IconButton(
            tooltip: 'Cerrar sesión',
            onPressed: () async {
              await ref.read(sessionProvider.notifier).logout();
              if (context.mounted) context.go('/login');
            },
            icon: const Icon(Icons.logout),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Icon(Icons.verified_user,
                        color: AppTheme.neonGreen),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Sesión: ${session.user?.email ?? ''}\nRol: ${session.isAdmin ? 'Administrador' : 'Usuario'}',
                        style: const TextStyle(height: 1.2),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'Módulos',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _Tile(
                  icon: Icons.event,
                  title: 'Roles',
                  subtitle: 'Partidos por fecha/campo',
                  onTap: () {},
                ),
                _Tile(
                  icon: Icons.table_chart,
                  title: 'Tabla general',
                  subtitle: 'Puntos y estadísticas',
                  onTap: () {},
                ),
                _Tile(
                  icon: Icons.sports_soccer,
                  title: 'Goleo',
                  subtitle: 'Tabla de goleadores',
                  onTap: () {},
                ),
                _Tile(
                  icon: Icons.gavel,
                  title: 'Sanciones',
                  subtitle: 'Jugadores/equipos',
                  onTap: () {},
                ),
                if (session.isAdmin)
                  _Tile(
                    icon: Icons.admin_panel_settings,
                    title: 'Panel Admin',
                    subtitle: 'CRUD completo',
                    onTap: () => context.go('/admin'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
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
      width: 240,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(icon, color: AppTheme.neonGreen),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title,
                          style: const TextStyle(fontWeight: FontWeight.w800)),
                      const SizedBox(height: 2),
                      Text(subtitle,
                          style: const TextStyle(
                              color: Colors.white60, fontSize: 12)),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
