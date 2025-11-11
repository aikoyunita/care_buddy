import 'package:flutter/material.dart';

void main() {
  runApp(const CareBuddyApp());
}

class CareBuddyApp extends StatelessWidget {
  const CareBuddyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CareBuddy',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF87CEFA), // light blue seed
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2E4053),
          ),
          bodyMedium: TextStyle(fontSize: 16, color: Colors.black87),
        ),
      ),
      home: const DashboardPage(),
    );
  }
}

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int streakCount = 3; // fake streak for demo
  final List<Map<String, dynamic>> routines = [
    {"name": "Morning Yoga 🧘‍♀️", "time": "07:00 AM", "done": false},
    {"name": "Drink Water 💧", "time": "09:00 AM", "done": false},
    {"name": "Take Vitamins 💊", "time": "10:00 AM", "done": false},
  ];

  void toggleDone(int index) {
    setState(() {
      routines[index]["done"] = !routines[index]["done"];
      print("${routines[index]['name']} marked as ${routines[index]['done'] ? 'done' : 'not done'}");
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("🌿 CareBuddy"),
        centerTitle: true,
        backgroundColor: theme.colorScheme.primaryContainer,
        foregroundColor: theme.colorScheme.onPrimaryContainer,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // streak card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer.withOpacity(0.4),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Icon(Icons.local_fire_department_rounded,
                      color: Colors.orange, size: 40),
                  const SizedBox(width: 12),
                  Text(
                    "Current Streak: $streakCount 🔥 days",
                    style: theme.textTheme.headlineLarge,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              "Today's Routines",
              style: theme.textTheme.headlineLarge!
                  .copyWith(fontSize: 22, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),

            // routine list
            Expanded(
              child: ListView.builder(
                itemCount: routines.length,
                itemBuilder: (context, index) {
                  final item = routines[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ListTile(
                      leading: Icon(
                        item["done"]
                            ? Icons.check_circle
                            : Icons.circle_outlined,
                        color: item["done"]
                            ? Colors.green
                            : theme.colorScheme.primary,
                      ),
                      title: Text(item["name"],
                          style: TextStyle(
                            decoration: item["done"]
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                          )),
                      subtitle: Text("Time: ${item["time"]}"),
                      trailing: Switch(
                        value: item["done"],
                        onChanged: (_) => toggleDone(index),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: const Text("Add Routine"),
        onPressed: () {
          print("Add Routine button pressed");
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Feature coming soon ✨"),
              duration: Duration(seconds: 2),
            ),
          );
        },
      ),
    );
  }
}
