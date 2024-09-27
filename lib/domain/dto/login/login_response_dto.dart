import 'package:equatable/equatable.dart';

class LoginResponseDto extends Equatable {
  final String? token;
  final String? refreshToken;

  const LoginResponseDto({
    this.token,
    this.refreshToken
  }) ;

  @override
  List<Object?> get props => [token, refreshToken];
}