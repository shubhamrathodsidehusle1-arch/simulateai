import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/constants/app_constants.dart';

class CreateScreen extends StatefulWidget {
  const CreateScreen({super.key});

  @override
  State<CreateScreen> createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _variableController = TextEditingController();
  
  String _selectedCategory = SimulationCategories.categories.first;
  int _agentCount = 5;
  final List<String> _variables = [];
  final List<Map<String, String>> _agents = [];

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _variableController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Simulation')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Simulation Title', hintText: 'e.g., Career Decision 2024'),
            ),
            const SizedBox(height: 16),
            
            // Description
            TextField(
              controller: _descController,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Description', hintText: 'What decision or scenario do you want to explore?', alignLabelWithHint: true),
            ),
            const SizedBox(height: 16),
            
            // Category
            Text('Category', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: SimulationCategories.categories.map((cat) => ChoiceChip(
                label: Text(cat),
                selected: _selectedCategory == cat,
                onSelected: (_) => setState(() => _selectedCategory = cat),
                selectedColor: AppColors.primary,
              )).toList(),
            ),
            const SizedBox(height: 24),
            
            // Agent Count
            Text('Number of Agents: $_agentCount', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            Slider(
              value: _agentCount.toDouble(),
              min: 3,
              max: 20,
              divisions: 17,
              activeColor: AppColors.primary,
              onChanged: (v) => setState(() => _agentCount = v.toInt()),
            ),
            const SizedBox(height: 16),
            
            // Quick Agent Templates
            Text('Add Agents (Templates)', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: AgentTemplates.templates.map((template) => ActionChip(
                avatar: const Text('🤖'),
                label: Text(template['name']!),
                onPressed: () => setState(() => _agents.add(template)),
              )).toList(),
            ),
            if (_agents.isNotEmpty) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: _agents.map((a) => Chip(
                  label: Text(a['name']!),
                  onDeleted: () => setState(() => _agents.remove(a)),
                )).toList(),
              ),
            ],
            const SizedBox(height: 24),
            
            // Variables
            Text('Key Variables', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _variableController,
                    decoration: const InputDecoration(hintText: 'Add a variable to consider'),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: () {
                    if (_variableController.text.isNotEmpty) {
                      setState(() {
                        _variables.add(_variableController.text);
                        _variableController.clear();
                      });
                    }
                  },
                  icon: const Icon(Icons.add_circle, color: AppColors.primary),
                ),
              ],
            ),
            if (_variables.isNotEmpty) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: _variables.map((v) => Chip(
                  label: Text(v),
                  onDeleted: () => setState(() => _variables.remove(v)),
                )).toList(),
              ),
            ],
            const SizedBox(height: 32),
            
            // Create Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Simulation created! 🚀'), backgroundColor: AppColors.success),
                  );
                },
                icon: const Icon(Icons.play_arrow),
                label: const Text('Run Simulation'),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
