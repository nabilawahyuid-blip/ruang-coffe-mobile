import 'user_model.dart';

class UserService {
  final List<User> _users = [];

  // Create a new user
  void createUser(User user) {
    _users.add(user);
  }

  // Authenticate a user
  bool authenticate(String email, String password) {
    return _users.any(
        (user) => user.email == email && user.password == password);
  }

  // Debug method to list all users
  List<User> getAllUsers() {
    return _users;
  }
}
