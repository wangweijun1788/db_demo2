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
        // List<Company4> findList = await insertCompanies(endpoints, sessionBuilder);
        // expect(findList.length, 2);

        // Company4 updatedCompany = await updateRow(sessionBuilder, endpoints);
        // expect(updatedCompany.name, 'Google');

        // await endpoints.company4.insert(sessionBuilder);
        // final result = await endpoints.company4.update(sessionBuilder);
        // expect(result.length, 2);

        List<Company4> afterfindList = await testDelete(sessionBuilder, endpoints);
        expect(afterfindList.length, 0);
      },
    );
  });
}

Future<List<Company4>> testDelete(TestSessionBuilder sessionBuilder, TestEndpoints endpoints) async {
  final company4 = await insertRow(sessionBuilder, endpoints, "duanxia");
  final findList = await endpoints.company4.findAll(sessionBuilder);
  for (var company4 in findList) {
    print('before delete id: ${company4.id}, name: ${company4.name}');
  }
  await endpoints.company4.deleteRow(sessionBuilder, company4.id!);
  final afterfindList = await endpoints.company4.findAll(sessionBuilder);
  return afterfindList;
}

Future<Company4> updateRow(TestSessionBuilder sessionBuilder, TestEndpoints endpoints) async {
  Company4 company4 = await insertRow(sessionBuilder, endpoints, 'Serverpod');
  print('old company4 = $company4');
  final updatedCompany = await endpoints.company4.updateRow(sessionBuilder, company4.id!, 'Google');
  print('old updatedCompany = $updatedCompany');
  return updatedCompany;
}

Future<List<Company4>> insertCompanies(TestEndpoints endpoints, TestSessionBuilder sessionBuilder) async {
  final list = await endpoints.company4.insert(sessionBuilder);
  for (var company4 in list) {
    print('list id: ${company4.id}, company4: $company4');
  }

  final findList = await endpoints.company4.findAll(sessionBuilder);
  findList.forEach((company4) {
    print('findList id: ${company4.id}, name: ${company4.name}');
  });
  return findList;
}

Future<Company4> insertRow(TestSessionBuilder sessionBuilder, TestEndpoints endpoints, String name) async {
  final company4 = await endpoints.company4.insertRow(sessionBuilder, name);
  print('test id: ${company4.id}, name: ${company4.name}');
  return company4;
}
