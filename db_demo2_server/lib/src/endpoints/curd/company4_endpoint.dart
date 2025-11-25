import 'package:db_demo2_server/src/generated/model/curd/company.dart';
import 'package:serverpod/server.dart';

class Company4Endpoint extends Endpoint {

  /// 插入一行数据
  Future<Company4> insertRow(Session session, String name) async {
    final row = Company4(name: name);
    final company = await Company4.db.insertRow(session, row);
    session.log('inserted row: $company');
    return company;
  }

  /// 插入多行数据
  Future<List<Company4>> insert(Session session) async {
    var rows = [Company4(name: 'Serverpod'), Company4(name: 'Google')];
    var companies = await Company4.db.insert(session, rows);
    return companies;
  }

  /// 查找所有数据
  Future<List<Company4>> findAll(Session session) async {
    var companies = await Company4.db.find(
      session,
      where: (t) => t.id < 100,
      limit: 50,
    );
    return companies;
  }

  /// 更新一行数据
  Future<Company4> updateRow(Session session, int companyId, String newName) async {
    final company = await Company4.db.findById(session, companyId); // Fetched company has its id set
    if (company == null) {
      throw Exception('Company not found');
    }
    company.name = newName;
    final updatedCompany = await Company4.db.updateRow(session, company);
    return updatedCompany;
  }

  /// 更新多行数据
  Future<List<Company4>> update(Session session) async {
    var companies = await Company4.db.find(session);
    print('old companies = $companies');
    companies = companies.map((c) => c.copyWith(name: 'New name')).toList();
    var updatedCompanies = await Company4.db.update(session, companies);
    print('new companies = $companies');
    return updatedCompanies;
  }

  /// 删除单行
  Future<void> deleteRow(Session session, int companyId) async {
    var company = await Company4.db.findById(session, companyId); // Fetched company has its id set
    if (company == null) {
      throw Exception('Company not found');
    }
    final companyDeleted = await Company4.db.deleteRow(session, company);
    return;
  }
}