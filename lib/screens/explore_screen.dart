import 'package:material_ui/material_ui.dart';
import '../models/destination.dart';
import '../theme/app_theme.dart';
import '../widgets/category_pill_bar.dart';
import '../widgets/destination_card.dart';
import '../widgets/featured_carousel.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({
    super.key,
    required this.destinations,
    required this.savedIds,
    required this.onToggleSave,
    required this.onOpenDetail,
  });

  final List<Destination> destinations;
  final Set<String> savedIds;
  final ValueChanged<String> onToggleSave;
  final void Function(Destination destination, String heroPrefix) onOpenDetail;

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();
  TripCategory _selectedCategory = TripCategory.all;
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Destination> get _filtered {
    final q = _query.trim().toLowerCase();
    return widget.destinations.where((d) {
      final matchesCategory =
          _selectedCategory == TripCategory.all || d.category == _selectedCategory;
      final matchesQuery = q.isEmpty ||
          d.name.toLowerCase().contains(q) ||
          d.country.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  List<Destination> get _featured {
    return widget.destinations.where((d) => d.isFeatured).toList();
  }

  @override
  Widget build(BuildContext context) {
    final results = _filtered;
    final showFeatured =
        _query.trim().isEmpty && _selectedCategory == TripCategory.all;

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Roam',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.coral,
                      letterSpacing: 0.6,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Discover places',
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              child: TextField(
                controller: _searchController,
                onChanged: (value) => setState(() => _query = value),
                decoration: InputDecoration(
                  hintText: 'Search cities or countries...',
                  hintStyle: const TextStyle(
                    color: AppTheme.inkMuted,
                    fontSize: 14,
                  ),
                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    color: AppTheme.inkMuted,
                  ),
                  suffixIcon: _query.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.close_rounded, size: 18),
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _query = '');
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: AppTheme.surface,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: AppTheme.border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: AppTheme.border),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: AppTheme.ink, width: 1.4),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: CategoryPillBar(
              selected: _selectedCategory,
              onSelected: (cat) => setState(() => _selectedCategory = cat),
            ),
          ),
          if (showFeatured) ...[
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 12),
                child: Text(
                  'Featured escapes',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: FeaturedCarousel(
                destinations: _featured,
                onSelect: (d) => widget.onOpenDetail(d, 'featured'),
              ),
            ),
          ],
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    showFeatured ? 'Popular places' : 'Results',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Text(
                    '${results.length} places',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
          if (results.isEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 36),
                child: Column(
                  children: [
                    const Icon(
                      Icons.travel_explore_rounded,
                      size: 44,
                      color: AppTheme.inkMuted,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'No destinations found',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Try clearing your search or switching categories.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
              sliver: SliverList.separated(
                itemCount: results.length,
                separatorBuilder: (_, _) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final dest = results[index];
                  return DestinationCard(
                    destination: dest,
                    isSaved: widget.savedIds.contains(dest.id),
                    onTap: () => widget.onOpenDetail(dest, 'card'),
                    onToggleSave: () => widget.onToggleSave(dest.id),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
