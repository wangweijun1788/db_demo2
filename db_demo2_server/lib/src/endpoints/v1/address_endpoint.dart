import 'package:db_demo2_server/src/generated/model/v1/address.dart';
import 'package:serverpod/serverpod.dart';

class AddressEndpoint extends Endpoint {
  Future<Address> insert(Session session, String street) async {
    Address address = Address(street: street);
    address = await session.db.insertRow(address);
    return address;
  }

  Future<List<Address>> find(Session session) async {
    return await Address.db.find(session);
  }

  Future<Address> delete(Session session, int addressId) async {
    Address? row = await Address.db.findById(session, addressId);
    return await Address.db.deleteRow(session, row!);
  }
}
