import 'package:db_demo2_server/src/generated/model/v1/address.dart';
import 'package:db_demo2_server/src/generated/model/v2/user2.dart';
import 'package:db_demo2_server/src/generated/model/v3/user3.dart';
import 'package:serverpod/serverpod.dart';

class User3Endpoint extends Endpoint {
  Future<User3> insert(Session session, {int? addressId}) async {
    User3 user = User3(addressId: addressId);
    user = await session.db.insertRow(user);
    return user;
  }

  Future<User3?> updateUserAddress(Session session, int userId, int addressId) async {
    var address = await Address.db.findById(session, addressId);
    var user3 = await User3.db.findById(session, userId);
    if (address == null || user3 == null) {
      throw Exception('Address or User3 with id $addressId or $userId does not exist.');
    }

    user3.addressId = addressId;
    return await User3.db.updateRow(session, user3);
  }

  Future<User3?> findByUserIdIncludeAddress(Session session, int userId) async {
    final user3 = await User3.db.findById(session, userId, include:User3.include(
        address: Address.include()
    ));
    print('server find User3: $user3');
    return user3;
  }

  Future<User3?> deleteUser3ById(Session session, int userId) async {
    var user3 = await User3.db.findById(session, userId);
    await User3.db.deleteRow(session, user3!);
  }


}
