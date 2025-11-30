import 'package:serverpod/server.dart';

import '../../generated/model/many2many/course.dart';
import '../../generated/model/many2many/enrollment.dart';
import '../../generated/model/many2many/student.dart';

class EnrollmentEndpoint extends Endpoint {

  ///
  Future<Enrollment> insert(Session session, int studentId, int courseId) async {
    final enrollment = Enrollment(studentId: studentId, courseId: courseId);
    final result = await Enrollment.db.insertRow(session, enrollment);
    return result;
  }

  /// 从某一个课程删除某一个学生
  Future<void> deleteEnrollmentByStudentIdAndCourseId(Session session, int studentId, int courseId) async {
    await Enrollment.db.deleteWhere(session, where: (t) => t.studentId.equals(studentId) & t.courseId.equals(courseId));
  }

  Future<List<Enrollment>> findAll(Session session) async {
    final result = await Enrollment.db.find(session);
    return result;
  }

  /// 查询某个学生的所有课程
  Future<List<Enrollment>> findEnrollmentByStudentId(Session session, int studentId) async {
    final result = await Enrollment.db.find(
      session,
      where: (t) {
        return t.studentId.equals(studentId);
      },
    );
    return result;
  }

  Future<List<Enrollment>> findEnrollmentIncludeCourseByStudentId(Session session, int studentId) async {
    final result = await Enrollment.db.find(
      session,
      where: (t) {
        return t.studentId.equals(studentId);
      },
      include: Enrollment.include(
        course: Course.include(),
      ),
    );
    return result;
  }

  /// 查询某个学生的所有课程
  Future<List<Course>> findCourseByStudentId(Session session, int studentId) async {
    final result = await Enrollment.db.find(
      session,
      where: (t) {
        return t.studentId.equals(studentId);
      },
      include: Enrollment.include(
        course: Course.include(),
      ),
    );
    return result.map((e) => e.course!).toList();
  }

  /// 删除某个学生的所有课程
  Future<void> deleteEnrollmentByStudentId(Session session, int studentId) async {
    await Enrollment.db.deleteWhere(session, where: (t) => t.studentId.equals(studentId));
  }

  /// 查询某个课程的所有学生
  Future<List<Student>> findStudentByCourseId(Session session, int courseId) async {
    final result = await Enrollment.db.find(
      session,
      where: (t) {
        return t.courseId.equals(courseId);
      },
      include: Enrollment.include(
        student: Student.include(),
      ),
    );
    return result.map((e) => e.student!).toList();
  }
}
