import 'package:db_demo2_server/src/generated/model/one2many/employee.dart';
import 'package:serverpod/serverpod.dart';

class EmployeeEndpoint extends Endpoint {
  Future<Employee> insert(Session session, String name,
      {int? companyId}) async {
    final employee = Employee(name: name);
    return await Employee.db.insertRow(session, employee);
  }
}
