import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';

class TvSidebarScaffold extends StatefulWidget {
  final Widget child;

  const TvSidebarScaffold({super.key, required this.child});

  @override
  State<TvSidebarScaffold> createState() => _TvSidebarScaffoldState();
}

class _TvSidebarScaffoldState extends State<TvSidebarScaffold> {
  bool _expanded = false;

  int _selectedIndex(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    if (location.startsWith('/home')) return 0;
    if (location.startsWith('/favorites')) return 1;
    if (location.startsWith('/epg')) return 2;
    if (location.startsWith('/settings')) return 3;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final index = _selectedIndex(context);

    return Scaffold(
      body: Row(
        children: [
          Focus(
            onFocusChange: (focused) {
              setState(() => _expanded = focused);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: _expanded ? 200 : 64,
              color: AppColors.surfaceDark,
              child: Column(
                children: [
                  const SizedBox(height: 24),
                  if (_expanded)
                    const Padding(
                      padding: EdgeInsets.all(16),
                      child: Text(
                        'IsanfTV',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                    )
                  else
                    const Padding(
                      padding: EdgeInsets.all(16),
                      child: Icon(
                        Icons.live_tv,
                        color: AppColors.primary,
                        size: 28,
                      ),
                    ),
                  const Divider(color: AppColors.dividerDark),
                  _NavItem(
                    icon: Icons.live_tv,
                    label: 'Channels',
                    expanded: _expanded,
                    selected: index == 0,
                    onTap: () => context.go('/home'),
                  ),
                  _NavItem(
                    icon: Icons.favorite,
                    label: 'Favorites',
                    expanded: _expanded,
                    selected: index == 1,
                    onTap: () => context.go('/favorites'),
                  ),
                  _NavItem(
                    icon: Icons.calendar_month,
                    label: 'Guide',
                    expanded: _expanded,
                    selected: index == 2,
                    onTap: () => context.go('/epg'),
                  ),
                  const Spacer(),
                  _NavItem(
                    icon: Icons.settings,
                    label: 'Settings',
                    expanded: _expanded,
                    selected: index == 3,
                    onTap: () => context.go('/settings'),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
          const VerticalDivider(width: 1, color: AppColors.dividerDark),
          Expanded(child: widget.child),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool expanded;
  final bool selected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.expanded,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        color: selected ? AppColors.primary.withOpacity(0.15) : null,
        child: Row(
          children: [
            Icon(
              icon,
              color: selected ? AppColors.primary : AppColors.textSecondary,
              size: 24,
            ),
            if (expanded) ...[
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    color:
                        selected ? AppColors.primary : AppColors.textSecondary,
                    fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
