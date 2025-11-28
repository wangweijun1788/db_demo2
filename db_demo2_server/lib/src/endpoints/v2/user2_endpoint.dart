import 'package:db_demo2_server/src/generated/model/v1/address.dart';
import 'package:db_demo2_server/src/generated/model/v2/user2.dart';
import 'package:serverpod/serverpod.dart';

class User2Endpoint extends Endpoint {
  Future<User2> insert(Session session, int addressId) async {
    Address? address = await Address.db.findById(session, addressId);
    if (address == null) {
      throw Exception('Address with id $addressId does not exist.');
    }
    User2 user = User2(addressId: addressId);
    user = await session.db.insertRow(user);
    return user;
  }

  Future<User2?> find(Session session, int userId) async {
    final user2 = await User2.db.findById(session, userId);
    // 注意这里的关联查询,address 依然为null
    print('server find user2: $user2, address = ${user2?.address}');
    return user2;
  }

  Future<User2?> findByUserIdIncludeAddress(Session session, int userId) async {
    final user2 = await User2.db.findById(session, userId, include:User2.include(
      address: Address.include()
    ));
    // 注意这里的关联查询,address 依然为null
    print('server find user2: $user2, address = ${user2?.address}');
    return user2;
  }
}
