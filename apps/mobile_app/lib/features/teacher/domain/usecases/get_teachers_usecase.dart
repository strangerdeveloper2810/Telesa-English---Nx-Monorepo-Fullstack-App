import '../../../../shared/models/teacher.dart';
import '../../../../core/utils/result.dart';
import '../repositories/teacher_repository.dart';

class GetTeachersUseCase {
  final TeacherRepository _repository;

  GetTeachersUseCase(this._repository);

  Future<Result<List<Teacher>>> call() async {
    return await _repository.getTeachers();
  }
}
