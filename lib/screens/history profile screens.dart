import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app constants.dart';
import 'login screen.dart';

// ===== HISTORY SCREEN =====
class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  final _transactions = const [
    {'icon': '💸', 'name': 'Transfert – Mamadou D.', 'date': '18 avr · 14h32', 'amount': '-50 000 F', 'status': 'Succès', 'out': true},
    {'icon': '🌐', 'name': 'Internet 1Go MTN', 'date': '18 avr · 11h15', 'amount': '-2 500 F', 'status': 'Succès', 'out': true},
    {'icon': '📞', 'name': 'Crédit Appel Orange', 'date': '17 avr · 16h00', 'amount': '-1 000 F', 'status': 'Succès', 'out': true},
    {'icon': '💸', 'name': 'Transfert – Awa K.', 'date': '17 avr · 12h45', 'amount': '-25 000 F', 'status': 'Erreur', 'out': true},
    {'icon': '💰', 'name': 'Dépôt caisse', 'date': '17 avr · 09h00', 'amount': '+100 000 F', 'status': 'Succès', 'out': false},
    {'icon': '🌐', 'name': 'Internet 2Go MOOV', 'date': '16 avr · 18h20', 'amount': '-3 000 F', 'status': 'Succès', 'out': true},
    {'icon': '📞', 'name': 'Crédit Appel MTN', 'date': '16 avr · 10h00', 'amount': '-500 F', 'status': 'Succès', 'out': true},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text('Historique',
          style: TextStyle(color: AppColors.text, fontSize: 18, fontWeight: FontWeight.w700)),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.surface2,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                const Icon(Icons.filter_list_rounded, color: AppColors.muted, size: 16),
                const SizedBox(width: 4),
                Text('Filtrer', style: TextStyle(color: AppColors.muted, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _transactions.length,
        itemBuilder: (context, i) {
          final tx = _transactions[i];
          final isSuccess = tx['status'] == 'Succès';
          return Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.surface2,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                Container(
                  width: 42, height: 42,
                  decoration: BoxDecoration(
                    color: AppColors.accent.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(child: Text(tx['icon'] as String, style: const TextStyle(fontSize: 18))),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(tx['name'] as String,
                        style: const TextStyle(color: AppColors.text, fontSize: 13, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          Text(tx['date'] as String,
                            style: TextStyle(color: AppColors.muted, fontSize: 10)),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                            decoration: BoxDecoration(
                              color: (isSuccess ? AppColors.success : AppColors.error).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                color: (isSuccess ? AppColors.success : AppColors.error).withOpacity(0.3),
                              ),
                            ),
                            child: Text(tx['status'] as String,
                              style: TextStyle(
                                color: isSuccess ? AppColors.success : AppColors.error,
                                fontSize: 9, fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Text(tx['amount'] as String,
                  style: TextStyle(
                    color: (tx['out'] as bool) ? AppColors.error : AppColors.accent,
                    fontSize: 13, fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          )
          .animate(delay: Duration(milliseconds: i * 60))
          .fadeIn(duration: 300.ms)
          .slideX(begin: 0.1, end: 0);
        },
      ),
    );
  }
}

// ===== PROFILE SCREEN =====
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header profil
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF0D2E1E), AppColors.bg],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Column(
                  children: [
                    Container(
                      width: 80, height: 80,
                      decoration: BoxDecoration(
                        gradient: AppColors.gradientGreen,
                        shape: BoxShape.circle,
                        boxShadow: [BoxShadow(color: AppColors.accent.withOpacity(0.3), blurRadius: 20)],
                      ),
                      child: const Center(child: Text('👤', style: TextStyle(fontSize: 36))),
                    ),
                    const SizedBox(height: 12),
                    const Text('Cabine Hakimi', style: TextStyle(color: AppColors.text, fontSize: 18, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    Text('0544429070', style: TextStyle(color: AppColors.muted, fontSize: 13)),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                      decoration: BoxDecoration(
                        color: AppColors.accent.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.accent.withOpacity(0.3)),
                      ),
                      child: const Text('✅ Compte vérifié',
                        style: TextStyle(color: AppColors.accent, fontSize: 11, fontWeight: FontWeight.w600)),
                    ),
                  ],
                ),
              ).animate().fadeIn(),

              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    _section('Mon compte', [
                      _menuItem(Icons.person_outline_rounded, 'Informations personnelles', () {}),
                      _menuItem(Icons.security_rounded, 'Sécurité & Mot de passe', () {}),
                      _menuItem(Icons.notifications_outlined, 'Notifications', () {}),
                    ]),
                    const SizedBox(height: 16),
                    _section('Support', [
                      _menuItem(Icons.help_outline_rounded, 'Aide & FAQ', () {}),
                      _menuItem(Icons.phone_outlined, 'Contacter le support', () {}),
                      _menuItem(Icons.info_outline_rounded, 'À propos de l\'app', () {}),
                    ]),
                    const SizedBox(height: 16),

                    // Déconnexion
                    GestureDetector(
                      onTap: () async {
                        final prefs = await SharedPreferences.getInstance();
                        await prefs.clear();
                        if (context.mounted) {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(builder: (_) => const LoginScreen()),
                            (_) => false,
                          );
                        }
                      },
                      child: Container(
                        width: double.infinity, height: 50,
                        decoration: BoxDecoration(
                          color: AppColors.error.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.error.withOpacity(0.2)),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.logout_rounded, color: AppColors.error, size: 18),
                            SizedBox(width: 8),
                            Text('Se déconnecter',
                              style: TextStyle(color: AppColors.error, fontWeight: FontWeight.w700, fontSize: 14)),
                          ],
                        ),
                      ),
                    ).animate(delay: 400.ms).fadeIn(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _section(String title, List<Widget> items) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title, style: const TextStyle(color: AppColors.muted, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1)),
      const SizedBox(height: 10),
      Container(
        decoration: BoxDecoration(
          color: AppColors.surface2,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(children: items),
      ),
    ],
  );

  Widget _menuItem(IconData icon, String label, VoidCallback onTap) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.border))),
      child: Row(
        children: [
          Icon(icon, color: AppColors.muted, size: 18),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: const TextStyle(color: AppColors.text, fontSize: 13))),
          const Icon(Icons.chevron_right_rounded, color: AppColors.muted, size: 18),
        ],
      ),
    ),
  );
}
