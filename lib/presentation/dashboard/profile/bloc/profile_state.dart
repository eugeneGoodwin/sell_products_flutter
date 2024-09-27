import 'package:equatable/equatable.dart';
import 'package:sell_products_flutter/domain/dto/user/user_dto.dart';

abstract class ProfileState extends Equatable {}

class ProfileStateInit implements ProfileState{
  @override
  List<Object?> get props => [];

  @override
  bool? get stringify => false;
}

class ProfileStateLoading implements ProfileState {
  final bool isLoading;

  ProfileStateLoading({required this.isLoading});
  
  @override
  List<Object?> get props => [];

  @override
  bool? get stringify => false;
}

class ProfileStateSuccess implements ProfileState {
  final UserDto userDto;

  ProfileStateSuccess({required this.userDto});

  @override
  List<Object?> get props => [userDto];

  @override
  bool? get stringify => false;
}

class ProfileStateError implements ProfileState {
  final String message;

  ProfileStateError({required this.message});
  
  @override
  List<Object?> get props => [message];

  @override
  bool? get stringify => false;
}