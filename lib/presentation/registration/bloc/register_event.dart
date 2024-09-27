import 'package:equatable/equatable.dart';
import 'package:sell_products_flutter/domain/dto/registration/register_dto.dart';

abstract class RegisterEvent extends Equatable{}

class RegisterEventDoRegister implements RegisterEvent {
  final RegisterDto registerDto;

  RegisterEventDoRegister({required this.registerDto});

  @override
  List<Object?> get props => [registerDto];

  @override
  bool? get stringify => false;
}