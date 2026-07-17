import '../../domain/entities/child.dart';

class ChildModel extends Child {
  const ChildModel({
    required super.id,
    required super.name,
    required super.age,
    required super.avatarCode,
  });

  factory ChildModel.fromJson(Map<String, dynamic> json) {
    return ChildModel(
      id: (json['child_id'] ?? json['id']).toString(),
      name: json['name'] ?? '',
      age: json['age'] is int
          ? json['age']
          : int.tryParse('${json['age']}') ?? 0,
      avatarCode: json['avatar_code'] ?? json['avatar'] ?? '',
    );
  }

  Map<String, dynamic> toCreatePayload() => {
    'name': name,
    'age': age,
    'avatar_code': avatarCode,
  };

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'age': age,
    'avatar_code': avatarCode,
  };
}
