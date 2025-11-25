import 'package:db_demo2_server/src/generated/protocol.dart';
import 'package:serverpod/protocol.dart';
import 'package:serverpod/server.dart';
import 'package:test/test.dart';

import '../test_tools/serverpod_test_tools.dart';

void main() {


  withServerpod('Given Greeting endpoint', (sessionBuilder, endpoints) {
    test(
      'test user insert endpoint',
          () async {
            // List<User2> list = await findUser(endpoints, sessionBuilder);
            // expect(list.length, 1);

            await findAndIncludeAddress(endpoints, sessionBuilder);
      },
    );
  });
}

Future<void> findAndIncludeAddress(TestEndpoints endpoints, TestSessionBuilder sessionBuilder) async {
  final list = await endpoints.user2EndPoint.findAndIncludeAddress(sessionBuilder);
  print(list);
  list.forEach((element){
    print("element.address is null? ${element.address == null}, element.address = ${element.address}, element.addressId = ${element.addressId}");
  });
}

Future<List<User2>> findUser(TestEndpoints endpoints, TestSessionBuilder sessionBuilder) async {
  final list = await endpoints.user2EndPoint.find(sessionBuilder);
  print(list);
  list.forEach((element){
    print("element.address is null? ${element.address == null}, element.address = ${element.address}, element.addressId = ${element.addressId}");
  });
  return list;
}
