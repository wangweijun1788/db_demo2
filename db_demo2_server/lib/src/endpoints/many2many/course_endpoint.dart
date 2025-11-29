import 'package:serverpod/server.dart';

import '../../generated/model/many2many/course.dart';

class CourseEndpoint extends Endpoint {

  Future<Course> insert(Session session, String name) async {
    var course = Course(name: name);
    final result = await Course.db.insertRow(session, course);
    return result;
  }

  Future<List<Course>> findAll(Session session) async {
    return await Course.db.find(session);
  }


}