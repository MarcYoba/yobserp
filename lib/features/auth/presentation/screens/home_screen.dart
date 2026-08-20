import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0F1E36),
              Color(0xFF080F1E),
              Color(0xFF04070D),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 30.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Notre vision : Une horlogerie infaillible\nau service du bureau',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w300,
                    color: Colors.white,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 30),
                Expanded(
                  child: GridView.count(
                    crossAxisCount: MediaQuery.of(context).size.width > 700 ? 2 : 1,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 20,
                    childAspectRatio: 2.2,
                    children: const [
                      FeatureCard(
                        icon: Icons.shield_outlined,
                        title: 'Fiabilité absolue',
                        points: [
                          'Écart de caisse = 0 garanti en fin de séance.',
                          'Comptabilité en partie double intraitable.',
                          'Valorisation instantanée et exacte de chaque part.',
                        ],
                      ),
                      FeatureCard(
                        icon: Icons.settings_suggest_outlined,
                        title: 'Automatisation métier',
                        points: [
                          'Application à 100 % de nos règles (pénalités, cascades d\'imputation).',
                          'Détection automatique des défauts.',
                          'La machine calcule, le bureau valide.',
                        ],
                      ),
                      FeatureCard(
                        icon: Icons.access_time,
                        title: 'Sécurité des séances',
                        points: [
                          'Une clôture mensuelle bouclée en 30 minutes chrono.',
                          'Gestion fluide des suppléances en cas d\'absence.',
                        ],
                      ),
                      FeatureCard(
                        icon: Icons.smartphone_outlined,
                        title: 'Autonomie des membres',
                        points: [
                          'Chaque membre connaît sa situation au franc près.',
                          'Anticipation totale sans solliciter le Trésorier.',
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final List<String> points;

  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
    required this.points,
  });

  @override
  Widget build(BuildContext context) {
    const goldColor = Color(0xFFD4AF37);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: goldColor.withValues(alpha: 0.4),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: goldColor.withValues(alpha: 0.1),
            ),
            child: Icon(
              icon,
              size: 40,
              color: goldColor,
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: goldColor,
                  ),
                ),
                const SizedBox(height: 10),
                // Génération des puces avec une Column simple
                ...points.map(
                  (point) => Padding(
                    padding: const EdgeInsets.only(bottom: 6.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          '• ',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            point,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                              height: 1.3,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}