import 'package:material_ui/material_ui.dart';
import '../data/mock_destinations.dart';
import '../models/destination.dart';
import '../theme/app_theme.dart';
import 'destination_detail_screen.dart';
import 'explore_screen.dart';
import 'saved_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _tabIndex = 0;
  final Set<String> _savedIds = {'kyoto', 'amalfi'};

  void _toggleSave(String id) {
    setState(() {
      if (!_savedIds.remove(id)) {
        _savedIds.add(id);
      }
    });
  }

  void _openDetail(Destination destination, String heroPrefix) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DestinationDetailScreen(
          destination: destination,
          heroPrefix: heroPrefix,
          isSaved: _savedIds.contains(destination.id),
          onToggleSave: () => _toggleSave(destination.id),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _tabIndex,
        children: [
          ExploreScreen(
            destinations: mockDestinations,
            savedIds: _savedIds,
            onToggleSave: _toggleSave,
            onOpenDetail: _openDetail,
          ),
          SavedScreen(
            destinations: mockDestinations,
            savedIds: _savedIds,
            onToggleSave: _toggleSave,
            onOpenDetail: _openDetail,
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppTheme.surface,
          border: Border(top: BorderSide(color: AppTheme.border)),
        ),
        child: NavigationBar(
          selectedIndex: _tabIndex,
          onDestinationSelected: (i) => setState(() => _tabIndex = i),
          backgroundColor: AppTheme.surface,
          indicatorColor: AppTheme.coral.withValues(alpha: 0.14),
          destinations: [
            const NavigationDestination(
              icon: Icon(Icons.explore_outlined),
              selectedIcon: Icon(Icons.explore_rounded, color: AppTheme.coral),
              label: 'Explore',
            ),
            NavigationDestination(
              icon: Badge(
                isLabelVisible: _savedIds.isNotEmpty,
                label: Text('${_savedIds.length}'),
                backgroundColor: AppTheme.coral,
                child: const Icon(Icons.favorite_border_rounded),
              ),
              selectedIcon: const Icon(
                Icons.favorite_rounded,
                color: AppTheme.coral,
              ),
              label: 'Saved',
            ),
          ],
        ),
      ),
    );
  }
}
