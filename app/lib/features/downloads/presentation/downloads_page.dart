import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class DownloadsPage extends StatelessWidget {
  const DownloadsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.netflixBlack,
      appBar: AppBar(
        backgroundColor: AppTheme.netflixBlack,
        title: const Text('Downloads', style: TextStyle(color: Colors.white)),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.download_for_offline, size: 64, color: AppTheme.netflixDarkGray),
            const SizedBox(height: 16),
            const Text('Baixe seus favoritos', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 32),
              child: Text(
                'Assista offline em qualquer lugar. Sem anúncios.',
                style: TextStyle(color: AppTheme.netflixLightGray, fontSize: 14),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(backgroundColor: AppTheme.netflixRed, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12)),
              child: const Text('Encontrar mais para baixar'),
            ),
          ],
        ),
      ),
    );
  }
}
