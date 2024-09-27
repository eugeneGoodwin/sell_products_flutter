import 'package:equatable/equatable.dart';

class LoginDataDto extends Equatable {
  final String? username;
  final String? password;

  const LoginDataDto({
    this.username,
    this.password
  }) ;

  factory LoginDataDto.fromJson(Map<String, dynamic> json) {
    return LoginDataDto(username: json["username"], password: json["password"]);
  }

  Map<String, dynamic> toJson() {
    return {
      "username" : this.username,
      "password": this.password
    };
  }

  @override
  List<Object?> get props => [username, password];
}