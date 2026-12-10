//
// import 'package:flutter/widgets.dart';
// import 'package:intl_phone_field/countries.dart';
// import 'package:intl_phone_field/intl_phone_field.dart';
// import 'package:intl_phone_field/phone_number.dart';
//
// import '../../base/Consts/colors.dart';
// import '../../base/Functions/textTheme.dart';
//
// class PhoneNumberFieldWidget extends StatelessWidget {
//   final controller;
//   final String? hintText;
//   final double? hintSize;
//   final Color? hintColor;
//   final Color? borderColor;
//   final dynamic phoneCode;
//   final bool? readOnly;
//   final double? borderRadius;
//   final double? contentPadding;
//   final Color? fillColor;
//   final Widget? prefix;
//   final String? label;
//   final String? initialCountry;
//   final double? labelFontSize;
//   final List<Country>? countries;
//   final Function(PhoneNumber)? onChanged;
//
//   const PhoneNumberFieldWidget({super.key, this.controller, this.countries, this.onChanged, this.initialCountry, this.phoneCode, this.readOnly, this.hintText, this.hintSize, this.hintColor, this.borderColor, this.borderRadius, this.contentPadding, this.fillColor, this.prefix, this.label, this.labelFontSize,});
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 10),
//       child: IntlPhoneField(
//         controller: controller,
//         dropdownTextStyle: TextStyle(
//           color: Colors.white,
//         ),
//         onCountryChanged: (value) {
//           phoneCode(value.code, value.dialCode);
//         },
//         initialCountryCode: initialCountry ?? VariableBlocReader(context).state.isoCode,
//         keyboardType: TextInputType.number,
//         readOnly: readOnly ?? false,
//         onChanged: onChanged,
//         countries: countries,
//         invalidNumberMessage: "Numéro de téléphone invalide",
//         validator: (value) {
//           if(value!.number.trim().isEmpty){
//             return "Numéro de téléphone obligatoire";
//           }
//         },
//
//         decoration: InputDecoration(
//           ///enableBorder
//             enabledBorder: borderRadius != null ? OutlineInputBorder(
//                 borderSide: BorderSide(color: borderColor ?? Colors.grey.shade300, width:  1.5),
//                 borderRadius: BorderRadius.circular(borderRadius!)
//             ) : OutlineInputBorder(
//                 borderSide: BorderSide(color: borderColor ?? Colors.grey.shade300, width:  1.5),
//                 borderRadius: BorderRadius.circular(10)
//             ),
//
//             ///focusBorder
//             focusedBorder: borderRadius != null ? OutlineInputBorder(
//                 borderSide: BorderSide(color: primaryColor, width:  1),
//                 borderRadius: BorderRadius.circular(borderRadius! + 10)
//             ) : OutlineInputBorder(
//                 borderSide: BorderSide(color: primaryColor, width:  1),
//                 borderRadius: BorderRadius.circular(20)
//             ),
//
//             /// errorBorder
//             errorBorder: borderRadius != null ? OutlineInputBorder(
//                 borderSide: BorderSide(color: Colors.redAccent, width:  1),
//                 borderRadius: BorderRadius.circular(borderRadius!)
//             ) : OutlineInputBorder(
//                 borderSide: BorderSide(color: Colors.redAccent, width:  1),
//                 borderRadius: BorderRadius.circular(10)
//             ),
//
//             /// errorFocusBorder
//             focusedErrorBorder: borderRadius != null ? OutlineInputBorder(
//                 borderSide: BorderSide(color: Colors.redAccent, width:  1),
//                 borderRadius: BorderRadius.circular(borderRadius! + 10)
//             ) : OutlineInputBorder(
//                 borderSide: BorderSide(color: Colors.redAccent, width:  1),
//                 borderRadius: BorderRadius.circular(20)
//             ),
//             contentPadding: EdgeInsets.all(contentPadding ?? 15),
//             filled: true,
//             fillColor: fillColor ?? Colors.white70,
//             hintText: hintText,
//             labelText: label,
//             labelStyle: TitleMedium(context).copyWith(
//                 color: Colors.black54,
//                 fontSize: labelFontSize
//             ),
//
//             hintStyle: TextStyle(
//               fontSize: hintSize ?? 13,
//               color: hintColor ?? Colors.grey,
//             )
//         ),
//       ),
//     );
//   }
// }
