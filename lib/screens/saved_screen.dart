import 'package:material_ui/material_ui.dart';
import '../models/destination.dart';
import '../theme/app_theme.dart';
import '../widgets/destination_card.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({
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
  Widget build(BuildContext context) {
    final saved =
        destinations.where((d) => savedIds.contains(d.id)).toList();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Saved',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(height: 4),
            Text(
              saved.isEmpty
                  ? 'Tap the heart on any destination to save it here.'
                  : '${saved.length} ${saved.length == 1 ? 'place' : 'places'} saved',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            Expanded(
              child: saved.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(
                              color: AppTheme.coral.withValues(alpha: 0.1),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.favorite_border_rounded,
                              size: 30,
                              color: AppTheme.coral,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            'Nothing saved yet',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Browse places and save your favorites.',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.only(bottom: 24),
                      itemCount: saved.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 16),
                      itemBuilder: (context, index) {
                        final dest = saved[index];
                        return DestinationCard(
                          destination: dest,
                          isSaved: true,
                          heroPrefix: 'saved',
                          onTap: () => onOpenDetail(dest, 'saved'),
                          onToggleSave: () => onToggleSave(dest.id),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
