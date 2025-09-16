class Teacher {
  final int id;
  final String name;
  final String email;
  final String? avatar;
  final String? bio;
  final String? specialties;
  final double rating;
  final int totalStudents;
  final int totalLessons;
  final String? experience;
  final String? education;
  final String? languages;
  final String? availability;
  final double? hourlyRate;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Teacher({
    required this.id,
    required this.name,
    required this.email,
    this.avatar,
    this.bio,
    this.specialties,
    required this.rating,
    required this.totalStudents,
    required this.totalLessons,
    this.experience,
    this.education,
    this.languages,
    this.availability,
    this.hourlyRate,
    this.createdAt,
    this.updatedAt,
  });

  factory Teacher.fromJson(Map<String, dynamic> json) {
    return Teacher(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      avatar: json['avatar'],
      bio: json['bio'],
      specialties: json['specialties'],
      rating: (json['rating'] ?? 0.0).toDouble(),
      totalStudents: json['total_students'] ?? 0,
      totalLessons: json['total_lessons'] ?? 0,
      experience: json['experience'],
      education: json['education'],
      languages: json['languages'],
      availability: json['availability'],
      hourlyRate: json['hourly_rate']?.toDouble(),
      createdAt: json['created_at'] != null 
          ? DateTime.parse(json['created_at']) 
          : null,
      updatedAt: json['updated_at'] != null 
          ? DateTime.parse(json['updated_at']) 
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'avatar': avatar,
      'bio': bio,
      'specialties': specialties,
      'rating': rating,
      'total_students': totalStudents,
      'total_lessons': totalLessons,
      'experience': experience,
      'education': education,
      'languages': languages,
      'availability': availability,
      'hourly_rate': hourlyRate,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  Teacher copyWith({
    int? id,
    String? name,
    String? email,
    String? avatar,
    String? bio,
    String? specialties,
    double? rating,
    int? totalStudents,
    int? totalLessons,
    String? experience,
    String? education,
    String? languages,
    String? availability,
    double? hourlyRate,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Teacher(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatar: avatar ?? this.avatar,
      bio: bio ?? this.bio,
      specialties: specialties ?? this.specialties,
      rating: rating ?? this.rating,
      totalStudents: totalStudents ?? this.totalStudents,
      totalLessons: totalLessons ?? this.totalLessons,
      experience: experience ?? this.experience,
      education: education ?? this.education,
      languages: languages ?? this.languages,
      availability: availability ?? this.availability,
      hourlyRate: hourlyRate ?? this.hourlyRate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
