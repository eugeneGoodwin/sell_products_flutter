import 'package:sell_products_flutter/presentation/common/validations/rules/rule.dart';

class NoEmptyRule extends Rule{

  NoEmptyRule({required super.errorMessage});

  @override
  bool validate(String? value) {
    if( value == null){
      return false;
    }
    return value.trim().isNotEmpty;
  }
}