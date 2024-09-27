import 'package:equatable/equatable.dart';

class LoginDto extends Equatable {
  final String? username;
  final String? password;

  const LoginDto({
    this.username,
    this.password
  }) ;

  @override
  List<Object?> get props => [username, password];
}