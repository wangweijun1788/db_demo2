import 'package:db_demo2_server/src/generated/protocol.dart';
import 'package:test/test.dart';

// Import the generated test helper file, it contains everything you need.
import '../test_tools/serverpod_test_tools.dart';

void main() {
  // This is an example test that uses the `withServerpod` test helper.
  // `withServerpod` enables you to call your endpoints directly from the test like regular functions.
  // Note that after adding or modifying an endpoint, you will need to run
  // `serverpod generate` to update the test tools code.
  // Refer to the docs for more information on how to use the test helper.
  withServerpod('test company4 endpoint', (sessionBuilder, endpoints) {
    test(
      'test user insert endpoint',
      () async {
        // 先插入一个地址(注意并不是插入到developer数据库，只是在测试环境中模拟插入)
        final company4 =
            await endpoints.company4.insertRow(sessionBuilder, 'Serverpod');
        print('test id: ${company4.id}, name: ${company4.name}');

        expect(company4.name, 'Serverpod');
      },
    );
  });
}
