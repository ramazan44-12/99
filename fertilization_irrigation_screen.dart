import 'package:flutter/material.dart';

class FertilizationIrrigationScreen extends StatelessWidget {
  const FertilizationIrrigationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gübreleme ve Sulama Rehberi'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _tipCard(
              context,
              icon: Icons.grass,
              title: 'Toprak Analizi Önce Gelir',
              content:
                  'Gübreleme planına başlamadan önce toprak analizi yaptırın. Organik madde, pH ve besin elementleri dengesi uygulama dozunu belirler.',
              color: Theme.of(context).colorScheme.primary,
            ),
            _tipCard(
              context,
              icon: Icons.waves_outlined,
              title: 'Sulama Zamanlama',
              content:
                  'Erken sabah veya akşam saatlerinde sulama yapın. Güneş altında sulama buharlaşmayı artırır, verimi düşürür.',
              color: Colors.blue,
            ),
            _tipCard(
              context,
              icon: Icons.energy_savings_leaf_outlined,
              title: 'Azot-Fosfor-Potasyum Dengesini Kurun',
              content:
                  'Tahıllarda çıkış döneminde azot, kök gelişimi için ekim öncesi fosfor, dane dönemi için potasyum desteği önerilir.',
              color: Colors.orange,
            ),
            _tipCard(
              context,
              icon: Icons.tips_and_updates_outlined,
              title: 'Mahsule Özel Öneriler',
              content:
                  'Buğday: Kardeşlenme öncesi azot uygulayın.\nMısır: Damla sulama ile kademeli azot uygulaması yapın.\nAyçiçeği: Potasyum ve kalsiyum takviyesi yağ verimini destekler.',
              color: Theme.of(context).colorScheme.tertiary,
            ),
            const SizedBox(height: 8),
            Text(
              'Not: Bu rehber genel tavsiyeler içerir. Bölgesel iklim ve toprak koşulları için müdürlüğümüz danışmanlarına başvurun.',
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7)),
            )
          ],
        ),
      ),
    );
  }

  Widget _tipCard(BuildContext context, {required IconData icon, required String title, required String content, required Color color}) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color),
              const SizedBox(width: 8),
              Expanded(
                child: Text(title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: color,
                          fontWeight: FontWeight.bold,
                        )),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(content, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}
