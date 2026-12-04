import 'dart:math';
  import 'package:flutter/material.dart';

  void main() {
    runApp(const DoMoreApp());
  }

  class DoMoreApp extends StatelessWidget {
  const DoMoreApp({super.key});

  @override
  Widget build(BuildContext context) {
  return MaterialApp(
  title: 'DoMore',
  debugShowCheckedModeBanner: false,
  theme: ThemeData(
  colorScheme: ColorScheme.fromSeed(
  seedColor: Colors.blue,
  ),
  useMaterial3: true,
  ),
  home: const HomeScreen(),
  );
  }
  }

// ---------------- HOME SCREEN ----------------

  class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
  return Scaffold(
  appBar: AppBar(
  title: const Text('DoMore 🎯'),
  centerTitle: true,
  ),
  body: Center(
  child: Padding(
  padding: const EdgeInsets.all(24),
  child: Column(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
  const Icon(
  Icons.explore,
  size: 100,
  color: Colors.blue,
  ),

  const SizedBox(height: 20),

  const Text(
  'Stop Scrolling.\nStart Doing.',
  textAlign: TextAlign.center,
  style: TextStyle(
  fontSize: 30,
  fontWeight: FontWeight.bold,
  ),
  ),

  const SizedBox(height: 15),

  const Text(
  'Find something fun or productive to do right now!',
  textAlign: TextAlign.center,
  style: TextStyle(fontSize: 16),
  ),

  const SizedBox(height: 40),

  ElevatedButton(
  onPressed: () {
  Navigator.push(
  context,
  MaterialPageRoute(
  builder: (context) => const PreferencesScreen(),
  ),
  );
  },
  child: const Text('Find an Activity'),
  ),

  const SizedBox(height: 15),

  ElevatedButton.icon(
  icon: const Icon(Icons.casino),
  label: const Text('Surprise Me!'),
  onPressed: () {
  Navigator.push(
  context,
  MaterialPageRoute(
  builder: (context) => const SurpriseScreen(),
  ),
  );
  },
  ),
  ],
  ),
  ),
  ),
  );
  }
  }

// ---------------- PREFERENCES SCREEN ----------------

  class PreferencesScreen extends StatefulWidget {
  const PreferencesScreen({super.key});

  @override
  State<PreferencesScreen> createState() => _PreferencesScreenState();
  }

  class _PreferencesScreenState extends State<PreferencesScreen> {
  String selectedMood = 'Bored';
  String selectedTime = '15–30 min';
  String selectedBudget = 'Free';
  String selectedLocation = 'Indoors';

  @override
  Widget build(BuildContext context) {
  return Scaffold(
  appBar: AppBar(title: const Text('Your Preferences')),
  body: SingleChildScrollView(
  padding: const EdgeInsets.all(20),
  child: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
  const Text(
  'How are you feeling?',
  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
  ),

  DropdownButton<String>(
  value: selectedMood,
  isExpanded: true,
  items: ['Happy', 'Tired', 'Bored', 'Stressed', 'Energetic']
      .map((mood) {
  return DropdownMenuItem(
  value: mood,
  child: Text(mood),
  );
  }).toList(),
  onChanged: (value) {
  setState(() {
  selectedMood = value!;
  });
  },
  ),

  const SizedBox(height: 25),

  const Text(
  'How much time do you have?',
  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
  ),

  DropdownButton<String>(
  value: selectedTime,
  isExpanded: true,
  items: ['5–15 min', '15–30 min', '30–60 min', '1+ hour']
      .map((time) {
  return DropdownMenuItem(
  value: time,
  child: Text(time),
  );
  }).toList(),
  onChanged: (value) {
  setState(() {
  selectedTime = value!;
  });
  },
  ),

  const SizedBox(height: 25),

  const Text(
  'What is your budget?',
  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
  ),

  DropdownButton<String>(
  value: selectedBudget,
  isExpanded: true,
  items: ['Free', 'Low Cost', 'Any']
      .map((budget) {
  return DropdownMenuItem(
  value: budget,
  child: Text(budget),
  );
  }).toList(),
  onChanged: (value) {
  setState(() {
  selectedBudget = value!;
  });
  },
  ),

  const SizedBox(height: 25),

  const Text(
  'Where do you want to be?',
  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
  ),

  DropdownButton<String>(
  value: selectedLocation,
  isExpanded: true,
  items: ['Indoors', 'Outdoors'].map((location) {
  return DropdownMenuItem(
  value: location,
  child: Text(location),
  );
  }).toList(),
  onChanged: (value) {
  setState(() {
  selectedLocation = value!;
  });
  },
  ),

  const SizedBox(height: 40),

  Center(
  child: ElevatedButton(
  child: const Text('Find Activities'),
  onPressed: () {
  Navigator.push(
  context,
  MaterialPageRoute(
  builder: (context) => ActivityScreen(
  mood: selectedMood,
  time: selectedTime,
  budget: selectedBudget,
  location: selectedLocation,
  ),
  ),
  );
  },
  ),
  ),
  ],
  ),
  ),
  );
  }
  }

