import '../../../../shared/models/teacher.dart';
import '../../../../core/utils/result.dart';

abstract class TeacherRepository {
  Future<Result<List<Teacher>>> getTeachers();
  Future<Result<Teacher>> getTeacherById(int id);
  Future<Result<List<Map<String, dynamic>>>> getAvailableSlots(int teacherId);
}
