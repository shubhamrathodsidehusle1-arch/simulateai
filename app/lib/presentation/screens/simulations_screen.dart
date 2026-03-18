import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/constants/app_constants.dart';
import '../../data/models/simulation_model.dart';

class SimulationsScreen extends StatelessWidget {
  const SimulationsScreen({super.key});

  // Mock data
  final List<Simulation> _simulations = [
    Simulation(
      id: '1', userId: 'user1', title: 'Career Choice: Startup vs FAANG',
      description: 'Compare outcomes of joining startup vs big tech', category: 'Decision Making',
      status: SimulationStatuses.completed, agentCount: 8, stepsCompleted: 10, totalSteps: 10,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    Simulation(
      id: '2', userId: 'user1', title: 'Product Launch Strategy',
      description: 'Simulate different go-to-market approaches', category: 'Business Scenario',
      status: SimulationStatuses.running, agentCount: 12, stepsCompleted: 6, totalSteps: 10,
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
    ),
    Simulation(
      id: '3', userId: 'user1', title: 'Fantasy Quest Outcome',
      description: 'Explore branching story paths', category: 'Game RPG',
      status: SimulationStatuses.pending, agentCount: 5, stepsCompleted: 0, totalSteps: 10,
      createdAt: DateTime.now().subtract(const Duration(hours: 1)),
    ),
    Simulation(
      id: '4', userId: 'user1', title: 'City Relocation Decision',
      description: 'What if I moved to another city?', category: 'What If',
      status: SimulationStatuses.completed, agentCount: 6, stepsCompleted: 10, totalSteps: 10,
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Simulations')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _simulations.length,
        itemBuilder: (context, index) {
          final sim = _simulations[index];
          return _buildSimulationCard(context, sim);
        },
      ),
    );
  }

  Widget _buildSimulationCard(BuildContext context, Simulation sim) {
    Color statusColor;
    String statusIcon;
    
    switch (sim.status) {
      case SimulationStatuses.completed:
        statusColor = AppColors.success;
        statusIcon = '✅';
        break;
      case SimulationStatuses.running:
        statusColor = AppColors.warning;
        statusIcon = '⏳';
        break;
      case SimulationStatuses.failed:
        statusColor = AppColors.error;
        statusIcon = '❌';
        break;
      default:
        statusColor = AppColors.textMuted;
        statusIcon = '⏸️';
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(sim.title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
              ),
              Text(statusIcon, style: const TextStyle(fontSize: 20)),
            ],
          ),
          const SizedBox(height: 8),
          Text(sim.description, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.2), borderRadius: BorderRadius.circular(8)),
                child: Text(sim.category, style: const TextStyle(fontSize: 11, color: AppColors.primary)),
              ),
              const SizedBox(width: 8),
              Text('${sim.agentCount} agents', style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
              const Spacer(),
              Text(_formatDate(sim.createdAt), style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
            ],
          ),
          if (sim.status == SimulationStatuses.running) ...[
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: sim.progress,
              backgroundColor: AppColors.surfaceLight,
              color: AppColors.primary,
            ),
            const SizedBox(height: 4),
            Text('${sim.stepsCompleted}/${sim.totalSteps} steps', style: const TextStyle(fontSize: 10, color: AppColors.textMuted)),
          ],
        ],
      ),
    );
  }
  
  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    if (diff.inDays > 0) return '${diff.inDays}d ago';
    if (diff.inHours > 0) return '${diff.inHours}h ago';
    return 'Just now';
  }
}
