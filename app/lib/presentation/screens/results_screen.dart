import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/simulation_model.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  // Mock results
  final SimulationResult _result = SimulationResult(
    simulationId: '1',
    predictions: [
      OutcomePrediction(
        title: 'Best Outcome',
        description: 'High success probability with moderate risk',
        likelihood: 72,
        factors: ['Strong market conditions', 'Good team alignment', 'Adequate funding'],
        timeframe: '6-12 months',
      ),
      OutcomePrediction(
        title: 'Moderate Outcome',
        description: 'Solid results with some challenges',
        likelihood: 58,
        factors: ['Market volatility', 'Resource constraints'],
        timeframe: '3-6 months',
      ),
      OutcomePrediction(
        title: 'Risky Outcome',
        description: 'Significant challenges expected',
        likelihood: 28,
        factors: ['External headwinds', 'Increased competition'],
        timeframe: 'Immediate',
      ),
    ],
    summary: 'Simulation suggests positive trajectory with manageable risks. Multiple AI agents explored various scenarios and concluded that with proper preparation, success probability is high. Key success factors include team alignment and strategic timing.',
    keyInsights: [
      '📊 Multiple paths lead to success (3 distinct strategies identified)',
      '⚡ Early intervention reduces risk by 40%',
      '🤝 Team cohesion is the #1 success factor',
      '💰 Budget allocation matters more than timing',
    ],
    generatedAt: DateTime.now(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simulation Results')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Summary Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primary.withOpacity(0.2), AppColors.secondary.withOpacity(0.2)],
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Text('📈', style: TextStyle(fontSize: 24)),
                      SizedBox(width: 8),
                      Text('Summary', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(_result.summary, style: const TextStyle(color: AppColors.textSecondary, height: 1.5)),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            // Likelihood Chart
            Text('Outcome Probabilities', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: 100,
                  barTouchData: BarTouchData(enabled: false),
                  titlesData: FlTitlesData(
                    show: true,
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          const titles = ['Best', 'Moderate', 'Risky'];
                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(titles[value.toInt()], style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
                          );
                        },
                      ),
                    ),
                    leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  gridData: const FlGridData(show: false),
                  borderData: FlBorderData(show: false),
                  barGroups: [
                    _makeBar(0, 72, AppColors.success),
                    _makeBar(1, 58, AppColors.warning),
                    _makeBar(2, 28, AppColors.error),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            const Center(child: Text('Likelihood %', style: TextStyle(color: AppColors.textMuted, fontSize: 12))),
            const SizedBox(height: 24),
            
            // Detailed Outcomes
            Text('Detailed Outcomes', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 12),
            ..._result.predictions.map((pred) => _buildOutcomeCard(pred)),
            const SizedBox(height: 24),
            
            // Key Insights
            Text('Key Insights', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 12),
            ..._result.keyInsights.map((insight) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(12)),
              child: Row(
                children: [
                  Expanded(child: Text(insight, style: const TextStyle(color: AppColors.textSecondary))),
                ],
              ),
            )),
            const SizedBox(height: 24),
            
            // Actions
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.share),
                    label: const Text('Share'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.refresh),
                    label: const Text('Re-run'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  BarChartGroupData _makeBar(int x, double y, Color color) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: color,
          width: 40,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
        ),
      ],
    );
  }

  Widget _buildOutcomeCard(OutcomePrediction pred) {
    Color color;
    if (pred.likelihood >= 60) {
      color = AppColors.success;
    } else if (pred.likelihood >= 40) {
      color = AppColors.warning;
    } else {
      color = AppColors.error;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(pred.title, style: const TextStyle(fontWeight: FontWeight.w600)),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: color.withOpacity(0.2), borderRadius: BorderRadius.circular(8)),
                child: Text('${pred.likelihood}%', style: TextStyle(color: color, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(pred.description, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
          const SizedBox(height: 8),
          Text('Timeframe: ${pred.timeframe}', style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 4,
            children: pred.factors.map((f) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(color: AppColors.surfaceLight, borderRadius: BorderRadius.circular(4)),
              child: Text(f, style: const TextStyle(fontSize: 10, color: AppColors.textMuted)),
            )).toList(),
          ),
        ],
      ),
    );
  }
}
