import '../../../../core/network/api_client.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/result.dart';
import '../../../../shared/models/teacher.dart';
import '../../domain/repositories/teacher_repository.dart';

class TeacherRepositoryImpl implements TeacherRepository {
  @override
  Future<Result<List<Teacher>>> getTeachers() async {
    try {
      final response = await ApiClient.get(AppConstants.teachersEndpoint);
      
      if (response['success'] == true && response['data'] != null) {
        final List<dynamic> teachersData = response['data'];
        final teachers = teachersData.map((data) => Teacher.fromJson(data)).toList();
        return Success(teachers);
      } else {
        return Error(response['message'] ?? 'Failed to fetch teachers');
      }
    } catch (e) {
      return Error('Failed to fetch teachers: $e');
    }
  }

  @override
  Future<Result<Teacher>> getTeacherById(int id) async {
    try {
      final response = await ApiClient.get('${AppConstants.teachersEndpoint}/$id');
      
      if (response['success'] == true && response['data'] != null) {
        final teacher = Teacher.fromJson(response['data']);
        return Success(teacher);
      } else {
        return Error(response['message'] ?? 'Failed to fetch teacher');
      }
    } catch (e) {
      return Error('Failed to fetch teacher: $e');
    }
  }

  @override
  Future<Result<List<Map<String, dynamic>>>> getAvailableSlots(int teacherId) async {
    try {
      final response = await ApiClient.get('${AppConstants.teachersEndpoint}/$teacherId/timeslots');
      
      if (response['success'] == true && response['data'] != null) {
        final List<dynamic> slotsData = response['data'];
        final slots = slotsData.cast<Map<String, dynamic>>();
        return Success(slots);
      } else {
        return Error(response['message'] ?? 'Failed to fetch available slots');
      }
    } catch (e) {
      return Error('Failed to fetch available slots: $e');
    }
  }
}
