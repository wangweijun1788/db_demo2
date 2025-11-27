import 'package:serverpod/server.dart';

import '../../generated/model/one2many/company2.dart';
import '../../generated/model/one2many/employee.dart';

class Company2Endpoint extends Endpoint {

  /// 插入一个 Company2
  Future<Company2> insert(Session session, String name) async {
    Company2 company2 = Company2(name: name);
    return await Company2.db.insertRow(session, company2);
  }

  // 查询所有公司
  Future<List<Company2>> findAllCompany2(Session session) async {
    return await Company2.db.find(session);
  }

  // 根据公司id,查询底下所有员工
  Future<Company2?> findAllEmployeesByCompanyId(Session session, int companyId) async {
    return await Company2.db.findById(session, companyId, include: Company2.include(employees: Employee.includeList()));
  }

  /// 把员工添加到公司
  Future<Company2> addEmployeeToCompany2(Session session, int companyId, int employeeId) async {
    Company2? company2 = await Company2.db.findById(session, companyId);
    Employee? employee = await Employee.db.findById(session, employeeId);
    if (company2 == null || employee == null) {
      throw Exception('Company2 or Employee not found');
    }
    final copyWith = company2.copyWith(employees: [employee]);
    // return await Company2.db.updateRow(session, copyWith); // 不能使用这种方式更新
    // 得使用这种方式更新(因为需要去更新表employee, 而不是company2)
    await Company2.db.attach.employees(session, company2, [employee]);
    return copyWith;
  }

  /// 从公司移除员工
  Future<void> removeEmployeeFromCompany2(Session session, int employeeId) async {
    Employee? employee = await Employee.db.findById(session, employeeId);
    await Company2.db.detach.employees(session, [employee!]);
  }
}