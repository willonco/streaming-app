import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.netflixBlack,
      appBar: AppBar(
        backgroundColor: AppTheme.netflixBlack,
        title: const Text(
          'Perfil',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Profile header
            const CircleAvatar(
              radius: 50,
              backgroundColor: AppTheme.netflixRed,
              child: Icon(Icons.person, size: 50, color: Colors.white),
            ),
            const SizedBox(height: 16),
            const Text(
              'Usuário',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Plano Gratuito',
              style: TextStyle(
                color: AppTheme.netflixLightGray,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 32),
            
            // Menu items
            _ProfileMenuItem(
              icon: Icons.download,
              title: 'Downloads',
              onTap: () {},
            ),
            _ProfileMenuItem(
              icon: Icons.favorite,
              title: 'Minha Lista',
              onTap: () {},
            ),
            _ProfileMenuItem(
              icon: Icons.history,
              title: 'Histórico',
              onTap: () {},
            ),
            _ProfileMenuItem(
              icon: Icons.settings,
              title: 'Configurações',
              onTap: () {},
            ),
            const SizedBox(height: 24),
            const Divider(color: AppTheme.netflixDarkGray),
            const SizedBox(height: 24),
            _ProfileMenuItem(
              icon: Icons.logout,
              title: 'Sair',
              onTap: () {},
              isDestructive: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool isDestructive;

  const _ProfileMenuItem({
    required this.icon,
    required this.title,
    required this.onTap,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        icon,
        color: isDestructive ? Colors.red : Colors.white,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: isDestructive ? Colors.red : Colors.white,
        ),
      ),
      trailing: const Icon(
        Icons.chevron_right,
        color: AppTheme.netflixDarkGray,
      ),
      onTap: onTap,
    );
  }
}
