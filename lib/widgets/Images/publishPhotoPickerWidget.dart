import 'dart:io';

import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

/// ─── Sélecteur de photos de la page Publier ────────────────────────────────
/// Vignettes réordonnables + tuile « Ajouter » à bordure pointillée.
/// La première photo est la photo principale de l'annonce.
class PublishPhotoPickerWidget extends StatelessWidget {
  final List<XFile> photos;
  final int maxPhotos;
  final VoidCallback onAdd;
  final void Function(int index) onRemove;
  final void Function(int index, int direction) onMove;

  const PublishPhotoPickerWidget({
    super.key,
    required this.photos,
    required this.maxPhotos,
    required this.onAdd,
    required this.onRemove,
    required this.onMove,
  });

  static const Color _primary = Color(0xFF16849A);
  static const Color _primaryDark = Color(0xFF207F93);
  static const Color _tile = Color(0xFFEAF5F7);
  static const Color _text = Color(0xFF74808A);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "$publishPhotosLabel (${photos.length}/$maxPhotos) · $publishPhotosOrderHint",
          style: const TextStyle(
            fontFamily: "Manrope",
            color: _text,
            fontSize: 14,
            height: 1.3,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 9,
          runSpacing: 9,
          children: [
            ...List.generate(photos.length, _buildPhoto),
            if (photos.length < maxPhotos) _buildAddButton(),
          ],
        ),
      ],
    );
  }

  Widget _buildPhoto(int index) {
    return SizedBox(
      width: 82,
      height: 82,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.file(
              File(photos[index].path),
              width: 82,
              height: 82,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: 82,
                height: 82,
                color: _tile,
                child: const Icon(
                  Icons.image_not_supported_rounded,
                  color: _primary,
                  size: 26,
                ),
              ),
            ),
          ),
          Positioned(
            top: 3,
            right: 3,
            child: GestureDetector(
              onTap: () => onRemove(index),
              child: const CircleAvatar(
                radius: 10,
                backgroundColor: Colors.black54,
                child: Icon(Icons.close, size: 13, color: Colors.white),
              ),
            ),
          ),
          Positioned(
            bottom: 2,
            left: 2,
            right: 2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (index > 0)
                  _photoAction(Icons.chevron_left, () => onMove(index, -1)),
                if (index < photos.length - 1)
                  _photoAction(Icons.chevron_right, () => onMove(index, 1)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _photoAction(IconData icon, VoidCallback action) {
    return GestureDetector(
      onTap: action,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.black54,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 18, color: Colors.white),
      ),
    );
  }

  Widget _buildAddButton() {
    return GestureDetector(
      onTap: onAdd,
      child: CustomPaint(
        painter: _DashedBorderPainter(),
        child: Container(
          width: 82,
          height: 82,
          decoration: BoxDecoration(
            color: _tile,
            borderRadius: BorderRadius.circular(17),
          ),
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add, size: 31, color: _primaryDark),
              SizedBox(height: 11),
              Text(
                publishPhotoAdd,
                style: TextStyle(
                  fontFamily: "Manrope",
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: _primaryDark,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Bordure pointillée de la tuile « Ajouter » (maquette Publier).
class _DashedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = const Color(0xFF16849A)
      ..strokeWidth = 1.8
      ..style = PaintingStyle.stroke;

    final RRect rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(1, 1, size.width - 2, size.height - 2),
      const Radius.circular(17),
    );
    final Path path = Path()..addRRect(rect);

    for (final metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        final double end = (distance + 5).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(distance, end), paint);
        distance += 8;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
