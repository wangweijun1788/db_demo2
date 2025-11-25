import 'package:db_demo2_server/src/generated/model/v1/user.dart';
import 'package:serverpod/serverpod.dart';

class UserEndpoint extends Endpoint {
  Future<User> insert(Session session, int addressId) async {
    User user = User(addressId: addressId);
    user = await session.db.insertRow(user);
    return user;
  }
}
