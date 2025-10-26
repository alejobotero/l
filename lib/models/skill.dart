class Skill {
  final String id;
  final String name;
  final String category;
  final int proficiency;
  final DateTime createdAt;
  final DateTime updatedAt;

  Skill({
    required this.id,
    required this.name,
    required this.category,
    required this.proficiency,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'category': category,
    'proficiency': proficiency,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory Skill.fromJson(Map<String, dynamic> json) => Skill(
    id: json['id'] as String,
    name: json['name'] as String,
    category: json['category'] as String,
    proficiency: json['proficiency'] as int,
    createdAt: DateTime.parse(json['createdAt'] as String),
    updatedAt: DateTime.parse(json['updatedAt'] as String),
  );

  Skill copyWith({
    String? id,
    String? name,
    String? category,
    int? proficiency,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Skill(
    id: id ?? this.id,
    name: name ?? this.name,
    category: category ?? this.category,
    proficiency: proficiency ?? this.proficiency,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}
