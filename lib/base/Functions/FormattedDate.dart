import 'package:intl/intl.dart';


DateTime FormattedToDateTime(String date){
  DateTime dateTime = DateTime.parse(date);
  return dateTime;
}

String FormattedDateTimeToString(DateTime date){
  final DateFormat formatter = DateFormat("yyyy-MM-dd");
  return formatter.format(date);
}

String FormattedDateToDDMMYYYY(DateTime date){
  final DateFormat formatter = DateFormat("dd/MM/yyyy");
  return formatter.format(date);
}

/// Date longue en français sans dépendre des données de locale :
/// "jeudi 24 décembre"
const List<String> _joursFrancais = [
  "lundi", "mardi", "mercredi", "jeudi", "vendredi", "samedi", "dimanche",
];
const List<String> _moisFrancais = [
  "janvier", "février", "mars", "avril", "mai", "juin",
  "juillet", "août", "septembre", "octobre", "novembre", "décembre",
];

String FormatDateFrenchLong(DateTime date) {
  final String jour = _joursFrancais[date.weekday - 1];
  final String mois = _moisFrancais[date.month - 1];
  return "$jour ${date.day} $mois";
}

String FormatDateTimeFrench(DateTime dateTime) {
  // Formatter pour le format "01 jan 2024"
  DateFormat dateFormat = DateFormat("EEEE dd MMMM yyyy", 'fr_FR');
  return dateFormat.format(dateTime);
}

String FormatDateTimeToMMYYYFrench(DateTime dateTime) {
  // Formatter pour le format "01 jan 2024"
  DateFormat dateFormat = DateFormat("MMMM yyyy", 'fr_FR');
  return dateFormat.format(dateTime);
}

String FormatDateTimeFrenchAbbre(DateTime dateTime) {
  // Formatter pour le format "01 jan 2024"
  DateFormat dateFormat = DateFormat("EE dd MMM yyyy", 'fr_FR');
  return dateFormat.format(dateTime);
}

String FormatDateTimeEnglish(DateTime dateTime) {
  // Formatter pour le format "01 jan 2024"
  DateFormat dateFormat = DateFormat("EEEE dd MMMM yyyy", 'en_US');
  return dateFormat.format(dateTime);
}

String FormatDateTimeToMMYYYEnglish(DateTime dateTime) {
  // Formatter pour le format "01 jan 2024"
  DateFormat dateFormat = DateFormat("MMMM yyyy", 'en_US');
  return dateFormat.format(dateTime);
}

String FormatDateTimeEnglishAbbre(DateTime dateTime) {
  // Formatter pour le format "01 jan 2024"
  DateFormat dateFormat = DateFormat("EE dd MMM yyyy", 'en_US');
  return dateFormat.format(dateTime);
}

int GetAgeFormat(DateTime date){
  return DateTime.now().year - date.year;
}

String FormatTime(int seconde) {
  int seconds = (seconde).truncate() % 60;
  int minutes = (seconde / 60).truncate();

  return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
}

String FormatSecondeToTime(int? totalSeconds) {
  if(totalSeconds == null) return "";
  if (totalSeconds <= 0) return "0s";

  final int hours = totalSeconds ~/ 3600;
  final int minutes = (totalSeconds % 3600) ~/ 60;
  final int seconds = totalSeconds % 60;

  final List<String> parts = [];

  if (hours > 0) {
    parts.add("${hours}h");
  }

  if (minutes > 0) {
    parts.add("${minutes}m");
  }

  if (seconds > 0 || parts.isEmpty) {
    parts.add("${seconds}s");
  }

  return parts.join(" ");
}



String getDayWithSuffix(int day) {
  if (day >= 11 && day <= 13) {
    return '${day}th'; // Cas spécial pour 11, 12, 13
  }
  switch (day % 10) {
    case 1:
      return '${day}st';
    case 2:
      return '${day}nd';
    case 3:
      return '${day}rd';
    default:
      return '${day}th';
  }
}

// String FormatDateTimeEnglish(DateTime dateTime) {
//   // Obtenez le jour avec suffixe
//   String dayWithSuffix = getDayWithSuffix(dateTime.day);
//
//   // Format du mois et de l'année
//   String month = DateFormat('MMM').format(dateTime); // Mois complet
//   String year = DateFormat('yyyy').format(dateTime);  // Année
//
//   // Format des heures et minutes en 12 heures (AM/PM)
//   String time = DateFormat('h:mm a').format(dateTime).toLowerCase(); // Format 12h avec AM/PM en minuscule
//
//   // Créez la chaîne finale avec le format demandé
//   return '$dayWithSuffix $month $year at $time';
// }

String FormatHourEnglish(DateTime dateTime){
  return DateFormat('hh:mm a').format(dateTime).toLowerCase();
}

String FormatHourFrench(DateTime dateTime){
  return DateFormat('HH:mm').format(dateTime).toLowerCase();
}

String FormatTimeAgo(DateTime date) {
  final now = DateTime.now();
  final difference = now.difference(date);

  if (difference.inMinutes < 1) {
    return "à l'instant";
  } else if (difference.inMinutes < 60) {
    return "il y a ${difference.inMinutes} min";
  } else if (difference.inHours < 24) {
    return "il y a ${difference.inHours} heure(s)";
  } else if (difference.inDays < 30) {
    return "il y a ${difference.inDays} jour(s)";
  } else if (difference.inDays < 365) {
    final months = (difference.inDays / 30).floor();
    return "il y a $months mois";
  } else {
    final years = (difference.inDays / 365).floor();
    return "il y a $years an${years > 1 ? 's' : ''}";
  }
}


