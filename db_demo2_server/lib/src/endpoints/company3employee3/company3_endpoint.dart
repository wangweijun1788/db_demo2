import 'package:serverpod/server.dart';

import '../../generated/model/one2many_v2/company3.dart';

class Company3Endpoint extends Endpoint{

  Future<Company3> insertCompany3(Session session, String name) async {
    final company3 = Company3(name: name);
    return Company3.db.insertRow(session, company3);
  }

  Future<Company3?> findCompany3(Session session, int companyId) async {
    return await Company3.db.findById(session, companyId);
  }


  Future<List<Company3>> findAllCompany3(Session session) async {
    return await Company3.db.find(session);
  }

}