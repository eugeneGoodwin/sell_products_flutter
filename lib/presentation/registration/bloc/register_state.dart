import 'package:equatable/equatable.dart';
import 'package:sell_products_flutter/domain/dto/registration/register_response_dto.dart';

abstract class RegisterState extends Equatable {}

class RegisterStateInit implements RegisterState{
  @override
  List<Object?> get props => [];

  @override
  bool? get stringify => false;
}

class RegisterStateLoading implements RegisterState {
  final bool isLoading;

  RegisterStateLoading({required this.isLoading});
  
  @override
  List<Object?> get props => [];

  @override
  bool? get stringify => false;
}

class RegisterStateSuccess implements RegisterState {
  final RegisterResponseDto registerResponseDto;

  RegisterStateSuccess({required this.registerResponseDto});

  @override
  List<Object?> get props => [registerResponseDto];

  @override
  bool? get stringify => false;
}

class RegisterStateError implements RegisterState {
  final String message;

  RegisterStateError({required this.message});
  
  @override
  List<Object?> get props => [message];

  @override
  bool? get stringify => false;
}