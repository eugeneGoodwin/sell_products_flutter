import 'package:equatable/equatable.dart';

import 'package:sell_products_flutter/data/common/serializable.dart';
import 'package:sell_products_flutter/domain/dto/user/user_dto.dart';

class UserDataDto extends Equatable implements Serializable {
  final String? id;
  final String? name;
  final String? surname;
  final String? email;
  final String? location;
  final String? phone;
  final String? imageUrl;

  const UserDataDto({
    this.id,
    this.name,
    this.surname,
    this.email,
    this.location,
    this.phone,
    this.imageUrl
  }) ;

  factory UserDataDto.fromJson(Map<String, dynamic> json) {
    return UserDataDto(
      id: json["id"], 
      name: json["name"],
      surname: json["surname"],
      email: json["email"],
      location: json["location"],
      phone: json["phone"],
      imageUrl: json["image_url"]);
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      "id" : this.id,
      "name": this.name,
      "surname": this.surname,
      "email": this.email,
      "location": this.location,
      "phone": this.phone,
      "image_url": this.imageUrl
    };
  }

  UserDto toDto() {
      return UserDto(id: id, name: name, surname: surname, email: email, location: location, phone: phone, imageUrl: imageUrl);
  }

  @override
  List<Object?> get props => [id, name];
}