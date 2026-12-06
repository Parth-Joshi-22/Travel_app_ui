import 'package:material_ui/material_ui.dart';
import '../models/destination.dart';

class PlaceArtwork extends StatelessWidget {
  const PlaceArtwork({
    super.key,
    required this.destination,
    this.borderRadius = BorderRadius.zero,
  });

  final Destination destination;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    final fallback = DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: destination.gradient,
        ),
      ),
    );

    return ClipRRect(
      borderRadius: borderRadius,
      child: Stack(
        fit: StackFit.expand,
        children: [
          fallback,
          Image.network(
            destination.imageUrl,
            fit: BoxFit.cover,
            frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
              if (wasSynchronouslyLoaded) return child;
              return AnimatedOpacity(
                opacity: frame == null ? 0 : 1,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOut,
                child: child,
              );
            },
            errorBuilder: (_, _, _) => fallback,
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Color(0x26000000),
                  Color(0xA6000000),
                ],
                stops: [0.35, 0.65, 1.0],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
