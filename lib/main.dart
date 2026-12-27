import 'package:flutter/material.dart';
import 'theme/tiffin_theme.dart';
import 'screens/customer_screen.dart';
import 'screens/provider_screen.dart';

void main() {
  runApp(const TiffinApp());
}

class TiffinApp extends StatelessWidget {
  const TiffinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TiffinBook',
      theme: TiffinTheme.lightTheme,
      home: const RoleSelectionScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'TiffinBook',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: TiffinTheme.brand,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'Tiffin Delivery & Ledger System',
                style: TextStyle(
                  fontSize: 16,
                  color: TiffinTheme.inkSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ProviderScreen()),
                  );
                },
                child: const Text('Continue as Provider (Kitchen)'),
              ),
              const SizedBox(height: 16),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                  side: const BorderSide(color: TiffinTheme.brand),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CustomerScreen()),
                  );
                },
                child: const Text(
                  'Continue as Customer (Consumer)',
                  style: TextStyle(color: TiffinTheme.brand),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
