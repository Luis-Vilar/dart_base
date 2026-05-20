import 'package:main/data/entities/example_entities.dart';
import 'package:main/data/example_database.dart';
import 'package:main/data/models/example_model.dart';
import 'package:main/utils/example_utils.dart';

//*Add user to database
User addUser(UserModel user) {
  //todo: more validations
  // hashing the password
  user.password = fakeHash(user.password);
  //add the user to database
  users.add(user);
  return user;
}

//*Get all Users
List<User> getUsers() {
  // Returns a copy of the users list, not the original reference using a spread operator
  return [...users];
}
