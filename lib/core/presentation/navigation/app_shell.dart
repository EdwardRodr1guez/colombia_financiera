import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:colombia_financiera/core/presentation/theme/app_theme.dart';
import 'package:colombia_financiera/core/presentation/widgets/responsive_layout.dart';
import 'package:colombia_financiera/features/funds/presentation/screens/funds_screen.dart';
import 'package:colombia_financiera/features/funds/presentation/screens/my_subscriptions_screen.dart';
import 'package:colombia_financiera/features/funds/presentation/screens/transactions_screen.dart';

/// Shell responsivo de la aplicación.
///
/// - Mobile: BottomNavigationBar
/// - Tablet/Desktop: NavigationRail lateral
///
/// Usa [StatefulShellRoute] de GoRouter para mantener estado entre tabs.
class AppShell extends StatefulWidget {
  final StatefulNavigationShell navigationShell;

  const AppShell({super.key, required this.navigationShell});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobile: (context, constraints) => _MobileShell(navigationShell: widget.navigationShell),
      tablet: (context, constraints) => _DesktopShell(
        navigationShell: widget.navigationShell,
        extended: false,
      ),
      desktop: (context, constraints) => _DesktopShell(
        navigationShell: widget.navigationShell,
        extended: true,
      ),
    );
  }
}

/// Layout móvil con BottomNavigationBar.
class _MobileShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const _MobileShell({required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BTG Pactual'),
        leading: Padding(
          padding: const EdgeInsets.all(AppTheme.spacingSm),
          child: Icon(Icons.account_balance, color: Colors.white),
        ),
      ),
      body: navigationShell,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: navigationShell.currentIndex,
        onTap: (index) => navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
        ),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            activeIcon: Icon(Icons.dashboard),
            label: 'Fondos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.folder_outlined),
            activeIcon: Icon(Icons.folder),
            label: 'Mis fondos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_outlined),
            activeIcon: Icon(Icons.receipt_long),
            label: 'Historial',
          ),
        ],
      ),
    );
  }
}

/// Layout desktop/tablet con NavigationRail.
class _DesktopShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  final bool extended;

  const _DesktopShell({
    required this.navigationShell,
    required this.extended,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            extended: extended,
            selectedIndex: navigationShell.currentIndex,
            onDestinationSelected: (index) => navigationShell.goBranch(
              index,
              initialLocation: index == navigationShell.currentIndex,
            ),
            leading: Padding(
              padding: const EdgeInsets.symmetric(vertical: AppTheme.spacingLg),
              child: Column(
                children: [
                  const Icon(
                    Icons.account_balance,
                    color: Colors.white,
                    size: 32,
                  ),
                  if (extended) ...[
                    const SizedBox(height: AppTheme.spacingSm),
                    const Text(
                      'BTG Pactual',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      'Gestión de Fondos',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.7),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.dashboard_outlined),
                selectedIcon: Icon(Icons.dashboard),
                label: Text('Fondos'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.folder_outlined),
                selectedIcon: Icon(Icons.folder),
                label: Text('Mis fondos'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.receipt_long_outlined),
                selectedIcon: Icon(Icons.receipt_long),
                label: Text('Historial'),
              ),
            ],
          ),
          const VerticalDivider(width: 1),
          // Contenido principal
          Expanded(
            child: Column(
              children: [
                // Toolbar superior en desktop
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppTheme.spacingLg,
                    vertical: AppTheme.spacingMd,
                  ),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    border: Border(
                      bottom: BorderSide(color: AppTheme.dividerColor),
                    ),
                  ),
                  child: Row(
                    children: [
                      Text(
                        _getTitle(navigationShell.currentIndex),
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ],
                  ),
                ),
                Expanded(child: navigationShell),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getTitle(int index) => switch (index) {
    0 => 'Fondos disponibles',
    1 => 'Mis fondos',
    2 => 'Historial de transacciones',
    _ => '',
  };
}

// ── Definición de rutas con GoRouter ──────────────────────────

final appRouter = GoRouter(
  initialLocation: '/funds',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          AppShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/funds',
              builder: (context, state) => const FundsScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/subscriptions',
              builder: (context, state) => const MySubscriptionsScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/transactions',
              builder: (context, state) => const TransactionsScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);
