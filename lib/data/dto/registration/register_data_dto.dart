import 'package:equatable/equatable.dart';

class RegisterDataDto extends Equatable {
  final String? username;
  final String? email;
  final String? password;
  final String? confirmPassword;

  const RegisterDataDto({
    this.username,
    this.email,
    this.password,
    this.confirmPassword
  }) ;

  factory RegisterDataDto.fromJson(Map<String, dynamic> json) {
    return RegisterDataDto(username: json["username"], email: json["email"], password: json["password"], confirmPassword: json["confirmPassword"]);
  }

  Map<String, dynamic> toJson() {
    return {
      "username" : this.username,
      "email": this.email,
      "password": this.password,
      "confirmPassword": this.confirmPassword
    };
  }

  @override
  List<Object?> get props => [username, email, password, confirmPassword];
}