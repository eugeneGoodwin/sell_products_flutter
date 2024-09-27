import 'package:sell_products_flutter/presentation/common/validations/rules/rule.dart';

class EmailRule extends Rule{
  final emailRegex = RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+");

  EmailRule({required super.errorMessage});

  @override
  bool validate(String? value) {
    if(value == null){
      return false;
    }
    return emailRegex.hasMatch(value);
  }
}