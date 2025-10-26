import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:elevate/models/profile.dart';

class ProfileService {
  static const String _key = 'profile_data';

  Future<Profile?> getProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_key);
    if (data == null) {
      final profile = _createSampleProfile();
      await saveProfile(profile);
      return profile;
    }
    try {
      return Profile.fromJson(json.decode(data));
    } catch (e) {
      final profile = _createSampleProfile();
      await saveProfile(profile);
      return profile;
    }
  }

  Future<void> saveProfile(Profile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, json.encode(profile.toJson()));
  }

  Profile _createSampleProfile() => Profile(
    id: '1',
    name: 'Alex Morgan',
    title: 'Senior Software Engineer',
    bio: 'Passionate software engineer with 8+ years of experience building scalable web and mobile applications. Specialized in full-stack development, cloud architecture, and leading high-performing engineering teams. I love solving complex problems and creating elegant solutions that make a real impact.',
    email: 'alex.morgan@example.com',
    phone: '+1 (555) 123-4567',
    location: 'San Francisco, CA',
    profileImage: 'assets/images/Software_Developer_Professional_null_1761503284792.jpg',
    socialLinks: {
      'github': 'https://github.com/alexmorgan',
      'linkedin': 'https://linkedin.com/in/alexmorgan',
      'twitter': 'https://twitter.com/alexmorgan',
    },
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );
}
