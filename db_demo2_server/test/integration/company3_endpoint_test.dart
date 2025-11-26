import 'package:db_demo2_server/src/generated/protocol.dart';
import 'package:test/test.dart';

// Import the generated test helper file, it contains everything you need.
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Greeting endpoint', (sessionBuilder, endpoints) {
    test(
      'test user insert endpoint',
          () async {
        // Employee3? e4 = await testEmployee3(endpoints, sessionBuilder);
        // expect(e4!.name, "wwj");

        Employee3? e4 = await testEmployee3IncludeCompany3(endpoints, sessionBuilder);
        expect(e4!.name, "wwj");
      },
    );
  });
}

Future<Employee3?> testEmployee3IncludeCompany3(TestEndpoints endpoints, TestSessionBuilder sessionBuilder) async {
  var company3 = await endpoints.company3.insertCompany3(sessionBuilder, "xiaomi");
  print("company3 = $company3");
  final result = await endpoints.company3.findCompany3(sessionBuilder, company3.id!);

  Employee3 e3 = await endpoints.employee3.insertEmployee3(sessionBuilder, "wwj", result!.id!);
  print("e3 = $e3");

  final e4 = await endpoints.employee3.findEmployee3IncludeCompany3(sessionBuilder, e3.id!);
  print("include e4 = $e4");
  return e4;
}

Future<Employee3?> testEmployee3(TestEndpoints endpoints, TestSessionBuilder sessionBuilder) async {
  var company3 = await endpoints.company3.insertCompany3(sessionBuilder, "xiaomi");
  print("company3 = $company3");
  final result = await endpoints.company3.findCompany3(sessionBuilder, company3.id!);

  Employee3 e3 = await endpoints.employee3.insertEmployee3(sessionBuilder, "wwj", result!.id!);
  print("e3 = $e3");

  final e4 = await endpoints.employee3.findEmployee3(sessionBuilder, e3.id!);
  print("e4 = $e4");
  return e4;
}
