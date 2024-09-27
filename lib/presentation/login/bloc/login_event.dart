import 'package:equatable/equatable.dart';
import 'package:sell_products_flutter/domain/dto/login/login_dto.dart';

abstract class LoginEvent extends Equatable{}

class LoginEventDoLogin implements LoginEvent {
  final LoginDto loginDto;

  LoginEventDoLogin({required this.loginDto});

  @override
  List<Object?> get props => [loginDto];

  @override
  bool? get stringify => false;

}