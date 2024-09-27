import 'package:sell_products_flutter/presentation/common/validations/rules/rule.dart';

class Validation {
  final List<Rule> rules = [];

  Validation();

  Validation addRule(Rule rule) {
    rules.add(rule);
    return this;
  }

  String? validate(String? value) {
    for(var rule in rules) {
      if(!rule.validate(value)){
        return rule.errorMessage;
      }
    }
    return null;
  }
}