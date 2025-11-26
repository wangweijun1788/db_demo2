import 'package:serverpod/server.dart';

import '../../generated/model/one2many/company2.dart';
import '../../generated/model/one2many/employee.dart';

class Company2Endpoint extends Endpoint {

  /// 插入一个 Company2
  Future<Company2> insert(Session session, String name) async {
    Company2 company2 = Company2(name: name);
    return await Company2.db.insertRow(session, company2);
  }

  /// 把员工添加到公司
  Future<Company2> addEmployeeCompany2(Session session, int companyId, int employeeId) async {
    Company2? company2 = await Company2.db.findById(session, companyId);
    Employee? employee = await Employee.db.findById(session, employeeId);
    if (company2 == null || employee == null) {
      throw Exception('Company2 or Employee not found');
    }
    final copyWith = company2.copyWith(employees: [employee]);
    return await Company2.db.updateRow(session, copyWith);
  }
}