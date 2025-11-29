import 'package:serverpod/server.dart';

import '../../generated/model/many2many/student.dart';

class StudentEndpoint extends Endpoint {
  Future<Student> insert(Session session, String name) async {
    var student = Student(name: name);
    final result = await Student.db.insertRow(session, student);
    return result;
  }

  Future<List<Student>> findAll(Session session) async {
    return await Student.db.find(session);
  }

  Future<Student> delete(Session session, int userId) async {
    var student = await Student.db.findById(session, userId);
    return await Student.db.deleteRow(session, student!);
  }
}