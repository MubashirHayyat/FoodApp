import 'package:hive_flutter/hive_flutter.dart';
import '../../../core/constants/app_constants.dart';
import '../../../domain/entities/user.dart';
import '../../models/user_model.dart';

/// Local data source for authentication operations using Hive
abstract class AuthLocalDataSource {
  Future<User?> getCurrentUser();
  Future<void> saveUser(User user);
  Future<void> clearUser();
  Future<bool> isUserLoggedIn();
}

/// Implementation of AuthLocalDataSource using Hive
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  Box? _userBox;

  /// Initialize the user box
  Future<void> init() async {
    _userBox = await Hive.openBox(AppConstants.userKey);
  }

  @override
  Future<User?> getCurrentUser() async {
    if (_userBox == null) await init();
    final userData = _userBox!.get('current_user') as Map<dynamic, dynamic>?;
    if (userData == null) return null;
    return UserModel.fromJson(Map<String, dynamic>.from(userData)).toEntity();
  }

  @override
  Future<void> saveUser(User user) async {
    if (_userBox == null) await init();
    final userModel = UserModel.fromEntity(user);
    await _userBox!.put('current_user', userModel.toJson());
  }

  @override
  Future<void> clearUser() async {
    if (_userBox == null) await init();
    await _userBox!.delete('current_user');
  }

  @override
  Future<bool> isUserLoggedIn() async {
    if (_userBox == null) await init();
    return _userBox!.containsKey('current_user');
  }
}

