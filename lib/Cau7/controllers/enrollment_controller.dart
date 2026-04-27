import 'package:get/get.dart';
import '../data/models/student_model.dart';
import '../data/models/course_model.dart';
import '../data/repository/enrollment_repository.dart';

class EnrollmentController extends GetxController {
  final _repo = EnrollmentRepository();
  var students = <StudentModel>[].obs;
  var courses = <CourseModel>[].obs;
  var selectedStudent = Rxn<StudentModel>();
  var registeredCourseIds = <int>[].obs;

  @override
  void onInit() {
    refreshData();
    super.onInit();
  }

  void refreshData() async {
    students.value = await _repo.getStudents();
    courses.value = await _repo.getCourses();
  }

  void selectStudent(StudentModel s) async {
    selectedStudent.value = s;
    registeredCourseIds.value = await _repo.getStudentCourseIds(s.id!);
  }

  void toggleEnrollment(int courseId) async {
    if (selectedStudent.value == null) return;
    int sId = selectedStudent.value!.id!;

    if (registeredCourseIds.contains(courseId)) {
      await _repo.unenroll(sId, courseId);
    } else {
      await _repo.enroll(sId, courseId);
    }
    registeredCourseIds.value = await _repo.getStudentCourseIds(sId);
  }

  void addStudent(String name) async { await _repo.addStudent(name); refreshData(); }
  void addCourse(String name) async { await _repo.addCourse(name); refreshData(); }
}