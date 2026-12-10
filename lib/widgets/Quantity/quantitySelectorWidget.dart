import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// ─── Sélecteur de quantité global ──────────────────────────────────────────
/// « − 1 + » — utilisé dans le panier et la fiche produit.
class QuantitySelectorWidget extends StatelessWidget {
  final int quantity;
  final Function()? onIncrement;
  final Function()? onDecrement;
  final bool canDecrement;

  /// Quantité à partir de laquelle le « − » passe en rouge (retrait de ligne)
  final int decrementAsRemove;
  final double height;

  const QuantitySelectorWidget({
    super.key,
    required this.quantity,
    this.onIncrement,
    this.onDecrement,
    this.canDecrement = true,
    this.decrementAsRemove = 1,
    this.height = 38,
  });

  Widget _button({
    required IconData icon,
    required Color color,
    required Function()? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: SizedBox(
        width: 34,
        height: height,
        child: Icon(icon, size: 18, color: color),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool removeMode = quantity <= decrementAsRemove;

    return Container(
      height: height,
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor, width: 1.2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _button(
            icon: Icons.remove_rounded,
            color: removeMode ? errorColor : textColor,
            onTap: canDecrement ? onDecrement : null,
          ),
          Container(
            width: 1,
            height: height * 0.55,
            color: borderColor,
          ),
          SizedBox(
            width: 34,
            child: Text(
              "$quantity",
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: "Manrope",
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: textColor,
              ),
            ),
          ),
          Container(
            width: 1,
            height: height * 0.55,
            color: borderColor,
          ),
          _button(
            icon: Icons.add_rounded,
            color: primaryColor,
            onTap: onIncrement,
          ),
        ],
      ),
    );
  }
}
