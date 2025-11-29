import 'package:db_demo2_server/src/generated/model/v5/user5.dart';
import 'package:serverpod/server.dart';

import '../../generated/model/v5/address5.dart';

class User5Address5Endpoint extends Endpoint {

  Future<void> insert(Session session, int addressId) async {
    Address5 address = Address5(street: '123 Main St');
    // address.user
    User5 uu = User5(addressId: addressId);
    // uu.address;
  }

}