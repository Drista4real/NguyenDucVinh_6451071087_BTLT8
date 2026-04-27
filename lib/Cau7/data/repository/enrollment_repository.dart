import '../services/database_service.dart';
import '../models/student_model.dart';
import '../models/course_model.dart';

class EnrollmentRepository {
  final _dbService = DatabaseService();

  // Thêm dữ liệu
  Future<void> addStudent(String name) async => (await _dbService.db).insert('students', {'name': name});
  Future<void> addCourse(String name) async => (await _dbService.db).insert('courses', {'name': name});

  // Lấy danh sách
  Future<List<StudentModel>> getStudents() async {
    final res = await (await _dbService.db).query('students');
    return res.map((e) => StudentModel.fromMap(e)).toList();
  }

  Future<List<CourseModel>> getCourses() async {
    final res = await (await _dbService.db).query('courses');
    return res.map((e) => CourseModel.fromMap(e)).toList();
  }

  // Xử lý đăng ký môn học
  Future<void> enroll(int sId, int cId) async => (await _dbService.db).insert('enrollments', {'studentId': sId, 'courseId': cId});
  Future<void> unenroll(int sId, int cId) async =>
      (await _dbService.db).delete('enrollments', where: 'studentId = ? AND courseId = ?', whereArgs: [sId, cId]);

  // Lấy danh sách môn học của 1 sinh viên cụ thể
  Future<List<int>> getStudentCourseIds(int sId) async {
    final res = await (await _dbService.db).query('enrollments', where: 'studentId = ?', whereArgs: [sId]);
    return res.map((e) => e['courseId'] as int).toList();
  }
}