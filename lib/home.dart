import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // nggak perlu AppBar, kita pakai layout custom
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFB1DAFA), Colors.white],
              ),
            ),
            child: SafeArea(
              child: SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ===== LOGO =====
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 8,
                        ),
                        child: Image.asset(
                          'assets/images/logo.png',
                          height: 35,
                        ),
                      ),
                      SizedBox(height: 30),
                      // ===== WELCOME TEXT =====
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Welcome back',
                              style: GoogleFonts.poppins(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 16),

                            // ===== PROFILE CARD =====
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: const Color(0xffCBE6FC),
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.08),
                                    blurRadius: 14,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Avatar / icon profile
                                  Container(
                                    margin: EdgeInsets.only(top: 5),
                                    width: 60,
                                    height: 60,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFFD36E),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Icon(
                                      Icons.person,
                                      size: 40,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(width: 16),

                                  // Detail user
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        _buildProfileRow(
                                          label: 'Nama',
                                          value: 'Kusno',
                                        ),
                                        _buildProfileRow(
                                          label: 'Nomor Induk',
                                          value: '21832032',
                                        ),
                                        _buildProfileRow(
                                          label: 'No Truk',
                                          value: 'H 123 SE',
                                        ),
                                        _buildProfileRow(
                                          label: 'Email',
                                          value: 'kusno@pertamina.co.id',
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 24),

                            Text(
                              'Menu',
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 12),
                          ],
                        ),
                      ),

                      // ===== GRID MENU =====
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: GridView.count(
                          crossAxisCount: 4,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 16,
                          children: [
                            _buildMenuItem(
                              icon: Icons.local_shipping_outlined,
                              label: 'Pengiriman',
                              onTap: () {},
                            ),
                            _buildMenuItem(
                              icon: Icons.history,
                              label: 'Histori',
                              onTap: () {},
                            ),
                            _buildMenuItem(
                              icon: Icons.search,
                              label: 'Inspeksi',
                              onTap: () {},
                            ),
                            _buildMenuItem(
                              icon: Icons.person_outline,
                              label: 'Profile',
                              onTap: () {},
                            ),
                            _buildMenuItem(
                              icon: Icons.calendar_today_outlined,
                              label: 'Jadwal',
                              onTap: () {},
                            ),
                            _buildMenuItem(
                              icon: Icons.history_edu_outlined,
                              label: 'Histori',
                              onTap: () {},
                            ),
                            _buildMenuItem(
                              icon: Icons.settings_outlined,
                              label: 'Pengaturan',
                              onTap: () {},
                            ),
                            _buildMenuItem(
                              icon: Icons.logout,
                              label: 'Keluar',
                              onTap: () {
                                // TODO: logout / kembali ke login
                              },
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      // ===== GAMBAR BAWAH =====
                      Image.asset(
                        'assets/images/gambar.png',
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProfileRow({required String label, required String value}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          SizedBox(
            width: 90,
            child: Text(
              '$label',
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Text(':  ', style: GoogleFonts.poppins(fontSize: 12)),
          Expanded(
            child: Text(
              value,
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 26, color: const Color(0xFF78A6C9)),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
