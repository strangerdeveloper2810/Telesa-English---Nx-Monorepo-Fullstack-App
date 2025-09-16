import 'package:flutter/material.dart';
import '../../../../shared/models/teacher.dart';
import '../../../../core/utils/result.dart';
import '../../domain/usecases/get_teachers_usecase.dart';
import '../../data/repositories/teacher_repository_impl.dart';

class TeacherProvider extends ChangeNotifier {
  final GetTeachersUseCase _getTeachersUseCase;
  List<Teacher> _teachers = [];
  bool _isLoading = false;
  String? _error;

  TeacherProvider() : _getTeachersUseCase = GetTeachersUseCase(TeacherRepositoryImpl());

  List<Teacher> get teachers => _teachers;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadTeachers() async {
    _setLoading(true);
    _clearError();

    final result = await _getTeachersUseCase();
    
    result.when(
      success: (teachers) {
        _teachers = teachers;
        notifyListeners();
      },
      error: (message) {
        _setError(message);
      },
    );

    _setLoading(false);
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _error = error;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
    notifyListeners();
  }
}
