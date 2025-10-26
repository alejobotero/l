import 'package:flutter/material.dart';
import 'package:elevate/models/profile.dart';
import 'package:elevate/models/skill.dart';
import 'package:elevate/models/project.dart';
import 'package:elevate/models/experience.dart';
import 'package:elevate/services/profile_service.dart';
import 'package:elevate/services/skill_service.dart';
import 'package:elevate/services/project_service.dart';
import 'package:elevate/services/experience_service.dart';
import 'package:elevate/widgets/section_title.dart';
import 'package:elevate/widgets/skill_chip.dart';
import 'package:elevate/widgets/project_card.dart';
import 'package:elevate/widgets/experience_card.dart';
import 'package:elevate/theme.dart';
import 'package:url_launcher/url_launcher.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Profile? profile;
  List<Skill> skills = [];
  List<Project> projects = [];
  List<Experience> experiences = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final profileService = ProfileService();
    final skillService = SkillService();
    final projectService = ProjectService();
    final experienceService = ExperienceService();

    final loadedProfile = await profileService.getProfile();
    final loadedSkills = await skillService.getSkills();
    final loadedProjects = await projectService.getProjects();
    final loadedExperiences = await experienceService.getExperiences();

    setState(() {
      profile = loadedProfile;
      skills = loadedSkills;
      projects = loadedProjects;
      experiences = loadedExperiences;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildAppBar(),
          SliverToBoxAdapter(child: _buildHeroSection()),
          SliverToBoxAdapter(child: _buildAboutSection()),
          SliverToBoxAdapter(child: _buildSkillsSection()),
          SliverToBoxAdapter(child: _buildProjectsSection()),
          SliverToBoxAdapter(child: _buildExperienceSection()),
          SliverToBoxAdapter(child: _buildContactSection()),
          const SliverToBoxAdapter(child: SizedBox(height: 60)),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor = isDark ? DarkModeColors.darkBorder : LightModeColors.lightBorder;

    return SliverAppBar(
      floating: true,
      snap: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      elevation: 0,
      title: Text('Portfolio', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 1, color: borderColor),
      ),
    );
  }

  Widget _buildHeroSection() {
    return Container(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: Image.asset(profile!.profileImage, width: 160, height: 160, fit: BoxFit.cover),
          ),
          const SizedBox(height: 24),
          Text(profile!.name, style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.bold), textAlign: TextAlign.center),
          const SizedBox(height: 8),
          Text(profile!.title, style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Theme.of(context).colorScheme.primary), textAlign: TextAlign.center),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.location_on, size: 16, color: Theme.of(context).colorScheme.secondary),
              const SizedBox(width: 4),
              Text(profile!.location, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Theme.of(context).colorScheme.secondary)),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _SocialButton(icon: Icons.code, url: profile!.socialLinks['github']!),
              const SizedBox(width: 12),
              _SocialButton(icon: Icons.work, url: profile!.socialLinks['linkedin']!),
              const SizedBox(width: 12),
              _SocialButton(icon: Icons.chat, url: profile!.socialLinks['twitter']!),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAboutSection() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? DarkModeColors.darkCardBackground : LightModeColors.lightCardBackground;
    final borderColor = isDark ? DarkModeColors.darkBorder : LightModeColors.lightBorder;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: bgColor,
        border: Border.all(color: borderColor, width: 1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(title: 'About Me'),
          const SizedBox(height: 16),
          Text(profile!.bio, style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.7)),
        ],
      ),
    );
  }

  Widget _buildSkillsSection() {
    final skillsByCategory = <String, List<Skill>>{};
    for (final skill in skills) {
      skillsByCategory.putIfAbsent(skill.category, () => []).add(skill);
    }

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(title: 'Skills', subtitle: 'Technologies and tools I work with'),
          const SizedBox(height: 24),
          ...skillsByCategory.entries.map((entry) => Padding(
            padding: const EdgeInsets.only(bottom: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(entry.key, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: entry.value.map((skill) => SkillChip(name: skill.name, proficiency: skill.proficiency)).toList(),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildProjectsSection() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(title: 'Featured Projects', subtitle: 'Some of my recent work'),
          const SizedBox(height: 24),
          ...projects.map((project) => Padding(
            padding: const EdgeInsets.only(bottom: 24),
            child: ProjectCard(project: project),
          )),
        ],
      ),
    );
  }

  Widget _buildExperienceSection() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(title: 'Work Experience', subtitle: 'My professional journey'),
          const SizedBox(height: 24),
          ...experiences.map((exp) => Padding(
            padding: const EdgeInsets.only(bottom: 24),
            child: ExperienceCard(experience: exp),
          )),
        ],
      ),
    );
  }

  Widget _buildContactSection() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? DarkModeColors.darkCardBackground : LightModeColors.lightCardBackground;
    final borderColor = isDark ? DarkModeColors.darkBorder : LightModeColors.lightBorder;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: bgColor,
        border: Border.all(color: borderColor, width: 1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(Icons.mail_outline, size: 48, color: Theme.of(context).colorScheme.primary),
          const SizedBox(height: 16),
          const SectionTitle(title: 'Get In Touch'),
          const SizedBox(height: 8),
          Text("Let's work together on your next project", style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Theme.of(context).colorScheme.secondary), textAlign: TextAlign.center),
          const SizedBox(height: 24),
          _ContactButton(
            icon: Icons.email,
            label: profile!.email,
            onTap: () async {
              final uri = Uri.parse('mailto:${profile!.email}');
              if (await canLaunchUrl(uri)) {
                await launchUrl(uri);
              }
            },
          ),
          const SizedBox(height: 12),
          _ContactButton(
            icon: Icons.phone,
            label: profile!.phone,
            onTap: () async {
              final uri = Uri.parse('tel:${profile!.phone}');
              if (await canLaunchUrl(uri)) {
                await launchUrl(uri);
              }
            },
          ),
        ],
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final IconData icon;
  final String url;

  const _SocialButton({required this.icon, required this.url});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor = isDark ? DarkModeColors.darkBorder : LightModeColors.lightBorder;

    return InkWell(
      onTap: () async {
        final uri = Uri.parse(url);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        }
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          border: Border.all(color: borderColor, width: 1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: Theme.of(context).colorScheme.primary, size: 24),
      ),
    );
  }
}

class _ContactButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ContactButton({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 12),
            Text(label, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}
