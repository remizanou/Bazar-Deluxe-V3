import 'package:flutter/material.dart';

Goto(BuildContext context, String page){
  return Navigator.of(context).pushNamedAndRemoveUntil(page, (Route<dynamic> route) => false,);
}

GotoReturn(BuildContext context, String page, Map<String, dynamic>? args){
 return Navigator.of(context).pushNamed(page, arguments: args ?? null);
}

GotoReturnWidget(BuildContext context, Widget page){
  return Navigator.of(context).push(MaterialPageRoute(builder: (context) => page));
}

GotoReplaceReturn(BuildContext context, String page, Map<String, dynamic>? args){
  return Navigator.of(context).pushReplacementNamed(page, arguments: args ?? null);
}

GotoArg(BuildContext context, String page, Map<String, dynamic> arg){
 return Navigator.of(context).pushNamed(page, arguments: arg);
}


