import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';
import '../models/user.dart';

class UserProvider extends ChangeNotifier {
  static const String _boxName = 'users';
  late Box<User> _userBox;
  List<User> _users = [];
  final Uuid _uuid = const Uuid();

  List<User> get users => _users;

  // 1. Initialization and Get (Read) Operation
  Future<void> loadUsers() async {
    // Open the box if it's not already open
    if (!Hive.isBoxOpen(_boxName)) {
      _userBox = await Hive.openBox<User>(_boxName);
    } else {
      _userBox = Hive.box<User>(_boxName);
    }
    
    // Get all users from the box
    _users = _userBox.values.toList();
    notifyListeners();
  }

  // 2. Add (Create) Operation
  Future<void> addUser({
    required String name,
    required String email,
    required int age,
  }) async {
    final newUser = User(
      id: _uuid.v4(), // Generate a unique ID
      name: name,
      email: email,
      age: age,
    );

    // Save to Hive using the ID as the key
    await _userBox.put(newUser.id, newUser);
    
    // Update the local list and notify listeners
    _users.add(newUser);
    notifyListeners();
  }

  // 3. Update Operation
  Future<void> updateUser(User updatedUser) async {
    // Find the user in the box by its ID (which is also its key)
    await _userBox.put(updatedUser.id, updatedUser);

    // Update the local list
    final index = _users.indexWhere((user) => user.id == updatedUser.id);
    if (index != -1) {
      _users[index] = updatedUser;
      notifyListeners();
    }
  }

  // 4. Delete Operation
  Future<void> deleteUser(String id) async {
    // Delete from Hive using the ID as the key
    await _userBox.delete(id);

    // Update the local list and notify listeners
    _users.removeWhere((user) => user.id == id);
    notifyListeners();
  }
}
