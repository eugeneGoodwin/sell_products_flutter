import 'package:equatable/equatable.dart';

class RegisterResponseDto extends Equatable {
  final String? token;
  final String? refreshToken;

  const RegisterResponseDto({
    this.token,
    this.refreshToken
  }) ;

  @override
  List<Object?> get props => [token, refreshToken];
}