import 'package:sell_products_flutter/presentation/common/validations/rules/rule.dart';

class HasDigitRule extends Rule{
  final onlyNumberRegex = RegExp(r'\d+');

  HasDigitRule({required super.errorMessage});

  @override
  bool validate(String? value) {
    if(value == null){
      return false;
    }
    return onlyNumberRegex.hasMatch(value);
  }
}