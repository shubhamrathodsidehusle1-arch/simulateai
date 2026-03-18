import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/constants/app_constants.dart';
import '../models/simulation_model.dart';

class ApiService {
  late final SupabaseClient _client;
  
  ApiService() {
    _client = SupabaseClient(
      AppConstants.supabaseUrl,
      AppConstants.supabaseAnonKey,
    );
  }
  
  // Auth
  Future<AuthResponse> signUp(String email, String password) async {
    return await _client.auth.signUp(email: email, password: password);
  }
  
  Future<AuthResponse> signIn(String email, String password) async {
    return await _client.auth.signInWithPassword(email: email, password: password);
  }
  
  Future<void> signOut() async {
    await _client.auth.signOut();
  }
  
  User? get currentUser => _client.auth.currentUser;
  
  // Simulations
  Future<List<Simulation>> getSimulations() async {
    final user = currentUser;
    if (user == null) return [];
    
    final response = await _client
        .from('simulations')
        .select()
        .eq('user_id', user.id)
        .order('created_at', ascending: false);
    
    return response.map((json) => _simulationFromJson(json)).toList();
  }
  
  Future<Simulation> createSimulation(Simulation sim) async {
    final user = currentUser;
    if (user == null) throw Exception('Not authenticated');
    
    final response = await _client
        .from('simulations')
        .insert({
          'user_id': user.id,
          'title': sim.title,
          'description': sim.description,
          'category': sim.category,
          'status': SimulationStatuses.pending,
          'agent_count': sim.agentCount,
          'total_steps': sim.totalSteps,
        })
        .select()
        .single();
    
    return _simulationFromJson(response);
  }
  
  Future<void> runSimulation(String simulationId) async {
    await _client
        .from('simulations')
        .update({'status': SimulationStatuses.running})
        .eq('id', simulationId);
  }
  
  Future<SimulationResult> getResults(String simulationId) async {
    // This would call your backend AI service
    // Mock response
    return SimulationResult(
      simulationId: simulationId,
      predictions: [
        OutcomePrediction(
          title: 'Best Outcome',
          description: 'High success probability with moderate risk',
          likelihood: 72,
          factors: ['Strong market conditions', 'Good team alignment'],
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
          title: 'Challenging Outcome',
          description: 'Requires careful navigation',
          likelihood: 28,
          factors: ['External headwinds', 'Competition'],
          timeframe: 'Immediate attention needed',
        ),
      ],
      summary: 'Simulation suggests positive trajectory with manageable risks. Key success factors include team alignment and market timing.',
      keyInsights: [
        'Multiple paths lead to success',
        'Early intervention reduces risk by 40%',
        'Team cohesion is critical',
      ],
      generatedAt: DateTime.now(),
    );
  }
  
  // Helpers
  Simulation _simulationFromJson(Map<String, dynamic> json) {
    return Simulation(
      id: json['id'],
      userId: json['user_id'],
      title: json['title'],
      description: json['description'] ?? '',
      category: json['category'] ?? 'Decision Making',
      status: json['status'] ?? SimulationStatuses.pending,
      agentCount: json['agent_count'] ?? 5,
      stepsCompleted: json['steps_completed'] ?? 0,
      totalSteps: json['total_steps'] ?? 10,
      createdAt: DateTime.parse(json['created_at']),
      completedAt: json['completed_at'] != null ? DateTime.parse(json['completed_at']) : null,
    );
  }
}
