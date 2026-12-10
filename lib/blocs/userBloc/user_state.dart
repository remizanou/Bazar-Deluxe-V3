// part of 'user_bloc.dart';
//
// class UserState extends Equatable {
//   final UserModel user;
//   final DriverModel driver;
//   final WalletModel wallet;
//
//   const UserState({required this.user, required this.driver, required this.wallet});
//
//   @override
//   List<Object> get props => [user, driver, wallet];
//
//   toJson(){
//     return {
//       "user": user.toJson(),
//       "driver": driver.toJson(),
//       "wallet": wallet.toJson(),
//     };
//   }
//
//   factory UserState.fromJson(Map<String, dynamic> json){
//     return UserState(
//         user: UserModel.fromJson(json["user"]),
//         driver: DriverModel.fromJson(json["driver"]),
//         wallet: WalletModel.fromJson(json["wallet"]),
//     );
//   }
// }
