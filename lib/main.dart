import 'package:material_ui/material_ui.dart'; 
import 'screens/splash_screen.dart';

void main() {
  runApp(const NexusWorkApp());
}

class NexusWorkApp extends StatelessWidget {
  const NexusWorkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NexusWork',
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFC2410C)),
        useMaterial3: true,
      ),
    );
  }
}
