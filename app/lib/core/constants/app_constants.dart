class AppConstants {
  static const String appName = 'SimulateAI';
  static const String supabaseUrl = 'https://your-project.supabase.co';
  static const String supabaseAnonKey = 'your-anon-key';
}

class SimulationCategories {
  static const List<String> categories = [
    'Decision Making',
    'Story Exploration',
    'Business Scenario',
    'Life Planning',
    'Game RPG',
    'What If',
  ];
}

class SimulationStatuses {
  static const String pending = 'pending';
  static const String running = 'running';
  static const String completed = 'completed';
  static const String failed = 'failed';
}

class PrebuiltScenarios {
  static const List<Map<String, String>> scenarios = [
    {
      'title': 'Career Choice',
      'description': 'Compare job offers from startup vs corporation',
      'category': 'Decision Making',
    },
    {
      'title': 'Relationship Decision',
      'description': 'Explore relationship path outcomes',
      'category': 'Life Planning',
    },
    {
      'title': 'Business Launch',
      'description': 'Simulate product launch scenarios',
      'category': 'Business Scenario',
    },
    {
      'title': 'Fantasy Adventure',
      'description': 'Interactive story with branching paths',
      'category': 'Game RPG',
    },
    {
      'title': 'What If: Moved to Another City',
      'description': 'Explore life in a different location',
      'category': 'What If',
    },
  ];
}

class AgentTemplates {
  static const List<Map<String, String>> templates = [
    {'name': 'Rational Advisor', 'personality': 'Analytical, logical, data-driven'},
    {'name': 'Creative Thinker', 'personality': 'Innovative, imaginative, out-of-box'},
    {'name': 'Cautious Friend', 'personality': 'Risk-aware, conservative, protective'},
    {'name': 'Optimist', 'personality': 'Positive, hopeful, sees opportunities'},
    {'name': 'Devil\'s Advocate', 'personality': 'Challenges assumptions, finds flaws'},
  ];
}
