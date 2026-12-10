import 'package:material_ui/material_ui.dart';

/// ─── Chip de catégorie de la page Publier ──────────────────────────────────
/// Style maquette : fond blanc, bordure grise, sélection = bordure bleu
/// pétrole et texte bleu foncé (sans fond plein).
class PublishCategoryChipWidget extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const PublishCategoryChipWidget({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  static const Color _primary = Color(0xFF16849A);
  static const Color _primaryDark = Color(0xFF207F93);
  static const Color _border = Color(0xFFE1E6EA);
  static const Color _text = Color(0xFF202833);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(30),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: selected ? _primary : _border,
              width: selected ? 1.5 : 1,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: selected ? _primaryDark : _text,
            ),
          ),
        ),
      ),
    );
  }
}
