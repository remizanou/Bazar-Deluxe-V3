// import 'package:economove/Models/objectModel.dart';
// import 'package:economove/base/Consts/colors.dart';
// import 'package:economove/base/Functions/size.dart';
// import 'package:economove/widgets/TextFields/textFieldWidget.dart';
// import 'package:flutter/material.dart';
//
// class AutoCompletionTextFieldWidget extends StatefulWidget {
//   final List<ObjectModel> listElement;
//   final dynamic updateElementSelected;
//   final String? hintText;
//   final String? label;
//   final double? hintSize;
//   final double? fontSize;
//   final double? height;
//   final double? textHeight;
//   final double? suffixHeight;
//   final double? suffixWidth;
//   final double? borderRadius;
//   final double? labelFontSize;
//   final double? contentPadding;
//   final TextInputType? keyboardType;
//   final Widget? suffix;
//   final Widget? inputSuffix;
//   final int? inputLength;
//   final Function()? onTap;
//   final Function(String)? onSubmitted;
//   final Function(String)? validator;
//   final bool? readOnly;
//   final TextEditingController? controller;
//
//   const AutoCompletionTextFieldWidget({super.key, this.hintText, this.hintSize, this.fontSize, this.borderRadius, this.keyboardType, this.suffix, this.inputLength, this.onTap, this.readOnly, this.controller, required this.listElement, required this.updateElementSelected, this.inputSuffix, this.height, this.label, this.validator, this.suffixHeight, this.suffixWidth, this.textHeight, this.labelFontSize, this.onSubmitted, this.contentPadding});
//
//   @override
//   State<AutoCompletionTextFieldWidget> createState() => _AutoCompletionTextFieldWidgetState();
// }
//
// class _AutoCompletionTextFieldWidgetState extends State<AutoCompletionTextFieldWidget> {
//   @override
//   Widget build(BuildContext context) {
//     return Autocomplete<String>(
//       optionsBuilder: (textEditingValue) {
//         if(textEditingValue.text.isEmpty){
//           return widget.listElement.map((e) => e.name);
//         }
//         final list = widget.listElement.where((element) => element.name.toLowerCase().contains(textEditingValue.text.toLowerCase()));
//
//         return list.map((e) => e.name);
//       },
//
//       optionsViewBuilder: (context, onSelected, options) {
//         return Align(
//           alignment: Alignment.topLeft,
//           child: Material(
//             elevation: 4.0,
//             borderRadius: BorderRadius.circular(20),
//             child: Container(
//               height: options.length > 3 ? 200 : 60 * options.length.toDouble(),
//               child: ListView.builder(
//                 itemCount: options.length,
//                 physics: BouncingScrollPhysics(),
//                 shrinkWrap: true,
//                 itemBuilder: (BuildContext context, int index) {
//                   final option = options.elementAt(index);
//                   return InkWell(
//                     splashColor: primaryColor,
//                     borderRadius: BorderRadius.circular(20),
//                     onTap: () {
//                       onSelected(option);
//                     },
//                     child: Container(
//                         height: 20,
//                         width: WidthSize(context, null),
//                         margin: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
//                         child: Text(option)
//                     )
//                   );
//                 },
//               ),
//             ),
//           ),
//         );
//       },
//
//       onSelected: (value) {
//         widget.controller!.text = value;
//         widget.updateElementSelected(widget.listElement.where((element) => element.name == value).first);
//       },
//
//
//       fieldViewBuilder: (context, textEditingController, focusNode, onFieldSubmitted) {
//         textEditingController.text = widget.controller!.text;
//         return PopScope(
//           canPop: focusNode.hasFocus ? false : true,
//           onPopInvoked: (didPop) {
//             if(focusNode.hasFocus){
//               focusNode.unfocus();
//             }
//           },
//           child: Container(
//             child: TextFieldWidget(
//               controller: textEditingController,
//               focusNode: focusNode,
//               hintText: widget.hintText,
//               hintSize: widget.hintSize ?? 15,
//               fontSize: widget.fontSize ?? 15,
//               keyboardType: widget.keyboardType,
//               inputSuffix: widget.inputSuffix,
//               inputLength: widget.inputLength,
//               onTap: widget.onTap,
//               readOnly: widget.readOnly,
//               label: widget.label,
//               validator: widget.validator,
//               suffixHeight: widget.suffixHeight,
//               suffixWidth: widget.suffixWidth,
//               textHeight: widget.textHeight,
//               suffix: widget.suffix,
//               labelFontSize: widget.labelFontSize,
//               onSubmitted: widget.onSubmitted,
//               contentPadding: widget.contentPadding,
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
