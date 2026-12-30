import 'package:material_ui/material_ui.dart';

import '../../constants/app_colors.dart';

class DashboardHomePage extends StatelessWidget {
  const DashboardHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Welcome back!',
          style: TextStyle(
            color: AppColors.textDark,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        const Text('Demo data', style: TextStyle(color: AppColors.textGrey)),
        const SizedBox(height: 20),
        Card(
          color: AppColors.fieldFill,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Work overview',
                  style: TextStyle(
                    color: AppColors.textDark,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _DashboardMetric(label: 'Active', value: '3'),
                    _DashboardMetric(label: 'Completed', value: '8'),
                    _DashboardMetric(label: 'Messages', value: '2'),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          'Recent projects',
          style: TextStyle(
            color: AppColors.textDark,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Card(
          color: AppColors.fieldFill,
          child: Column(
            children: const [
              ListTile(
                leading: Icon(Icons.phone_android, color: AppColors.primary),
                title: Text('Mobile app design'),
                subtitle: Text('In progress · Updated today'),
              ),
              Divider(height: 1),
              ListTile(
                leading: Icon(Icons.web, color: AppColors.primary),
                title: Text('Website redesign'),
                subtitle: Text('Review needed · Updated yesterday'),
              ),
              Divider(height: 1),
              ListTile(
                leading: Icon(Icons.cloud_outlined, color: AppColors.primary),
                title: Text('Cloud setup'),
                subtitle: Text('Completed · Updated this week'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DashboardMetric extends StatelessWidget {
  const _DashboardMetric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: AppColors.primary,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: const TextStyle(color: AppColors.textGrey, fontSize: 12),
        ),
      ],
    );
  }
}
