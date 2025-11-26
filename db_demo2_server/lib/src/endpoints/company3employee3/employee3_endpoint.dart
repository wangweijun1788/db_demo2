import 'package:serverpod/server.dart';

import '../../generated/model/one2many_v2/company3.dart';
import '../../generated/model/one2many_v2/employee3.dart';

class Employee3Endpoint extends Endpoint {
  Future<Employee3> insertEmployee3(Session session, String name, int companyId) async {
    final emplyee3 = Employee3(name: name, companyId: companyId);
    return await Employee3.db.insertRow(session, emplyee3);
  }

  Future<Employee3?> findEmployee3(Session session, int employee3Id) async {
    return await Employee3.db.findById(session, employee3Id);
  }

  /// 查找包含company的员工
  Future<Employee3?> findEmployee3IncludeCompany3(Session session, int employee3Id) async {
    return await Employee3.db.findById(session, employee3Id, include: Employee3.include(company: Company3.include()));
  }

  /// 根据companyId查找所有的员工
  Future<List<Employee3>> findEmployee3ByCompanyId(Session session, int companyId) async {
    return await Employee3.db.find(session,
        where: (t) => t.companyId.equals(companyId), include: Employee3.include(company: Company3.include()));
  }
}
