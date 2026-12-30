import 'package:material_ui/material_ui.dart';

import '../../constants/app_colors.dart';

class FindWorkPage extends StatelessWidget {
  const FindWorkPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Projects picked for you',
          style: TextStyle(
            color: AppColors.textDark,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Browse recent opportunities from across Nepal.',
          style: TextStyle(color: AppColors.textGrey),
        ),
        const SizedBox(height: 16),
        const _OpportunityCard(
          title: 'Mobile app UI redesign',
          client: 'Kantipur Tech',
          location: 'Kathmandu · Hybrid',
          budget: 'NPR 45,000',
          skills: ['UI/UX', 'Figma', 'Mobile'],
          description: 'Refresh the core screens of a local services app.',
        ),
        const _OpportunityCard(
          title: 'Flutter developer for delivery app',
          client: 'Himalayan Eats',
          location: 'Remote · Nepal',
          budget: 'NPR 80,000',
          skills: ['Flutter', 'Firebase', 'Dart'],
          description: 'Build customer and order-tracking features.',
        ),
        const _OpportunityCard(
          title: 'Business website and landing page',
          client: 'North Peak Studio',
          location: 'Lalitpur · Remote',
          budget: 'NPR 25,000',
          skills: ['Web design', 'Responsive', 'SEO'],
          description: 'Create a polished website for a growing studio.',
        ),
      ],
    );
  }
}

class _OpportunityCard extends StatelessWidget {
  const _OpportunityCard({
    required this.title,
    required this.client,
    required this.location,
    required this.budget,
    required this.skills,
    required this.description,
  });

  final String title;
  final String client;
  final String location;
  final String budget;
  final List<String> skills;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.fieldFill,
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: AppColors.textDark,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(client, style: const TextStyle(color: AppColors.textGrey)),
            const SizedBox(height: 12),
            Text(
              description,
              style: const TextStyle(color: AppColors.textDark),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: skills
                  .map(
                    (skill) => Chip(
                      label: Text(skill),
                      visualDensity: VisualDensity.compact,
                      backgroundColor: Colors.white,
                    ),
                  )
                  .toList(),
            ),
            const Divider(height: 20),
            Row(
              children: [
                const Icon(
                  Icons.location_on_outlined,
                  size: 16,
                  color: AppColors.textGrey,
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    location,
                    style: const TextStyle(color: AppColors.textGrey),
                  ),
                ),
                Text(
                  budget,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
