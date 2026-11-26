
import 'package:flutter/material.dart';
import '../models/aquarium_model.dart';
import '../screens/aquarium/aquarium_details_screen.dart';
import '../theme/app_theme.dart';
import 'aquarium/aquarium_image_view.dart';

/// Reusable aquarium card displayed on the Dashboard.
class AquariumCard extends StatelessWidget {
  final AquariumModel aquarium;

  const AquariumCard({
    super.key,
    required this.aquarium,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AquariumDetailsScreen(aquarium: aquarium),
          ),
        );
      },
      child: Container(
        width: double.infinity,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AquaColors.card,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: AquaColors.border,
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.18),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Aquarium image banner
            _buildAquariumBanner(),

            // Aquarium information
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildCardHeader(),

                  const SizedBox(height: 16),

                  Divider(
                    color: AquaColors.border,
                    height: 1,
                    thickness: 1,
                  ),

                  const SizedBox(height: 14),

                  // Volume
                  _buildDetailRow(
                    icon: Icons.water_outlined,
                    label: 'Volume',
                    value:
                        '${aquarium.volumeLitres.toStringAsFixed(1)} L',
                  ),

                  const SizedBox(height: 12),

                  // Dimensions
                  _buildDetailRow(
                    icon: Icons.straighten,
                    label: 'Dimensions',
                    value:
                        '${aquarium.length} × ${aquarium.width} × ${aquarium.height} ${aquarium.unit}',
                  ),

                  // Description
                  if (aquarium.description.trim().isNotEmpty) ...[
                    const SizedBox(height: 12),
                    _buildDetailRow(
                      icon: Icons.notes_rounded,
                      label: 'Description',
                      value: aquarium.description.trim(),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Aquarium name, type and navigation arrow.
  Widget _buildCardHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: AquaColors.accent.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AquaColors.accent.withValues(alpha: 0.2),
            ),
          ),
          child: Icon(
            Icons.water,
            color: AquaColors.accent,
            size: 22,
          ),
        ),

        const SizedBox(width: 12),

        // Name and type
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                aquarium.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: AquaColors.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  height: 1.25,
                ),
              ),

              const SizedBox(height: 6),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AquaColors.accent.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AquaColors.accent.withValues(alpha: 0.2),
                  ),
                ),
                child: Text(
                  aquarium.type.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AquaColors.accent,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(width: 6),

        Icon(
          Icons.chevron_right_rounded,
          color: AquaColors.textMuted,
          size: 24,
        ),
      ],
    );
  }

  /// Image banner with loading and error placeholders.
  Widget _buildAquariumBanner() {
    final imageUrl = aquarium.imageUrl?.trim() ?? '';
    final hasImage = imageUrl.isNotEmpty;

    return SizedBox(
      height: 165,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (hasImage)
            AquariumImageView(
              imageUrl: imageUrl,
              fit: BoxFit.cover,
              placeholder: _buildPlaceholder(isLoading: true),
              errorBuilder: (context, error, stackTrace) {
                return _buildPlaceholder(isLoading: false);
              },
            )
          else
            _buildPlaceholder(isLoading: false),

          // Bottom gradient
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 40,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    AquaColors.card.withValues(alpha: 0.75),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Fallback placeholder for missing or loading images.
  Widget _buildPlaceholder({
    required bool isLoading,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AquaColors.cardElevated,
            AquaColors.bgSecondary,
          ],
        ),
      ),
      child: Center(
        child: isLoading
            ? const SizedBox(
                width: 28,
                height: 28,
                child: CircularProgressIndicator(
                  color: AquaColors.accent,
                  strokeWidth: 2.5,
                ),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: AquaColors.accent.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AquaColors.accent.withValues(alpha: 0.25),
                      ),
                    ),
                    child: Icon(
                      Icons.water_drop_outlined,
                      color: AquaColors.accent,
                      size: 26,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    '${aquarium.type} Tank',
                    style: TextStyle(
                      color: AquaColors.textMuted,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.3,
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  /// Responsive detail row.
  ///
  /// Uses Expanded for the value so long text cannot push
  /// the row beyond the available card width.
  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 16,
          color: AquaColors.textMuted,
        ),

        const SizedBox(width: 8),

        SizedBox(
          width: 82,
          child: Text(
            label,
            style: TextStyle(
              color: AquaColors.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),

        const SizedBox(width: 8),

        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.right,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: AquaColors.textPrimary,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}
