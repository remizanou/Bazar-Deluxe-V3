import 'package:flutter/material.dart';

/// Height size
double HeightSize(BuildContext context, double? pourcentage){
  double value = pourcentage == null ? MediaQuery.of(context).size.height
      : MediaQuery.of(context).size.height * (pourcentage/100);
  return value;
}

/// Width size
double WidthSize(BuildContext context, double? pourcentage){
  double value = pourcentage == null ? MediaQuery.of(context).size.width
      : MediaQuery.of(context).size.width * (pourcentage/100);
  return value;
}