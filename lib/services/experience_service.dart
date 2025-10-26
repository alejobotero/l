import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:elevate/models/experience.dart';

class ExperienceService {
  static const String _key = 'experience_data';

  Future<List<Experience>> getExperiences() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_key);
    if (data == null) {
      final experiences = _createSampleExperiences();
      await saveExperiences(experiences);
      return experiences;
    }
    try {
      final List<dynamic> decoded = json.decode(data);
      return decoded.map((item) => Experience.fromJson(item)).toList();
    } catch (e) {
      final experiences = _createSampleExperiences();
      await saveExperiences(experiences);
      return experiences;
    }
  }

  Future<void> saveExperiences(List<Experience> experiences) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, json.encode(experiences.map((e) => e.toJson()).toList()));
  }

  List<Experience> _createSampleExperiences() {
    final now = DateTime.now();
    return [
      Experience(
        id: '1',
        company: 'TechCorp Solutions',
        role: 'Senior Software Engineer',
        duration: '2021 - Present',
        responsibilities: [
          'Lead development of mobile applications serving 2M+ users',
          'Architect scalable cloud infrastructure on AWS',
          'Mentor junior developers and conduct code reviews',
          'Reduced application load time by 60% through optimization',
        ],
        createdAt: now,
        updatedAt: now,
      ),
      Experience(
        id: '2',
        company: 'InnovateLab',
        role: 'Full Stack Developer',
        duration: '2018 - 2021',
        responsibilities: [
          'Built and maintained web applications using React and Node.js',
          'Implemented CI/CD pipelines and automated testing',
          'Collaborated with design team to create intuitive user interfaces',
          'Improved system performance by 40% through database optimization',
        ],
        createdAt: now,
        updatedAt: now,
      ),
      Experience(
        id: '3',
        company: 'StartupHub',
        role: 'Software Developer',
        duration: '2016 - 2018',
        responsibilities: [
          'Developed RESTful APIs and backend services',
          'Created responsive web applications with modern frameworks',
          'Participated in agile development and sprint planning',
          'Contributed to open-source projects and technical documentation',
        ],
        createdAt: now,
        updatedAt: now,
      ),
    ];
  }
}
