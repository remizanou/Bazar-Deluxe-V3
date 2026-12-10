// import 'package:economove/Models/DriverModel.dart';
// import 'package:economove/Models/UserModel.dart';
// import 'package:economove/Models/WalletModel.dart';
// import 'package:equatable/equatable.dart';
// import 'package:hydrated_bloc/hydrated_bloc.dart';
//
// part 'user_event.dart';
// part 'user_state.dart';
//
//
// class UserBloc extends HydratedBloc<UserEvent, UserState> {
//   UserBloc() : super(UserState(user: UserModel.emptyUser(), driver: DriverModel.emptyDriver(), wallet: WalletModel.emptyWallet())) {
//     on<GetUserEvent>((event, emit) {
//       emit(UserState(
//           user: event.user,
//           driver: state.driver,
//           wallet: state.wallet
//       ));
//     });
//
//     on<GetDriverEvent>((event, emit) {
//       emit(UserState(
//           user: state.user,
//           driver: event.driver,
//           wallet: state.wallet
//       ));
//     });
//
//     on<GetWalletEvent>((event, emit) {
//       emit(UserState(
//           user: state.user,
//           driver: state.driver,
//           wallet: event.wallet
//       ));
//     });
//
//
//     on<DeleteUserEvent>((event, emit) {
//       emit(UserState(
//           user: UserModel.emptyUser(),
//           driver: DriverModel.emptyDriver(),
//           wallet: WalletModel.emptyWallet()
//       ));
//     });
//   }
//
//   @override
//   UserState? fromJson(Map<String, dynamic> json) {
//     return UserState.fromJson(json);
//   }
//
//   @override
//   Map<String, dynamic>? toJson(UserState state) {
//     return state.toJson();
//   }
// }
