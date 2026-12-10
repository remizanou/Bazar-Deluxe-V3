
String FormatStatus(String status){
  switch(status){
    case "pending":
      return "En attente";
    case "confirmed":
      return "Accepté";
    case "completed":
      return "Succès";
    case "rejected":
      return "Refusé";
    case "cancelled":
      return "Annulé";
    case "failed":
      return "Echec";
    case "investigating":
      return "Enquête";
    default:
      return "";
  }
}