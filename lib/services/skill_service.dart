import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:elevate/models/skill.dart';

class SkillService {
  static const String _key = 'skills_data';

  Future<List<Skill>> getSkills() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_key);
    if (data == null) {
      final skills = _createSampleSkills();
      await saveSkills(skills);
      return skills;
    }
    try {
      final List<dynamic> decoded = json.decode(data);
      return decoded.map((item) => Skill.fromJson(item)).toList();
    } catch (e) {
      final skills = _createSampleSkills();
      await saveSkills(skills);
      return skills;
    }
  }

  Future<void> saveSkills(List<Skill> skills) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, json.encode(skills.map((s) => s.toJson()).toList()));
  }

  List<Skill> _createSampleSkills() {
    final now = DateTime.now();
    return [
      Skill(id: '1', name: 'Flutter', category: 'Mobile', proficiency: 95, createdAt: now, updatedAt: now),
      Skill(id: '2', name: 'Dart', category: 'Mobile', proficiency: 95, createdAt: now, updatedAt: now),
      Skill(id: '3', name: 'React', category: 'Frontend', proficiency: 90, createdAt: now, updatedAt: now),
      Skill(id: '4', name: 'TypeScript', category: 'Frontend', proficiency: 90, createdAt: now, updatedAt: now),
      Skill(id: '5', name: 'Node.js', category: 'Backend', proficiency: 85, createdAt: now, updatedAt: now),
      Skill(id: '6', name: 'Python', category: 'Backend', proficiency: 80, createdAt: now, updatedAt: now),
      Skill(id: '7', name: 'AWS', category: 'Cloud', proficiency: 85, createdAt: now, updatedAt: now),
      Skill(id: '8', name: 'Docker', category: 'DevOps', proficiency: 80, createdAt: now, updatedAt: now),
      Skill(id: '9', name: 'PostgreSQL', category: 'Database', proficiency: 85, createdAt: now, updatedAt: now),
      Skill(id: '10', name: 'MongoDB', category: 'Database', proficiency: 80, createdAt: now, updatedAt: now),
      Skill(id: '11', name: 'GraphQL', category: 'API', proficiency: 85, createdAt: now, updatedAt: now),
      Skill(id: '12', name: 'REST API', category: 'API', proficiency: 95, createdAt: now, updatedAt: now),
    ];
  }
}
