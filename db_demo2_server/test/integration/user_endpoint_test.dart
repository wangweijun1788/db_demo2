import 'package:db_demo2_server/src/generated/protocol.dart';
import 'package:test/test.dart';

// Import the generated test helper file, it contains everything you need.
import 'test_tools/serverpod_test_tools.dart';

void main() {
  // This is an example test that uses the `withServerpod` test helper.
  // `withServerpod` enables you to call your endpoints directly from the test like regular functions.
  // Note that after adding or modifying an endpoint, you will need to run
  // `serverpod generate` to update the test tools code.
  // Refer to the docs for more information on how to use the test helper.
  withServerpod('Given Greeting endpoint', (sessionBuilder, endpoints) {
    test(
      'test user insert endpoint',
      () async {
        // 先插入一个地址(注意并不是插入到developer数据库，只是在测试环境中模拟插入)
        final address =
            await endpoints.address.insert(sessionBuilder, '123 Main St');
        print('address id: ${address.id}, street: ${address.street}');

        List<Address> addresses = await endpoints.address.find(sessionBuilder);
        print('found addresses count: ${addresses.length}');
        addresses.forEach((address) {
          print('address id: ${address.id}, street: ${address.street}');
        });

        // 再插入一个用户，关联上面插入的地址,否则地址不存在会报错
        final user = await endpoints.user.insert(sessionBuilder, address.id!);
        print('user id: ${user.id}, addressId: ${user.addressId}');
        expect(address.street, '123 Main St');
        // print("使用同一个地址,插入另一个用户, crash");
        // final sameUser = await endpoints.user.insert(sessionBuilder, address.id!);


        final user2 = await endpoints.user.findByUserId(sessionBuilder, user.id!);
        print('查询表: user2 id: ${user2?.id}, addressId: ${user2?.addressId}');

      },
    );
  });
}
