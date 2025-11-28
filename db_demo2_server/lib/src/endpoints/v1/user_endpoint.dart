import 'package:db_demo2_server/src/generated/model/v1/user.dart';
import 'package:serverpod/serverpod.dart';

class UserEndpoint extends Endpoint {
  Future<User> insert(Session session, int addressId) async {
    User user = User(addressId: addressId);
    user = await User.db.insertRow(session, user);
    print('after insert user id: ${user.id}, addressId: ${user.addressId}');
    return user;
  }

  Future<User?> findByUserId(Session session, int userId) async {
    return await User.db.findById(session, userId);
  }
}
