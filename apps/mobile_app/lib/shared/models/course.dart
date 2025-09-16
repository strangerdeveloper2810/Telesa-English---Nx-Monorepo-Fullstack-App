class Course {
  final int id;
  final String title;
  final String description;
  final String? image;
  final String level;
  final int duration;
  final double price;
  final String? category;
  final String? instructor;
  final double rating;
  final int totalStudents;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Course({
    required this.id,
    required this.title,
    required this.description,
    this.image,
    required this.level,
    required this.duration,
    required this.price,
    this.category,
    this.instructor,
    required this.rating,
    required this.totalStudents,
    this.createdAt,
    this.updatedAt,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      image: json['image'],
      level: json['level'] ?? 'beginner',
      duration: json['duration'] ?? 0,
      price: (json['price'] ?? 0.0).toDouble(),
      category: json['category'],
      instructor: json['instructor'],
      rating: (json['rating'] ?? 0.0).toDouble(),
      totalStudents: json['total_students'] ?? 0,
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
      'title': title,
      'description': description,
      'image': image,
      'level': level,
      'duration': duration,
      'price': price,
      'category': category,
      'instructor': instructor,
      'rating': rating,
      'total_students': totalStudents,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  Course copyWith({
    int? id,
    String? title,
    String? description,
    String? image,
    String? level,
    int? duration,
    double? price,
    String? category,
    String? instructor,
    double? rating,
    int? totalStudents,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Course(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      image: image ?? this.image,
      level: level ?? this.level,
      duration: duration ?? this.duration,
      price: price ?? this.price,
      category: category ?? this.category,
      instructor: instructor ?? this.instructor,
      rating: rating ?? this.rating,
      totalStudents: totalStudents ?? this.totalStudents,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
