import 'package:flutter/cupertino.dart';

Image ImageGifCustom(String gif, double? size){
  return Image(
    image: AssetImage("assets/gifs/" + gif),
    width: size,
    height: size,
  );
}

AssetImage AssetGifCustom(String gif){
  return AssetImage("assets/gifs/" + gif);
}