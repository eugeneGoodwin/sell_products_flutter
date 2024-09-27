abstract class Rule {

  final String errorMessage;

  Rule({required this.errorMessage});

  bool validate(String? value);
}