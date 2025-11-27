import 'package:test/test.dart';

// Import the generated test helper file, it contains everything you need.
import '../test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('employee endpoint', (sessionBuilder, endpoints) {
    test(
      'employee',
          () async {
        final employee = await endpoints.employee.insert(sessionBuilder, 'Bob');
        print("employee = $employee");
        // expect(employee.name, 'Bob');

        final company2 = await endpoints.company2.insert(sessionBuilder, 'jd');
        print("company2 = $company2");
        // expect(company2.name, 'jd');

        final company22 = await endpoints.company2.addEmployeeToCompany2(sessionBuilder,company2.id!, employee.id!);
        print("update company22 = $company22");
      },
    );
  });
}
