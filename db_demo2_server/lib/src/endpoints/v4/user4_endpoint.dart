
import 'package:db_demo2_server/src/generated/model/v4/user4.dart';
import 'package:serverpod/server.dart';

class User4Endpoint extends Endpoint {

  Future<User4> insert(Session session, int customIdField) async {
    // customIdField 是 address 的id哦
    User4 user = User4(customIdField: customIdField);
    user = await session.db.insertRow(user);
    return user;
  }

  Future<User4?> findUser4ById(Session session, int userId) async {
    return await session.db.findById(userId);
  }
}