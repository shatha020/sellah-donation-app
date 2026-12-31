import 'package:donate_app/core/models/user_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('User profile serialization does not include the password', () {
    final user = UserModel(
      userId: 'test-user',
      password: 'not-for-persistence',
      userType: 'donor',
    );
    final profile = user.toMap();
    expect(profile.containsKey('password'), isFalse);
    expect(profile['userId'], 'test-user');
    expect(profile['userType'], 'donor');
  });
}
