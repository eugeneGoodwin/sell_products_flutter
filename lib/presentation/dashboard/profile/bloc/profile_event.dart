import 'package:equatable/equatable.dart';

abstract class ProfileEvent extends Equatable{}

class ProfileEventGetUser implements ProfileEvent {
  final String userId;

  ProfileEventGetUser({required this.userId});

  @override
  List<Object?> get props => [userId];

  @override
  bool? get stringify => false;
}