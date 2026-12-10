// part of 'variable_bloc.dart';
//
// class VariableState extends Equatable {
//   final String dialCode;
//   final String isoCode;
//   final bool isFirstTime;
//
//   const VariableState({
//     this.dialCode = "228",
//     this.isoCode = "TG",
//     this.isFirstTime = true,
//   });
//
//   @override
//   List<Object> get props => [dialCode, isoCode, isFirstTime];
//
//   toJson(){
//     return {
//       "dialCode" : dialCode,
//       "isoCode" : isoCode,
//       "isFirstTime" : isFirstTime,
//     };
//   }
//
//   factory VariableState.fromJson(Map<String, dynamic> json){
//     return VariableState(
//         dialCode: json["dialCode"] ?? "228",
//         isoCode: json["isoCode"] ?? "TG",
//         isFirstTime: json["isFirstTime"] ?? true,
//     );
//   }
// }
