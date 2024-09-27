import 'package:equatable/equatable.dart';
import 'package:sell_products_flutter/domain/dto/login/login_response_dto.dart';

abstract class LoginState extends Equatable {}

class LoginStateInit implements LoginState{
  @override
  List<Object?> get props => [];

  @override
  bool? get stringify => false;
}

class LoginStateLoading implements LoginState {
  final bool isLoading;

  LoginStateLoading({required this.isLoading});
  
  @override
  List<Object?> get props => [];

  @override
  bool? get stringify => false;
}

class LoginStateSuccessLogin implements LoginState {
  final LoginResponseDto loginResponseDto;

  LoginStateSuccessLogin({required this.loginResponseDto});

  @override
  List<Object?> get props => [loginResponseDto];

  @override
  bool? get stringify => false;
}

class LoginStateErrorLogin implements LoginState {
  final String message;

  LoginStateErrorLogin({required this.message});
  
  @override
  List<Object?> get props => [message];

  @override
  bool? get stringify => false;
}