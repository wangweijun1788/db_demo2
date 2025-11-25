import 'package:db_demo2_server/src/generated/model/curd/company.dart';
import 'package:serverpod/server.dart';

class Company4Endpoint extends Endpoint {

  Future<Company4> insertRow(Session session, String name) async {
    final row = Company4(name: name);
    final company = await Company4.db.insertRow(session, row);
    session.log('inserted row: $company');
    return company;
  }
}