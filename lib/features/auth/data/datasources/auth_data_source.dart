import '../models/child_model.dart';
import '../models/parent_model.dart';

abstract class AuthDataSource {
  Future<ParentModel> register({
    required String email,
    required String password,
  });

  Future<ParentModel> login({required String email, required String password});

  Future<ChildModel> createChild({
    required String name,
    required int age,
    required String avatarCode,
  });
}
//todo :
/*
the new model needs ;
JSON
{
  "id": 1,
  "email": "ahmed@example.com",
  "password": "$2y$10$eF...",
  "role": "parent", //todo add these  3:
  "created_at": "2026-01-15 10:00:00",
  "updated_at": "2026-07-15 18:30:00"
}

*/