
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StartPage extends StatelessWidget {
  const StartPage({super.key});

  static const Color navy = Color(0xFF061D30);
  static const Color teal = Color(0xFF16B9B0);
  static const Color background = Color(0xFFEAF2F5);

  static const List<_CalculationItem> calculations = [
    _CalculationItem(
      title: 'Isı Pompası',
      description: 'Isı pompası sistem hesaplamaları',
      icon: Icons.thermostat_rounded,
    ),
    _CalculationItem(
      title: 'Kombi',
      description: 'Kombi kapasite hesaplamaları',
      icon: Icons.local_fire_department_rounded,
    ),
    _CalculationItem(
      title: 'Merkezi Kazan Sistemi',
      description: 'Merkezi ısıtma sistemi hesaplamaları',
      icon: Icons.factory_rounded,
    ),
    _CalculationItem(
      title: 'Radyatör',
      description: 'Radyatör ve ısı ihtiyacı hesaplamaları',
      icon: Icons.radar_rounded,
    ),
    _CalculationItem(
      title: 'Yerden Isıtma',
      description: 'Yerden ısıtma sistemi hesaplamaları',
      icon: Icons.grid_view_rounded,
    ),
    _CalculationItem(
      title: 'Boru Çapı Hesabı',
      description: 'Tesisat borusu boyutlandırma',
      icon: Icons.device_hub_rounded,
    ),
  ];

  void _openCalculation(BuildContext context, String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '$title modülü hazırlanıyor.',
          style: GoogleFonts.inter(fontWeight: FontWeight.w600),
        ),
        behavior: SnackBarBehavior.floating,
        backgroundColor: navy,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalPadding =
                constraints.maxWidth > 650 ? 48.0 : 22.0;

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: ListView(
                  padding: EdgeInsets.fromLTRB(
                    horizontalPadding,
                    30,
                    horizontalPadding,
                    24,
                  ),
                  children: [
                    Center(
                      child: Image.asset(
                        'assets/vektor/logo.png',
                        height: 48,
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) {
                          return Text(
                            'VEKTOR',
                            style: GoogleFonts.inter(
                              color: navy,
                              fontSize: 27,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 3,
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 38),

                    ...calculations.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 13),
                        child: _CalculationCard(
                          item: item,
                          onTap: () {
                            _openCalculation(context, item.title);
                          },
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    Center(
                      child: Text(
                        'VEKTOR - by Karadeniz Mekanik',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          color: const Color(0xFF82939C),
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _CalculationItem {
  final String title;
  final String description;
  final IconData icon;

  const _CalculationItem({
    required this.title,
    required this.description,
    required this.icon,
  });
}

class _CalculationCard extends StatelessWidget {
  final _CalculationItem item;
  final VoidCallback onTap;

  const _CalculationCard({
    required this.item,
    required this.onTap,
  });

  static const Color navy = Color(0xFF061D30);
  static const Color teal = Color(0xFF16B9B0);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(17),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(17),
        child: Container(
          constraints: const BoxConstraints(minHeight: 88),
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 15,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(17),
            border: Border.all(
              color: const Color(0xFFDCE8EC),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: navy.withValues(alpha: 0.035),
                blurRadius: 14,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF7F6),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(
                  item.icon,
                  color: teal,
                  size: 25,
                ),
              ),
              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      item.title,
                      style: GoogleFonts.inter(
                        color: navy,
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.35,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.description,
                      style: GoogleFonts.inter(
                        color: const Color(0xFF82919A),
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              const Icon(
                Icons.arrow_forward_ios_rounded,
                color: teal,
                size: 15,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
