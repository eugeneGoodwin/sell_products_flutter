import 'package:sell_products_flutter/presentation/common/validations/rules/rule.dart';

class MinLengthRule extends Rule{

  final int minLength;

  MinLengthRule ({required super.errorMessage, required this.minLength});

  @override
  bool validate(String? value) {
    if( value == null){
      return false;
    }
    return value.length >= minLength;
  }
}