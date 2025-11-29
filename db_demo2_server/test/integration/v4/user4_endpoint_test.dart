import 'package:db_demo2_server/src/generated/protocol.dart';
import 'package:test/test.dart';

// Import the generated test helper file, it contains everything you need.
import '../test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Greeting endpoint', (sessionBuilder, endpoints) {
    test(
      'test user insert endpoint',
          () async {
        final address = await endpoints.address.insert(sessionBuilder, '123 Main St');
        print('address: $address');
        final user = await endpoints.user4.insert(sessionBuilder, address.id!);
        final findUser = await endpoints.user4.findUser4ById(sessionBuilder, user.id!);
        if (findUser != null) {
          print(
              'findUser2: $findUser');
        }
      },
    );
  });
}
