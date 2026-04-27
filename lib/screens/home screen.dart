import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app constants.dart';
import 'chat screen.dart';
import 'transfer screen.dart';
import 'history profile screens.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  String _userName = 'Utilisateur';

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _userName = prefs.getString('userName') ?? 'Utilisateur');
  }

  final _pages = const [
    _DashboardTab(),
    HistoryScreen(),
    ChatScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border(top: BorderSide(color: AppColors.border)),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, -5)),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _navItem(0, Icons.home_rounded, 'Accueil'),
                _navItem(1, Icons.receipt_long_rounded, 'Historique'),
                _navItem(2, Icons.smart_toy_rounded, 'IA Chat'),
                _navItem(3, Icons.person_rounded, 'Profil'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _navItem(int index, IconData icon, String label) {
    final isActive = _currentIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? AppColors.accent.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: isActive ? AppColors.accent : AppColors.muted, size: 22),
            const SizedBox(height: 3),
            Text(label,
              style: TextStyle(
                color: isActive ? AppColors.accent : AppColors.muted,
                fontSize: 10, fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ===== DASHBOARD TAB =====
class _DashboardTab extends StatelessWidget {
  const _DashboardTab();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: CustomScrollView(
        slivers: [
          // Header
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF0D2E1E), AppColors.bg],
                ),
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          // Avatar
                          Container(
                            width: 44, height: 44,
                            decoration: BoxDecoration(
                              gradient: AppColors.gradientGreen,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Center(child: Text('👤', style: TextStyle(fontSize: 20))),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Bonjour 👋',
                                  style: TextStyle(color: AppColors.muted, fontSize: 12)),
                                const Text('Bienvenue sur Cabine IA',
                                  style: TextStyle(color: AppColors.text, fontSize: 15, fontWeight: FontWeight.w700)),
                              ],
                            ),
                          ),
                          // Notif
                          Container(
                            width: 40, height: 40,
                            decoration: BoxDecoration(
                              color: AppColors.surface2,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: const Icon(Icons.notifications_rounded, color: AppColors.muted, size: 20),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ).animate().fadeIn(duration: 400.ms),
          ),

          // Carte solde
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: AppColors.gradientCard,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.accent.withOpacity(0.2),
                      blurRadius: 30, offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Chiffre du jour',
                          style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 12)),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text('Aujourd\'hui',
                            style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w600)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text('125 400 FCFA',
                      style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 4),
                    Text('↑ +12 300 F · 8 transactions',
                      style: TextStyle(color: Colors.white.withOpacity(0.75), fontSize: 12)),
                  ],
                ),
              ),
            ).animate(delay: 100.ms).fadeIn().slideY(begin: 0.2, end: 0),
          ),

          // Actions rapides
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(child: _QuickAction(
                    icon: '💸', label: 'Transfert',
                    color: AppColors.accent,
                    onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const TransferScreen())),
                  )),
                  const SizedBox(width: 10),
                  Expanded(child: _QuickAction(
                    icon: '🌐', label: 'Internet',
                    color: AppColors.accentBlue,
                    onTap: () {},
                  )),
                  const SizedBox(width: 10),
                  Expanded(child: _QuickAction(
                    icon: '📞', label: 'Appels',
                    color: AppColors.accentOrange,
                    onTap: () {},
                  )),
                ],
              ),
            ).animate(delay: 200.ms).fadeIn(),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 20)),

          // Stats
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(child: _StatCard(label: 'Transferts', value: '142', icon: '💸', up: true)),
                  const SizedBox(width: 10),
                  Expanded(child: _StatCard(label: 'Internet', value: '89', icon: '🌐', up: false)),
                  const SizedBox(width: 10),
                  Expanded(child: _StatCard(label: 'Appels', value: '56', icon: '📞', up: true)),
                ],
              ),
            ).animate(delay: 300.ms).fadeIn(),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 20)),

          // Transactions récentes
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Transactions récentes',
                    style: TextStyle(color: AppColors.text, fontSize: 15, fontWeight: FontWeight.w700)),
                  Text('Voir tout', style: TextStyle(color: AppColors.accent, fontSize: 13)),
                ],
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 12)),

          SliverList(
            delegate: SliverChildListDelegate([
              _TxItem(icon: '💸', name: 'Transfert – Mamadou D.', date: 'Aujourd\'hui · 14h32', amount: '-50 000 F', isOut: true),
              _TxItem(icon: '🌐', name: 'Internet 1Go MTN', date: 'Aujourd\'hui · 11h15', amount: '-2 500 F', isOut: true),
              _TxItem(icon: '📞', name: 'Crédit Appel Orange', date: 'Hier · 16h00', amount: '-1 000 F', isOut: true),
              _TxItem(icon: '💰', name: 'Dépôt caisse', date: 'Hier · 09h00', amount: '+100 000 F', isOut: false),
            ]),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final String icon, label;
  final Color color;
  final VoidCallback onTap;
  const _QuickAction({required this.icon, required this.label, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.surface2,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          children: [
            Text(icon, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 6),
            Text(label, style: TextStyle(color: AppColors.muted, fontSize: 11, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label, value, icon;
  final bool up;
  const _StatCard({required this.label, required this.value, required this.icon, required this.up});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(icon, style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(color: AppColors.text, fontSize: 20, fontWeight: FontWeight.w800)),
          const SizedBox(height: 2),
          Text(label, style: TextStyle(color: AppColors.muted, fontSize: 10)),
          const SizedBox(height: 4),
          Text(up ? '▲ +12%' : '▼ -4%',
            style: TextStyle(color: up ? AppColors.accent : AppColors.error, fontSize: 10, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _TxItem extends StatelessWidget {
  final String icon, name, date, amount;
  final bool isOut;
  const _TxItem({required this.icon, required this.name, required this.date, required this.amount, required this.isOut});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(
              color: AppColors.accent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(child: Text(icon, style: const TextStyle(fontSize: 18))),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(color: AppColors.text, fontSize: 13, fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text(date, style: TextStyle(color: AppColors.muted, fontSize: 10)),
              ],
            ),
          ),
          Text(amount,
            style: TextStyle(
              color: isOut ? AppColors.error : AppColors.accent,
              fontSize: 13, fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
