import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/constants/app_constants.dart';
import '../../data/models/simulation_model.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [AppColors.primary, AppColors.secondary]),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text('🧠', style: TextStyle(fontSize: 20)),
            ),
            const SizedBox(width: 12),
            const Text('SimulateAI'),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.help_outline), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primary.withOpacity(0.3), AppColors.secondary.withOpacity(0.3)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.primary.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Text('🔮', style: TextStyle(fontSize: 32)),
                      SizedBox(width: 12),
                      Text('See the Future', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Make better decisions with AI-powered multi-agent simulations',
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('Start New Simulation'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            // Quick Start Templates
            Text('Quick Start', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 12),
            SizedBox(
              height: 140,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: PrebuiltScenarios.scenarios.length,
                itemBuilder: (context, index) {
                  final scenario = PrebuiltScenarios.scenarios[index];
                  return Container(
                    width: 200,
                    margin: const EdgeInsets.only(right: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(_getEmoji(index), style: const TextStyle(fontSize: 28)),
                        const Spacer(),
                        Text(scenario['title']!, style: const TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 4),
                        Text(scenario['category']!, style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
            
            // How It Works
            Text('How It Works', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 12),
            _buildStepCard('1', 'Define Your Scenario', 'Set up the decision or story context', Icons.edit_note),
            _buildStepCard('2', 'Add AI Agents', 'Create personalities that will interact', Icons.group),
            _buildStepCard('3', 'Run Simulation', 'Let agents interact and explore outcomes', Icons.play_circle),
            _buildStepCard('4', 'Review Results', 'See predictions and insights', Icons.analytics),
            const SizedBox(height: 24),
            
            // Stats
            Text('Your Simulations', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 12),
            Row(
              children: [
                _buildStatCard('12', 'Total', AppColors.primary),
                _buildStatCard('3', 'Running', AppColors.warning),
                _buildStatCard('9', 'Completed', AppColors.success),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  String _getEmoji(int index) {
    const emojis = ['💼', '❤️', '🚀', '⚔️', '🌍'];
    return emojis[index % emojis.length];
  }
  
  Widget _buildStepCard(String num, String title, String desc, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.2), shape: BoxShape.circle),
            child: Center(child: Text(num, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary))),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
                Text(desc, style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
              ],
            ),
          ),
          Icon(icon, color: AppColors.textMuted),
        ],
      ),
    );
  }
  
  Widget _buildStatCard(String value, String label, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(12)),
        child: Column(
          children: [
            Text(value, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: color)),
            Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
          ],
        ),
      ),
    );
  }
}
