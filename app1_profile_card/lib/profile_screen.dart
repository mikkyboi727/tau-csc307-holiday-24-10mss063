import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.isDark, required this.onToggle});
  final bool isDark;
  final ValueChanged<bool> onToggle;

  static const name = 'Ademola Michael Olayinka';
  static const details = {
    'Matric no.': '24/10MSS063',
    'Department': 'Software Engineering',
    'Level': '300',
  };
  static const bio =
      'I am Ademola Michael, a passionate Software Engineering student at Thomas Adewumi University (TAU), with a strong interest in technology, software development, and innovation. I enjoy learning new programming skills, building creative digital solutions, and exploring opportunities to grow as a developer. I am also interested in backend development and continuously improving my technical skills.';
  static const contacts = [
    (Icons.email, 'Email', 'michaelademola2024@gmail.com'),
    (Icons.phone, 'Phone', '07025319201'),
    (Icons.code, 'GitHub', '@mikkyboi727'),
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Student ID'), actions: [
        Icon(isDark ? Icons.dark_mode : Icons.light_mode),
        Switch(value: isDark, onChanged: onToggle),
        const SizedBox(width: 8),
      ]),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(children: [
                Card(
                  color: scheme.primaryContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(children: [
                      CircleAvatar(
                        radius: 52,
                        backgroundColor: scheme.primary,
                        child: Icon(Icons.person,
                            size: 60, color: scheme.onPrimary),
                      ),
                      const SizedBox(height: 16),
                      Text(name,
                          style: text.headlineSmall,
                          textAlign: TextAlign.center),
                      const Divider(height: 32),
                      for (final d in details.entries)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(children: [
                            Text(d.key, style: text.labelLarge),
                            const SizedBox(width: 16),
                            Expanded(
                                child: Text(d.value, textAlign: TextAlign.end)),
                          ]),
                        ),
                      const SizedBox(height: 16),
                      const Text(bio, textAlign: TextAlign.center),
                    ]),
                  ),
                ),
                for (final (icon, label, value) in contacts)
                  Card(
                    child: ListTile(
                        leading: Icon(icon),
                        title: Text(value),
                        subtitle: Text(label)),
                  ),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
