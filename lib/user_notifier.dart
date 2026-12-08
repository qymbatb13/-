import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'user.dart';

class UserNotifier extends StateNotifier<User> {
  UserNotifier() : super(const User(name: 'Mark', age: 12));

  void updateName(String name) {
    final trimmed = name.trim();
    if (trimmed.isNotEmpty) {
      state = state.copyWith(name: trimmed);
    }
  }

  void updateAge(int age) {
    if (age >= 0) {
      state = state.copyWith(age: age);
    }
  }

  void incrementAge() {
    state = state.copyWith(age: state.age + 1);
  }
}

final userProvider = StateNotifierProvider<UserNotifier, User>(
  (ref) => UserNotifier(),
);
