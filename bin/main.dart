import 'package:main/controller/example_controller.dart';
import 'package:main/data/models/example_model.dart';
import 'package:main/views/example_views.dart';

void main(List<String> arguments) {
  //* Adding Users 
  addUser(
    UserModel(
      email: 'email_user_one@dominio.com',
      name: 'User One',
      password: 'password',
    ),
  );

  addUser(
    UserModel(
      email: 'email_user_two@dominio.com',
      name: 'User Two',
      password: 'another_password',
    ),
  );

  //* Printing Users 
  getUsers().forEach((user) => printUser(user));
}
