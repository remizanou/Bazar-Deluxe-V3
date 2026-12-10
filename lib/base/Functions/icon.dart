import 'package:flutter/widgets.dart';

AssetImage AssetIconCustom(String icon){
  return AssetImage("assets/icons/" + icon);
}

ImageIcon ImageIconCustom(String icon, double? size, Color? color){
  return ImageIcon(
    AssetImage("assets/icons/" + icon),
    size: size ?? 30,
    color: color ?? null,
  );
}