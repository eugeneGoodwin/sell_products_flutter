import 'package:equatable/equatable.dart';

class UserDto extends Equatable {
  final String? id;
  final String? name;
  final String? surname;
  final String? email;
  final String? location;
  final String? phone;
  final String? imageUrl;

  const UserDto({
    this.id,
    this.name,
    this.surname,
    this.email,
    this.location,
    this.phone,
    this.imageUrl
  }) ;

  @override
  List<Object?> get props => [id, name, surname, email, location, phone, imageUrl];
}