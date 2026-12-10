import 'package:bazar_deluxe_v3/base/Functions/FormatAmount.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// ─── Prix (FCFA) ───────────────────────────────────────────────────────────
/// Ex : 9000 → « 9 000 FCFA »
class PriceTextWidget extends StatelessWidget {
  final int price;
  final double? fontSize;
  final Color? color;
  final FontWeight? fontWeight;
  final bool showCurrency;

  const PriceTextWidget({
    super.key,
    required this.price,
    this.fontSize,
    this.color,
    this.fontWeight,
    this.showCurrency = true,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      showCurrency ? "${FormatFCFA(price)} FCFA" : FormatFCFA(price),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontFamily: "Manrope",
        fontSize: fontSize ?? 15,
        fontWeight: fontWeight ?? FontWeight.w800,
        color: color ?? const Color(0xFF147D98),
        letterSpacing: -0.2,
      ),
    );
  }
}
