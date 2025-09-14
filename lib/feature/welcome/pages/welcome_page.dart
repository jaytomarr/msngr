import 'package:flutter/material.dart';
import 'package:msngr/common/routes/routes.dart';
import 'package:msngr/common/widgets/custom_elevated_button.dart';
import 'package:msngr/feature/welcome/widgets/langauge_button.dart';
import 'package:msngr/feature/welcome/widgets/privacy_and_terms.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  navigateToLoginPage(context) {
    Navigator.of(
      context,
    ).pushNamedAndRemoveUntil(Routes.login, (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Theme.of(context).scaffoldBackgroundColor,
              Theme.of(context).primaryColor.withValues(alpha: 0.05),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                Spacer(flex: 3),
                // Welcome text
                Text(
                  'Welcome to MSNGR',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).textTheme.titleLarge?.color,
                    letterSpacing: 0.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 24),
                Text(
                  'Connect with friends and family\naround the world',
                  style: TextStyle(
                    fontSize: 18,
                    color: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.color?.withValues(alpha: 0.7),
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                Spacer(flex: 3),
                // Privacy and terms
                PrivacyAndTerms(),
                SizedBox(height: 32),
                // Main action button
                CustomElevatedButton(
                  onPressed: () => navigateToLoginPage(context),
                  text: 'AGREE AND CONTINUE',
                  icon: Icons.arrow_forward_rounded,
                ),
                SizedBox(height: 24),
                // Language button
                LanguageButton(),
                SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
