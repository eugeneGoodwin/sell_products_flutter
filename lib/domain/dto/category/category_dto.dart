import 'package:equatable/equatable.dart';

class CategoryDto extends Equatable {
  final String? id;
  final String? title;
  final String? description;

  const CategoryDto({
    this.id,
    this.title,
    this.description
  }) ;

  @override
  List<Object?> get props => [id, title, description];
}