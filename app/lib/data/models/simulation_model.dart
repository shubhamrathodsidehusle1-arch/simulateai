class Simulation {
  final String id;
  final String userId;
  final String title;
  final String description;
  final String category;
  final String status;
  final int agentCount;
  final int stepsCompleted;
  final int totalSteps;
  final List<SimulationOutcome> outcomes;
  final DateTime createdAt;
  final DateTime? completedAt;

  Simulation({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.category,
    required this.status,
    this.agentCount = 0,
    this.stepsCompleted = 0,
    this.totalSteps = 10,
    this.outcomes = const [],
    required this.createdAt,
    this.completedAt,
  });

  double get progress => totalSteps > 0 ? stepsCompleted / totalSteps : 0;
}

class SimulationOutcome {
  final String id;
  final String simulationId;
  final String description;
  final double probability;
  final String summary;
  final Map<String, dynamic> details;

  SimulationOutcome({
    required this.id,
    required this.simulationId,
    required this.description,
    required this.probability,
    required this.summary,
    this.details = const {},
  });
}

class Agent {
  final String id;
  final String name;
  final String personality;
  final String role;
  final Map<String, dynamic> attributes;

  Agent({
    required this.id,
    required this.name,
    required this.personality,
    required this.role,
    this.attributes = const {},
  });
}

class Scenario {
  final String id;
  final String title;
  final String description;
  final String category;
  final List<Agent> agents;
  final List<String> variables;
  final int estimatedDuration; // minutes

  Scenario({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.agents,
    required this.variables,
    required this.estimatedDuration,
  });
}

class SimulationResult {
  final String simulationId;
  final List<OutcomePrediction> predictions;
  final String summary;
  final List<String> keyInsights;
  final DateTime generatedAt;

  SimulationResult({
    required this.simulationId,
    required this.predictions,
    required this.summary,
    required this.keyInsights,
    required this.generatedAt,
  });
}

class OutcomePrediction {
  final String title;
  final String description;
  final double likelihood; // 0-100
  final List<String> factors;
  final String timeframe;

  OutcomePrediction({
    required this.title,
    required this.description,
    required this.likelihood,
    required this.factors,
    required this.timeframe,
  });
}
