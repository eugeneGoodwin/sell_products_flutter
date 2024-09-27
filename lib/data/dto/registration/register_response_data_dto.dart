import 'package:equatable/equatable.dart';

import 'package:sell_products_flutter/data/common/serializable.dart';

class RegisterResponseDataDto extends Equatable implements Serializable {
  final String? token;
  final String? refreshToken;

  const RegisterResponseDataDto({
    this.token,
    this.refreshToken
  }) ;

  factory RegisterResponseDataDto.fromJson(Map<String, dynamic> json) {
    return RegisterResponseDataDto(token: json["token"], refreshToken: json["refresh_token"]);
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      "token" : this.token,
      "refresh_token": this.refreshToken
    };
  }

  @override
  List<Object?> get props => [token, refreshToken];
}