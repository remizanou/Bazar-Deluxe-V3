// import 'dart:convert';
//
// import 'package:equatable/equatable.dart';
// import 'package:hydrated_bloc/hydrated_bloc.dart';
//
// part 'variable_event.dart';
// part 'variable_state.dart';
//
// class VariableBloc extends HydratedBloc<VariableEvent, VariableState> {
//   VariableBloc() : super(const VariableState()) {
//
//     /// Change phone code
//     on<ChangePhoneCodeVariable>((event, emit) {
//       emit(
//           VariableState(
//             dialCode: event.dialCode,
//             isoCode: event.isoCode,
//             isFirstTime: state.isFirstTime,
//           )
//       );
//     });
//
//     /// Change IsFirstTime
//     on<ChangeIsFirstTimeVariable>((event, emit) {
//       emit(
//           VariableState(
//             dialCode: state.dialCode,
//             isoCode: state.isoCode,
//             isFirstTime: event.isFirstTime,
//           )
//       );
//     });
//
//     /// Init Variable
//     on<InitVariableEvent>((event, emit) {
//       emit(
//           VariableState(
//             dialCode: "228",
//             isoCode: "TG",
//             isFirstTime: true,
//           )
//       );
//     });
//   }
//
//
//
//   @override
//   VariableState? fromJson(Map<String, dynamic> json) {
//     return VariableState.fromJson(json);
//   }
//
//   @override
//   Map<String, dynamic>? toJson(VariableState state) {
//     return state.toJson();
//   }
// }
