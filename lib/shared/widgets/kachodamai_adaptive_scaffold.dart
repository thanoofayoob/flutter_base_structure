import 'package:flutter/material.dart';
import 'package:flutter_adaptive_scaffold/flutter_adaptive_scaffold.dart';

class KachodamAIAdaptiveScaffold extends StatelessWidget {
  final List<NavigationDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final Widget body;

  const KachodamAIAdaptiveScaffold({
    super.key,
    required this.destinations,
    required this.selectedIndex,
    required this.onDestinationSelected,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    // We wrap in a SafeArea to ensure notches/gesture bars are respected globally
    return SafeArea(
      child: AdaptiveScaffold(
        useDrawer:
            false, // Standard behavior: BottomNav on Mobile, Rail on Tablet/Web
        selectedIndex: selectedIndex,
        onSelectedIndexChange: onDestinationSelected,
        destinations: destinations,
        body: (_) => body,
      ),
    );
  }
}
