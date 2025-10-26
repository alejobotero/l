import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:elevate/models/project.dart';

class ProjectService {
  static const String _key = 'projects_data';

  Future<List<Project>> getProjects() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_key);
    if (data == null) {
      final projects = _createSampleProjects();
      await saveProjects(projects);
      return projects;
    }
    try {
      final List<dynamic> decoded = json.decode(data);
      return decoded.map((item) => Project.fromJson(item)).toList();
    } catch (e) {
      final projects = _createSampleProjects();
      await saveProjects(projects);
      return projects;
    }
  }

  Future<void> saveProjects(List<Project> projects) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, json.encode(projects.map((p) => p.toJson()).toList()));
  }

  List<Project> _createSampleProjects() {
    final now = DateTime.now();
    return [
      Project(
        id: '1',
        title: 'HealthTrack Mobile App',
        description: 'A comprehensive health tracking application built with Flutter, featuring real-time fitness monitoring, nutrition logging, and AI-powered health insights. Integrated with wearable devices and cloud sync.',
        techStack: ['Flutter', 'Firebase', 'TensorFlow Lite', 'REST API'],
        imageUrl: 'assets/images/Mobile_App_Development_null_1761503285438.jpg',
        githubUrl: 'https://github.com/alexmorgan/healthtrack',
        liveUrl: 'https://healthtrack.app',
        createdAt: now,
        updatedAt: now,
      ),
      Project(
        id: '2',
        title: 'Enterprise Dashboard',
        description: 'Modern analytics dashboard for enterprise clients with real-time data visualization, customizable widgets, and comprehensive reporting features. Handles millions of data points efficiently.',
        techStack: ['React', 'TypeScript', 'D3.js', 'Node.js', 'PostgreSQL'],
        imageUrl: 'assets/images/Web_Application_Dashboard_null_1761503286050.jpg',
        githubUrl: 'https://github.com/alexmorgan/enterprise-dashboard',
        createdAt: now,
        updatedAt: now,
      ),
      Project(
        id: '3',
        title: 'Cloud Infrastructure Platform',
        description: 'Scalable cloud infrastructure management platform with automated deployment, monitoring, and cost optimization. Supports multi-cloud environments and containerized applications.',
        techStack: ['Python', 'AWS', 'Kubernetes', 'Terraform', 'GraphQL'],
        imageUrl: 'assets/images/Cloud_Computing_Technology_null_1761503287007.jpg',
        githubUrl: 'https://github.com/alexmorgan/cloud-platform',
        createdAt: now,
        updatedAt: now,
      ),
      Project(
        id: '4',
        title: 'AI Content Generator',
        description: 'Machine learning powered content generation tool that creates high-quality marketing copy, blog posts, and social media content. Features fine-tuned language models and custom training capabilities.',
        techStack: ['Python', 'TensorFlow', 'FastAPI', 'React', 'MongoDB'],
        imageUrl: 'assets/images/AI_Machine_Learning_null_1761503287883.jpg',
        githubUrl: 'https://github.com/alexmorgan/ai-content-gen',
        liveUrl: 'https://aicontentgen.io',
        createdAt: now,
        updatedAt: now,
      ),
    ];
  }
}
