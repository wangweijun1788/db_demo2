import 'package:db_demo2_client/db_demo2_client.dart';
import 'package:flutter/material.dart';

import 'main.dart';

class StudentCoursePage extends StatefulWidget {
  const StudentCoursePage({super.key});

  @override
  State<StudentCoursePage> createState() => _StudentCoursePageState();
}

class _StudentCoursePageState extends State<StudentCoursePage> {
  final _textEditingController = TextEditingController();
  final _studentController = TextEditingController();
  List<Course> courses = [];
  List<Student> students = [];
  List<Student> currentCourseStudents = [];
  List<Course> currentStudentCourses = [];

  Course? currentCourse;
  Student? currentStudent;

  @override
  void initState() {
    super.initState();
    fetchAllStudent();
    fetchAllCourse();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("多对多"),
      ),
      body: Row(
        children: [
          buildCourseList(),
          buildStudentList(),
          buildStudentListOfCurrentCourse(),
          buildCourseListOfCurrentCourse(),
        ],
      ),
    );
  }

  Widget buildCourseList() {
    return Expanded(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: TextField(
              controller: _textEditingController,
              decoration: const InputDecoration(hintText: '请输入课程名'),
            ),
          ),
          ElevatedButton(
            onPressed: insertCourse,
            child: const Text('增加一个新课程'),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: courses.length,
              itemBuilder: (cxt, index) {
                var course = courses[index];
                return ListTile(
                  title: Text(course.toString()),
                  onTap: () {
                    currentCourse = course;
                    print('currentCourse = $currentCourse');
                  },
                );
              },
            ),
          )
        ],
      ),
    );
  }

  Widget buildStudentList() {
    return Expanded(
      child: Column(
        children: [
          Text(''),
          Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: TextField(
              controller: _studentController,
              decoration: const InputDecoration(hintText: '请输入学生名字'),
            ),
          ),
          ElevatedButton(
            onPressed: insertStudent,
            child: const Text('增加一个学生'),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: students.length,
              itemBuilder: (cxt, index) {
                var student = students[index];
                return ListTile(
                  title: Text(student.toString()),
                  onTap: () {
                    currentStudent = student;
                    print("currentStudent = $currentStudent");
                  },
                );
              },
            ),
          )
        ],
      ),
    );
  }

  Widget buildStudentListOfCurrentCourse() {
    return Expanded(
      child: Column(
        children: [
          ElevatedButton(
            onPressed: addStudentToCourse,
            child: const Text('把当前学生添加到当前课程'),
          ),
          Text('当前课程: ${currentCourse?.toString()}'),
          Text('当前课程的所有学生'),
          Expanded(
            child: ListView.builder(
              itemCount: currentCourseStudents.length,
              itemBuilder: (cxt, index) {
                var student = currentCourseStudents[index];
                return ListTile(
                  title: Text(student.toString()),
                  onTap: () {
                    deleteEnrollmentByStudentIdAndCourseId(
                        student.id!, currentCourse!.id!);
                  },
                );
              },
            ),
          )
        ],
      ),
    );
  }

  Widget buildCourseListOfCurrentCourse() {
    return Expanded(
      child: Column(
        children: [

          ElevatedButton(
            onPressed: addCourseToStudent,
            child: const Text('把当前课程添加到当前学生里面'),
          ),
          Text('当前学生=${currentStudent?.toString()}, 的所有课程'),
          Expanded(
            child: ListView.builder(
              itemCount: currentStudentCourses.length,
              itemBuilder: (cxt, index) {
                var course = currentStudentCourses[index];
                return ListTile(
                  title: Text(course.toString()),
                  onTap: () {
                    // deleteEnrollmentByStudentIdAndCourseId(student.id!, currentCourse!.id!);
                  },
                );
              },
            ),
          )
        ],
      ),
    );
  }

  Future<void> addStudentToCourse() async {
    await client.enrollment.insert(currentStudent!.id!, currentCourse!.id!);
    findStudentByCourseId();
  }

  Future<void> addCourseToStudent() async {
    await client.enrollment.insert(currentStudent!.id!, currentCourse!.id!);
    findCourseByStudentId();
  }

  Future<void> findStudentByCourseId() async {
    var list =
        await client.enrollment.findStudentByCourseId(currentCourse!.id!);
    setState(() {
      currentCourseStudents.clear();
      currentCourseStudents.addAll(list);
    });
  }

  Future<void> findCourseByStudentId() async {
    var list =
    await client.enrollment.findCourseByStudentId(currentStudent!.id!);
    setState(() {
      currentStudentCourses.clear();
      currentStudentCourses.addAll(list);
    });
  }

  Future<void> deleteEnrollmentByStudentIdAndCourseId(
      int studentId, int courseId) async {
    await client.enrollment
        .deleteEnrollmentByStudentIdAndCourseId(studentId, courseId);
    findStudentByCourseId();
  }

  Future<void> insertCourse() async {
    await client.course.insert(_textEditingController.text);
    fetchAllCourse();
  }

  Future<void> fetchAllCourse() async {
    final list = await client.course.findAll();
    setState(() {
      courses.clear();
      courses.addAll(list);
    });
  }

  Future<void> insertStudent() async {
    await client.student.insert(_studentController.text);
    fetchAllStudent();
  }

  Future<void> fetchAllStudent() async {
    final list = await client.student.findAll();
    setState(() {
      students.clear();
      students.addAll(list);
    });
  }
}
