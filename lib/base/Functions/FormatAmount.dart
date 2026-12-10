
import 'package:intl/intl.dart';

String FormatFCFA(num montant) {
  final format = NumberFormat("#,##0", "fr_FR");
  return "${format.format(montant)}";
}