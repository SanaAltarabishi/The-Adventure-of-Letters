import '../../domain/entities/parent.dart';
import 'child_model.dart';

class ParentModel extends Parent {
  const ParentModel({
    required super.id,
    required super.token,
    super.children = const [],
  });

  factory ParentModel.fromJson(Map<String, dynamic> json) {
    final childrenJson = json['children_list'] as List<dynamic>? ?? [];
    return ParentModel(
      id: (json['parent_id'] ?? json['id'] ?? '').toString(),
      token: json['token'] ?? '',
      children: childrenJson
          .map((e) => ChildModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'token': token,
    'children_list': children.map((c) => (c as ChildModel).toJson()).toList(),
  };
}