// ---------------- ACTIVITY SCREEN ----------------

  class ActivityScreen extends StatelessWidget {
  final String mood;
  final String time;
  final String budget;
  final String location;

  const ActivityScreen({
  super.key,
  required this.mood,
  required this.time,
  required this.budget,
  required this.location,
  });

  List<String> getActivities() {
  if (location == 'Outdoors') {
  return [
  '🚶 Go for a walk',
  '🌳 Visit a park',
  '📸 Take pictures outside',
  ];
  }

  if (mood == 'Tired') {
  return [
  '📖 Read a book',
  '🎵 Listen to relaxing music',
  '🧘 Try a short meditation',
  ];
  }

  return [
  '🎨 Draw something',
  '🧁 Try baking',
  '🎮 Play a game',
  '📚 Learn a new skill',
  ];
  }

  @override
  Widget build(BuildContext context) {
  final activities = getActivities();

  return Scaffold(
  appBar: AppBar(title: const Text('Activities for You')),
  body: Padding(
  padding: const EdgeInsets.all(20),
  child: Column(
  children: [
  Text(
  'Based on your mood: $mood',
  style: const TextStyle(fontSize: 18),
  ),

  const SizedBox(height: 20),

  Expanded(
  child: ListView.builder(
  itemCount: activities.length,
  itemBuilder: (context, index) {
  return Card(
  child: ListTile(
  title: Text(
  activities[index],
  style: const TextStyle(fontSize: 18),
  ),
  subtitle: Text('$time • $budget • $location'),
  trailing: const Icon(Icons.arrow_forward),
  ),
  );
  },
  ),
  ),

  ElevatedButton.icon(
  icon: const Icon(Icons.casino),
  label: const Text('Surprise Me!'),
  onPressed: () {
  Navigator.push(
  context,
  MaterialPageRoute(
  builder: (context) => const SurpriseScreen(),
  ),
  );
  },
  ),
  ],
  ),
  ),
  );
  }
  }

