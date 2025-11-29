import 'package:test/test.dart';

// Import the generated test helper file, it contains everything you need.
import '../test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('many to many test', (sessionBuilder, endpoints) {
    test(
      'student and course test',
      () async {
        // await insertAndFind(endpoints, sessionBuilder);

        // await testDeleteStudent(endpoints, sessionBuilder);

        // await deleteUserBeforeDeleteCourse(endpoints, sessionBuilder);

        var student1 = await endpoints.student.insert(sessionBuilder, 's1');
        print('student1 = $student1');
        var course1 = await endpoints.course.insert(sessionBuilder, 'c1');
        print('course1 = $course1');
        await endpoints.enrollment.insert(sessionBuilder, student1.id!, course1.id!);

        var list = await endpoints.enrollment.findStudentByCourseId(sessionBuilder, course1.id!);
        print('list = $list');
        expect(list.length, 1);
        await endpoints.enrollment.deleteEnrollmentByStudentIdAndCourseId(sessionBuilder, student1.id!, course1.id!);
        var list2 = await endpoints.enrollment.findStudentByCourseId(sessionBuilder, course1.id!);
        print('list2 = $list2');
        expect(list2.length, 0);

      },
    );
  });
}

Future<void> deleteUserBeforeDeleteCourse(TestEndpoints endpoints, TestSessionBuilder sessionBuilder) async {
  var student1 = await endpoints.student.insert(sessionBuilder, 's1');
  print('student1 = $student1');
  var list = await endpoints.student.findAll(sessionBuilder);
  expect(list.length, 1);

  var course1 = await endpoints.course.insert(sessionBuilder, 'c1');
  print('course1 = $course1');

  await endpoints.enrollment.insert(sessionBuilder, student1.id!, course1.id!);
  var list2 = await endpoints.enrollment.findCourseByStudentId(sessionBuilder, student1.id!);
  print('list2 = $list2');
  expect(list2.length, 1);

  await endpoints.enrollment.deleteEnrollmentByStudentId(sessionBuilder, student1.id!);
  var list3 = await endpoints.enrollment.findCourseByStudentId(sessionBuilder, student1.id!);
  print('list3 = $list3');
  expect(list3.length, 0);

  // student1.id 表 被 enrollment.studentId 有值引用，直接删除报错, 需要先删除这个学生报的所有课程
  await endpoints.student.delete(sessionBuilder, student1.id!);

  var listAfterDelete = await endpoints.student.findAll(sessionBuilder);
  expect(listAfterDelete.length, 0);
}

Future<void> testDeleteStudent(TestEndpoints endpoints, TestSessionBuilder sessionBuilder) async {
  var student1 = await endpoints.student.insert(sessionBuilder, 's1');
  print('student1 = $student1');
  var list = await endpoints.student.findAll(sessionBuilder);
  expect(list.length, 1);

  await endpoints.student.delete(sessionBuilder, student1.id!);
  var listAfterDelete = await endpoints.student.findAll(sessionBuilder);
  expect(listAfterDelete.length, 0);
}

Future<void> insertAndFind(TestEndpoints endpoints, TestSessionBuilder sessionBuilder) async {
  var student1 = await endpoints.student.insert(sessionBuilder, 's1');
  var student2 = await endpoints.student.insert(sessionBuilder, 's2');
  print('student1 = $student1');
  print('student2 = $student2');
  var studentList = await endpoints.student.findAll(sessionBuilder);
  expect(studentList.length, 2);

  var course1 = await endpoints.course.insert(sessionBuilder, 'c1');
  var course2 = await endpoints.course.insert(sessionBuilder, 'c2');
  print('course1 = $course1');
  print('course2 = $course2');
  var courseList = await endpoints.course.findAll(sessionBuilder);
  expect(courseList.length, 2);

  var enrollment1 = await endpoints.enrollment.insert(sessionBuilder, student1.id!, course1.id!);
  // studentId 和 courseId 不能插入重复的值, 否则会报错: unique constraint
  // await endpoints.enrollment.insert(sessionBuilder, student1.id!, course1.id!);
  var enrollment11 = await endpoints.enrollment.insert(sessionBuilder, student1.id!, course2.id!);
  var enrollment2 = await endpoints.enrollment.insert(sessionBuilder, student2.id!, course2.id!);
  print('enrollment1 = $enrollment1');
  print('enrollment2 = $enrollment2');
  var enrollmentList = await endpoints.enrollment.findAll(sessionBuilder);
  expect(enrollmentList.length, 3);

  // var list = await endpoints.enrollment.findEnrollmentByStudentId(sessionBuilder, student1.id!);
  // var list = await endpoints.enrollment.findEnrollmentIncludeCourseByStudentId(sessionBuilder, student1.id!);
  var list = await endpoints.enrollment.findCourseByStudentId(sessionBuilder, student1.id!);
  print('list = $list');
  expect(list.length, 2);

  var list2 = await endpoints.enrollment.findStudentByCourseId(sessionBuilder, course2.id!);
  print('list2 = $list2');
  expect(list2.length, 2);
}
