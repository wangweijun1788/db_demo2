import 'package:db_demo2_server/src/generated/model/v1/address.dart';
import 'package:db_demo2_server/src/generated/model/v2/user2.dart';
import 'package:serverpod/server.dart';

class User2EndPoint extends Endpoint {

  Future<List<User2>> find(Session session) async {
    List<Address> addresses = [
      Address(street: 'lsj'),
      Address(street: 'kuanshan'),
    ];
    addresses = await Address.db.insert(session, addresses);

    User2 first = User2(addressId: addresses[0].id!);
    await User2.db.insertRow(session, first);

    User2 second = User2(addressId: addresses[1].id!);
    await User2.db.insertRow(session, second);

    // User2 对象只会包含addressId有值, address is null
    return await User2.db.find(
        session,
        where: (t) => t.address.street.inSet({'lsj'})
    );
  }

  /// 查找包含address的User2
  Future<List<User2>> findAndIncludeAddress(Session session) async {
    List<Address> addresses = [
      Address(street: 'lsj'),
      Address(street: 'kuanshan'),
    ];
    addresses = await Address.db.insert(session, addresses);

    User2 first = User2(addressId: addresses[0].id!);
    await User2.db.insertRow(session, first);

    User2 second = User2(addressId: addresses[1].id!);
    await User2.db.insertRow(session, second);

    // User2 包含 address
    return await User2.db.find(
        session,
        where: (t) => t.address.street.inSet({'lsj'}),
        include: User2.include(
          address: Address.include(),
        ),
    );
  }
}