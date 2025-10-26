class Project {
  final String id;
  final String title;
  final String description;
  final List<String> techStack;
  final String imageUrl;
  final String? githubUrl;
  final String? liveUrl;
  final DateTime createdAt;
  final DateTime updatedAt;

  Project({
    required this.id,
    required this.title,
    required this.description,
    required this.techStack,
    required this.imageUrl,
    this.githubUrl,
    this.liveUrl,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'techStack': techStack,
    'imageUrl': imageUrl,
    'githubUrl': githubUrl,
    'liveUrl': liveUrl,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory Project.fromJson(Map<String, dynamic> json) => Project(
    id: json['id'] as String,
    title: json['title'] as String,
    description: json['description'] as String,
    techStack: List<String>.from(json['techStack'] as List),
    imageUrl: json['imageUrl'] as String,
    githubUrl: json['githubUrl'] as String?,
    liveUrl: json['liveUrl'] as String?,
    createdAt: DateTime.parse(json['createdAt'] as String),
    updatedAt: DateTime.parse(json['updatedAt'] as String),
  );

  Project copyWith({
    String? id,
    String? title,
    String? description,
    List<String>? techStack,
    String? imageUrl,
    String? githubUrl,
    String? liveUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Project(
    id: id ?? this.id,
    title: title ?? this.title,
    description: description ?? this.description,
    techStack: techStack ?? this.techStack,
    imageUrl: imageUrl ?? this.imageUrl,
    githubUrl: githubUrl ?? this.githubUrl,
    liveUrl: liveUrl ?? this.liveUrl,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}
