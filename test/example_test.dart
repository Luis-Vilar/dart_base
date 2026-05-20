import 'package:main/controller/example_controller.dart';
import 'package:main/data/example_database.dart';
import 'package:main/data/interfaces/example_interface.dart';
import 'package:main/data/models/example_model.dart';
import 'package:main/utils/example_utils.dart';
import 'package:test/test.dart';

void main() {
  setUp(() {
    users.clear();
  });

  group('fakeHash', () {
    test('replaces all vowels with digits', () {
      expect(fakeHash('aeiou'), equals('12345'));
      expect(fakeHash('AEIOU'), equals('67890'));
      expect(fakeHash('Flutter'), equals('Fl5tt2r'));
    });

    test('returns empty string when input is empty', () {
      expect(fakeHash(''), isEmpty);
    });

    test('keeps consonants and symbols unchanged', () {
      expect(fakeHash('bcdfg!@#'), equals('bcdfg!@#'));
    });
  });

  group('UserModel', () {
    test('formats toString() correctly', () {
      final user = UserModel(
        email: 'user@example.com',
        name: 'Test User',
        password: 'secret',
      );

      expect(
        user.toString(),
        equals('User : Test User Email : user@example.com'),
      );
    });

    test('returns a valid map from getMap()', () {
      final user = UserModel(
        email: 'user@example.com',
        name: 'Test User',
        password: 'secret',
      );

      expect(
        user.getMap(),
        equals({'name': 'Test User', 'email': 'user@example.com'}),
      );
      expect(user, isA<IGetMap>());
    });
  });

  group('User controller', () {
    test('addUser hashes password and stores the user', () {
      final user = UserModel(
        email: 'user@example.com',
        name: 'Test User',
        password: 'password',
      );

      final returnedUser = addUser(user);

      expect(returnedUser.password, equals(fakeHash('password')));
      expect(users, contains(user));
      expect(users.first.password, equals(fakeHash('password')));
    });

    test('getUsers returns a copy of the stored users list', () {
      final user1 = UserModel(
        email: 'one@example.com',
        name: 'User One',
        password: 'one',
      );
      final user2 = UserModel(
        email: 'two@example.com',
        name: 'User Two',
        password: 'two',
      );

      addUser(user1);
      addUser(user2);

      final fetchedUsers = getUsers();

      expect(fetchedUsers, hasLength(2));
      expect(fetchedUsers, equals(users));
      expect(identical(fetchedUsers, users), isFalse);

      fetchedUsers.clear();
      expect(
        users,
        hasLength(2),
        reason:
            'Clearing the returned list should not affect the original users list',
      );
    });
  });
}
