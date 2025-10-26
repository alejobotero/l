class Experience {
  final String id;
  final String company;
  final String role;
  final String duration;
  final List<String> responsibilities;
  final DateTime createdAt;
  final DateTime updatedAt;

  Experience({
    required this.id,
    required this.company,
    required this.role,
    required this.duration,
    required this.responsibilities,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'company': company,
    'role': role,
    'duration': duration,
    'responsibilities': responsibilities,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory Experience.fromJson(Map<String, dynamic> json) => Experience(
    id: json['id'] as String,
    company: json['company'] as String,
    role: json['role'] as String,
    duration: json['duration'] as String,
    responsibilities: List<String>.from(json['responsibilities'] as List),
    createdAt: DateTime.parse(json['createdAt'] as String),
    updatedAt: DateTime.parse(json['updatedAt'] as String),
  );

  Experience copyWith({
    String? id,
    String? company,
    String? role,
    String? duration,
    List<String>? responsibilities,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Experience(
    id: id ?? this.id,
    company: company ?? this.company,
    role: role ?? this.role,
    duration: duration ?? this.duration,
    responsibilities: responsibilities ?? this.responsibilities,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}
