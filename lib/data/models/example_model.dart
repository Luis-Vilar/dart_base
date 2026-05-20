import 'package:main/data/entities/example_entities.dart';
import 'package:main/data/interfaces/example_interface.dart';

//* UserModel
final class UserModel extends User implements IGetMap {
  // Default Constructor
  UserModel({
    required super.email,
    required super.name,
    required super.password,
  });

  // toString() override
  @override
  String toString() => 'User : $name Email : $email';

  // interface IGetMap implemented needs override annotation
  @override
  Map<String, dynamic> getMap() => {"name": name, "email": email};
}
