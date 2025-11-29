import 'package:db_demo2_server/src/generated/protocol.dart';
import 'package:test/test.dart';

// Import the generated test helper file, it contains everything you need.
import '../test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Greeting endpoint', (sessionBuilder, endpoints) {
    test(
      'test user insert endpoint',
          () async {
        // await testAddressUser4(endpoints, sessionBuilder);
        await testDeleteAddressUser4(endpoints, sessionBuilder);
      },
    );
  });
}

Future<void> testDeleteAddressUser4(TestEndpoints endpoints, TestSessionBuilder sessionBuilder) async {
  final address = await endpoints.address.insert(sessionBuilder, '123 Main St');
  print('address: $address');
  final user = await endpoints.user4.insert(sessionBuilder, address.id!);
  final findUser = await endpoints.user4.findUser4ById(sessionBuilder, user.id!);
  if (findUser != null) {
    print(
        'findUser2: $findUser');
  }
  // 当user4有address引用的时候, 是不能删除address的，会报错,只有先删除user4, 再删除address
  await endpoints.user4.deleteUser4ById(sessionBuilder, user.id!);
  await endpoints.address.delete(sessionBuilder, address.id!);
}

Future<void> testAddressUser4(TestEndpoints endpoints, TestSessionBuilder sessionBuilder) async {
  final address = await endpoints.address.insert(sessionBuilder, '123 Main St');
  print('address: $address');
  final user = await endpoints.user4.insert(sessionBuilder, address.id!);
  final findUser = await endpoints.user4.findUser4ById(sessionBuilder, user.id!);
  if (findUser != null) {
    print(
        'findUser2: $findUser');
  }
}
