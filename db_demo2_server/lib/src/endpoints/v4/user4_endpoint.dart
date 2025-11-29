
import 'package:db_demo2_server/src/generated/model/v4/user4.dart';
import 'package:serverpod/server.dart';

import '../../generated/model/v1/address.dart';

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

  Future<User4?> findUser4ByIdIncludeAddress(Session session, int userId) async {
    return await session.db.findById(userId, include: User4.include(address: Address.include()));
  }

  Future<User4?> deleteUser4ById(Session session, int userId) async {
    User4? user4 = await session.db.findById(userId);
    return await session.db.deleteRow(user4!);
  }
}