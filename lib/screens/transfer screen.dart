import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../constants/app constants.dart';

class TransferScreen extends StatefulWidget {
  const TransferScreen({super.key});

  @override
  State<TransferScreen> createState() => _TransferScreenState();
}

class _TransferScreenState extends State<TransferScreen> {
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();
  String _selectedNetwork = 'MTN';
  double _fees = 0;
  double _total = 0;

  final _networks = ['MTN', 'ORANGE', 'MOOV'];
  final _networkPrefixes = {'MTN': '05', 'ORANGE': '07', 'MOOV': '01'};
  final _networkColors = {
    'MTN': const Color(0xFFFFCC00),
    'ORANGE': const Color(0xFFFF6B00),
    'MOOV': const Color(0xFF0099FF),
  };

  void _calcFees() {
    final amount = double.tryParse(_amountCtrl.text.replaceAll(' ', '')) ?? 0;
    double fees = (amount * 0.02).clamp(100, 5000);
    setState(() {
      _fees = fees;
      _total = amount + fees;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.surface2,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.border),
            ),
            child: const Icon(Icons.arrow_back_rounded, color: AppColors.text, size: 20),
          ),
        ),
        title: const Text('Transfert d\'argent',
          style: TextStyle(color: AppColors.text, fontSize: 17, fontWeight: FontWeight.w700)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Réseau
            _card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _label('Réseau'),
                  const SizedBox(height: 10),
                  Row(
                    children: _networks.map((n) => Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedNetwork = n),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: _selectedNetwork == n
                              ? _networkColors[n]!.withOpacity(0.15)
                              : AppColors.surface2,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: _selectedNetwork == n ? _networkColors[n]! : AppColors.border,
                              width: _selectedNetwork == n ? 1.5 : 1,
                            ),
                          ),
                          child: Column(
                            children: [
                              Text(n, style: TextStyle(
                                color: _selectedNetwork == n ? _networkColors[n]! : AppColors.muted,
                                fontSize: 12, fontWeight: FontWeight.w700,
                              )),
                              Text(_networkPrefixes[n]!, style: TextStyle(
                                color: AppColors.muted.withOpacity(0.6), fontSize: 10,
                              )),
                            ],
                          ),
                        ),
                      ),
                    )).toList(),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 100.ms),

            const SizedBox(height: 12),

            // Bénéficiaire
            _card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _label('Bénéficiaire'),
                  const SizedBox(height: 10),
                  _input(_nameCtrl, 'Nom du bénéficiaire', Icons.person_rounded),
                  const SizedBox(height: 10),
                  _input(_phoneCtrl, '${_networkPrefixes[_selectedNetwork]}XXXXXXXX', Icons.phone_rounded,
                    keyboard: TextInputType.phone),
                ],
              ),
            ).animate().fadeIn(delay: 200.ms),

            const SizedBox(height: 12),

            // Montant
            _card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _label('Montant'),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(child: _input(_amountCtrl, 'Ex: 50 000', Icons.payments_rounded,
                        keyboard: TextInputType.number,
                        onChanged: (_) => _calcFees())),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                        decoration: BoxDecoration(
                          color: AppColors.accent.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.accent.withOpacity(0.3)),
                        ),
                        child: const Text('FCFA',
                          style: TextStyle(color: AppColors.accent, fontWeight: FontWeight.w700, fontSize: 13)),
                      ),
                    ],
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 300.ms),

            const SizedBox(height: 12),

            // Récap frais
            if (_total > 0)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.accent.withOpacity(0.06), AppColors.accentBlue.withOpacity(0.06)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.accent.withOpacity(0.15)),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 6, height: 6,
                          decoration: const BoxDecoration(color: AppColors.accent, shape: BoxShape.circle),
                        ),
                        const SizedBox(width: 6),
                        const Text('Calculé automatiquement par IA',
                          style: TextStyle(color: AppColors.accent, fontSize: 10, fontWeight: FontWeight.w600)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    _feeRow('Montant', '${_amountCtrl.text} FCFA'),
                    _feeRow('Frais (2%)', '${_fees.toStringAsFixed(0)} FCFA'),
                    const Divider(color: AppColors.border, height: 16),
                    _feeRow('Total à payer', '${_total.toStringAsFixed(0)} FCFA', isTotal: true),
                  ],
                ),
              ).animate().fadeIn(delay: 350.ms),

            const SizedBox(height: 20),

            // Bouton envoyer
            GestureDetector(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Transfert en cours de traitement...'),
                    backgroundColor: AppColors.accent,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                );
              },
              child: Container(
                width: double.infinity, height: 54,
                decoration: BoxDecoration(
                  gradient: AppColors.gradientGreen,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [BoxShadow(color: AppColors.accent.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 6))],
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Envoyer le transfert',
                      style: TextStyle(color: Colors.black, fontWeight: FontWeight.w700, fontSize: 15)),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward_rounded, color: Colors.black, size: 20),
                  ],
                ),
              ),
            ).animate(delay: 400.ms).fadeIn(),
          ],
        ),
      ),
    );
  }

  Widget _card({required Widget child}) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: AppColors.surface2,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: AppColors.border),
    ),
    child: child,
  );

  Widget _label(String text) => Text(text,
    style: const TextStyle(color: AppColors.muted, fontSize: 11, fontWeight: FontWeight.w600, letterSpacing: 0.5));

  Widget _input(TextEditingController ctrl, String hint, IconData icon,
      {TextInputType? keyboard, void Function(String)? onChanged}) {
    return TextField(
      controller: ctrl,
      keyboardType: keyboard,
      onChanged: onChanged,
      style: const TextStyle(color: AppColors.text, fontSize: 14),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: AppColors.muted.withOpacity(0.5)),
        prefixIcon: Icon(icon, color: AppColors.muted, size: 18),
        filled: true,
        fillColor: AppColors.surface.withOpacity(0.5),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.border)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.border)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.accent, width: 1.5)),
      ),
    );
  }

  Widget _feeRow(String key, String val, {bool isTotal = false}) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 3),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(key, style: TextStyle(
          color: isTotal ? AppColors.text : AppColors.muted,
          fontSize: isTotal ? 14 : 12,
          fontWeight: isTotal ? FontWeight.w700 : FontWeight.normal,
        )),
        Text(val, style: TextStyle(
          color: isTotal ? AppColors.accent : AppColors.text,
          fontSize: isTotal ? 15 : 12,
          fontWeight: FontWeight.w700,
        )),
      ],
    ),
  );
}