// ---------------- SURPRISE ME SCREEN ----------------

  class SurpriseScreen extends StatefulWidget {
  const SurpriseScreen({super.key});

  @override
  State<SurpriseScreen> createState() => _SurpriseScreenState();
  }

  class _SurpriseScreenState extends State<SurpriseScreen> {
  final List<String> challenges = [
  '🎨 Draw something for 10 minutes!',
  '🚶 Take a 15-minute walk!',
  '📚 Learn something new for 20 minutes!',
  '🧹 Clean one small area of your room!',
  '🎵 Listen to your favorite song without scrolling!',
  ];

  String challenge = 'Tap the button to get a challenge!';

  void getChallenge() {
  final random = Random();

  setState(() {
  challenge = challenges[random.nextInt(challenges.length)];
  });
  }

  @override
  Widget build(BuildContext context) {
  return Scaffold(
  appBar: AppBar(title: const Text('Surprise Me! 🎲')),
  body: Center(
  child: Padding(
  padding: const EdgeInsets.all(30),
  child: Column(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
  const Text(
  'STOP SCROLLING, START DOING!',
  textAlign: TextAlign.center,
  style: TextStyle(
  fontSize: 36,
  fontWeight: FontWeight.bold,
  ),
  ),

  const SizedBox(height: 40),

  Text(
  challenge,
  textAlign: TextAlign.center,
  style: const TextStyle(fontSize: 24),
  ),

  const SizedBox(height: 40),

  ElevatedButton(
  onPressed: getChallenge,
  child: const Text('Give Me a Challenge!'),
  ),
  ],import 'dart:math';

  class Activity {
  final String title;
  final String description;
  final String mood;
  final String cost;
  final String location;
  final String duration;
  final String emoji;

  Activity({
  required this.title,
  required this.description,
  required this.mood,
  required this.cost,
  required this.location,
  required this.duration,
  required this.emoji,
  });
  }

      final List<Activity> allActivities = [
      // HAPPY
      Activity(title: 'Go get ice cream', description: 'Treat yourself to something sweet.', mood: 'Happy', cost: 'Low Cost', location: 'Outdoors', duration: '20–30 min', emoji: '🍦'),
      Activity(title: 'Make a happy playlist', description: 'Put together songs that lift your mood.', mood: 'Happy', cost: 'Free', location: 'Indoors', duration: '15–20 min', emoji: '🎵'),
      Activity(title: 'Take aesthetic pictures', description: 'Capture things that make you smile.', mood: 'Happy', cost: 'Free', location: 'Outdoors', duration: '30 min', emoji: '📸'),
      Activity(title: 'Have a picnic', description: 'Enjoy your favorite snacks outside.', mood: 'Happy', cost: 'Low Cost', location: 'Outdoors', duration: '45–60 min', emoji: '🧺'),
      Activity(title: 'Call a friend', description: 'Catch up with someone you love.', mood: 'Happy', cost: 'Free', location: 'Anywhere', duration: '15–30 min', emoji: '📱'),
      Activity(title: 'Try a new recipe', description: 'Make something delicious.', mood: 'Happy', cost: 'Low Cost', location: 'Indoors', duration: '30–45 min', emoji: '🍓'),

      // TIRED
      Activity(title: 'Take a power nap', description: 'Give your body a chance to recharge.', mood: 'Tired', cost: 'Free', location: 'Indoors', duration: '20 min', emoji: '😴'),
      Activity(title: 'Listen to calming music', description: 'Relax with your favorite peaceful songs.', mood: 'Tired', cost: 'Free', location: 'Anywhere', duration: '15 min', emoji: '🎧'),
      Activity(title: 'Make a warm drink', description: 'Prepare tea or another comforting drink.', mood: 'Tired', cost: 'Low Cost', location: 'Indoors', duration: '10 min', emoji: '☕'),
      Activity(title: 'Do gentle stretching', description: 'Release tension with simple stretches.', mood: 'Tired', cost: 'Free', location: 'Indoors', duration: '10–15 min', emoji: '🧘'),
      Activity(title: 'Read a few pages', description: 'Enjoy a book without rushing.', mood: 'Tired', cost: 'Free', location: 'Indoors', duration: '15–20 min', emoji: '📖'),
      Activity(title: 'Sit outside', description: 'Get some fresh air and relax.', mood: 'Tired', cost: 'Free', location: 'Outdoors', duration: '10–20 min', emoji: '🌳'),

      // BORED
      Activity(title: 'Go for a walk', description: 'Explore somewhere you have never visited.', mood: 'Bored', cost: 'Free', location: 'Outdoors', duration: '30–60 min', emoji: '🚶'),
      Activity(title: 'Visit a park', description: 'Spend time enjoying nature.', mood: 'Bored', cost: 'Free', location: 'Outdoors', duration: '30–60 min', emoji: '🌳'),
      Activity(title: 'Try painting', description: 'Create something without worrying about perfection.', mood: 'Bored', cost: 'Low Cost', location: 'Indoors', duration: '30–45 min', emoji: '🎨'),
      Activity(title: 'Learn a new dance', description: 'Follow a dance tutorial.', mood: 'Bored', cost: 'Free', location: 'Indoors', duration: '20–30 min', emoji: '💃'),
      Activity(title: 'Explore a bookstore', description: 'Find a book that catches your attention.', mood: 'Bored', cost: 'Free', location: 'Outdoors', duration: '30 min', emoji: '📚'),
      Activity(title: 'Make a vision board', description: 'Collect pictures of things you want to accomplish.', mood: 'Bored', cost: 'Free', location: 'Indoors', duration: '30–45 min', emoji: '✨'),

      // STRESSED
      Activity(title: 'Practice deep breathing', description: 'Slow down and focus on your breathing.', mood: 'Stressed', cost: 'Free', location: 'Anywhere', duration: '5–10 min', emoji: '🌿'),
      Activity(title: 'Journal your thoughts', description: 'Write down whatever is on your mind.', mood: 'Stressed', cost: 'Free', location: 'Indoors', duration: '15 min', emoji: '📓'),
      Activity(title: 'Take a relaxing bath', description: 'Give yourself some time to unwind.', mood: 'Stressed', cost: 'Low Cost', location: 'Indoors', duration: '20 min', emoji: '🛁'),
      Activity(title: 'Take a quiet walk', description: 'Step away from distractions and enjoy nature.', mood: 'Stressed', cost: 'Free', location: 'Outdoors', duration: '20–30 min', emoji: '🌳'),
      Activity(title: 'Do a digital detox', description: 'Put your phone away for a little while.', mood: 'Stressed', cost: 'Free', location: 'Anywhere', duration: '30 min', emoji: '📵'),
      Activity(title: 'Color or doodle', description: 'Focus on something creative and relaxing.', mood: 'Stressed', cost: 'Free', location: 'Indoors', duration: '15–20 min', emoji: '🖍️'),

      // ENERGETIC
      Activity(title: 'Go for a bike ride', description: 'Explore your neighborhood on wheels.', mood: 'Energetic', cost: 'Free', location: 'Outdoors', duration: '30–45 min', emoji: '🚲'),
      Activity(title: 'Try a workout', description: 'Move your body with a fun workout.', mood: 'Energetic', cost: 'Free', location: 'Indoors', duration: '20–30 min', emoji: '🏋️'),
      Activity(title: 'Go dancing', description: 'Put on music and dance freely.', mood: 'Energetic', cost: 'Free', location: 'Indoors', duration: '20–30 min', emoji: '💃'),
      Activity(title: 'Play a sport', description: 'Practice basketball, soccer, or another sport.', mood: 'Energetic', cost: 'Free', location: 'Outdoors', duration: '30–60 min', emoji: '⚽'),
      Activity(title: 'Try a new fitness class', description: 'Learn a new way to stay active.', mood: 'Energetic', cost: 'Paid', location: 'Outdoors', duration: '45 min', emoji: '🔥'),
      Activity(title: 'Clean and reorganize', description: 'Put your energy into refreshing your space.', mood: 'Energetic', cost: 'Free', location: 'Indoors', duration: '30–45 min', emoji: '🧹'),
      ];

  List<Activity> getFilteredActivities({
  required String selectedMood,
  required String selectedCost,
  required String selectedLocation,
  }) {
  return allActivities.where((activity) {
  final matchesMood = activity.mood == selectedMood;

  final matchesCost = selectedCost == 'Any Cost' ||
  activity.cost == selectedCost ||
  (selectedCost == 'Low Cost' && activity.cost == 'Free');

  final matchesLocation = selectedLocation == 'Anywhere' ||
  activity.location == selectedLocation ||
  activity.location == 'Anywhere';

  return matchesMood && matchesCost && matchesLocation;
  }).toList();
  }

      final Map<String, List<String>> moodChallenges = {
    'Happy': [
      '😊 Tell someone three things you appreciate about them.',
      '📸 Take five pictures of things that make you happy.',
      '🎵 Discover three new songs.',
      '💌 Send someone a kind message.',
      '🌸 Spend 15 minutes doing something you love.',
      '✨ Write down five things you are grateful for.',
      '🍓 Make yourself a fun snack.',
      '💃 Dance to your favorite song.',
    ],

    'Tired': [
      '😴 Take 20 minutes to rest without distractions.',
      '💧 Drink a glass of water.',
      '🧘 Do five minutes of gentle stretching.',
      '📵 Stay off social media for 15 minutes.',
      '📖 Read five pages of a book.',
      '🌿 Spend five minutes getting fresh air.',
      '🛏️ Make your bed and refresh your space.',
      '🎧 Listen to one relaxing song.',
    ],

    'Bored': [
      '🎨 Draw something without looking at a reference.',
      '📸 Take ten creative pictures.',
      '💃 Learn a new dance move.',
      '📚 Read something new for 15 minutes.',
      '🧩 Complete a puzzle or brain teaser.',
      '🍳 Try making a new snack.',
      '🌳 Explore a new place nearby.',
      '✍️ Write a short story in ten minutes.',
    ],

    'Stressed': [
      '🌬️ Practice slow breathing for five minutes.',
      '📓 Write down three things on your mind.',
      '🧹 Organize one small area of your room.',
      '🕯️ Spend ten minutes in a peaceful environment.',
      '🌳 Take a relaxing walk.',
      '💗 Write down three positive things about yourself.',
      '📵 Take a short break from your phone.',
      '🎨 Spend ten minutes coloring or doodling.',
    ],

    'Energetic': [
      '🏃 Try a new movement or exercise.',
      '💃 Dance to three different songs.',
      '🚲 Explore a new route.',
      '🧹 Complete one cleaning task.',
      '⚽ Practice a sport for 20 minutes.',
      '🎯 Complete one task you have been postponing.',
      '📚 Learn something new for 15 minutes.',
      '✨ Create a list of five goals.',
    ],
  };

      String getRandomChallenge(String selectedMood) {
  final challenges = moodChallenges[selectedMood];

  if (challenges == null || challenges.isEmpty) {
  return '✨ Try something new today!';
  }

  return challenges[Random().nextInt(challenges.length)];
  }

  ),String selectedMood = 'Bored';
    String selectedCost = 'Low Cost';
    String selectedLocation = 'Outdoors';

    List<Activity> recommendedActivities = [];

    void findActivities() {
    setState(() {
    recommendedActivities = getFilteredActivities(
    selectedMood: selectedMood,
    selectedCost: selectedCost,
    selectedLocation: selectedLocation,
    );
    });
    }
    ListView.builder(
    itemCount: recommendedActivities.length,
    itemBuilder: (context, index) {
    final activity = recommendedActivities[index];

    return Card(
    child: ListTile(
    leading: Text(
    activity.emoji,
    style: const TextStyle(fontSize: 25),
    ),
    title: Text(activity.title),
    subtitle: Text(
    '${activity.duration} • ${activity.cost} • ${activity.location}\n'
    '${activity.description}',
    ),
    isThreeLine: true,
    trailing: const Icon(Icons.arrow_forward),
    ),
    );
    },
    )
  ),
  ),
  );
  }
  }
