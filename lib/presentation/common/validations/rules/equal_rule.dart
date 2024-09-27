import 'package:sell_products_flutter/presentation/common/validations/rules/rule.dart';

class EqualRule extends Rule{

  final String keyword;

  EqualRule({required super.errorMessage, required this.keyword});

  @override
  bool validate(String? value) {
    if( value == null || value.isEmpty){
      return false;
    }
    return value == keyword;
  }
}