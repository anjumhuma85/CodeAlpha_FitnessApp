import 'dart:async';
import 'package:flutter/material.dart';
import 'package:pedometer/pedometer.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
        primarySwatch: Colors.blue,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.blue,
      body: Center(
        child: Text("Fitness AI",
            style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
      ),
    );
  }
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final email = TextEditingController();
    final pass = TextEditingController();

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Spacer(),
            const Icon(Icons.fitness_center, size: 80, color: Colors.blue),
            const SizedBox(height: 10),
            const Text("Welcome Back", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),
            TextField(controller: email, decoration: const InputDecoration(hintText: "Email")),
            const SizedBox(height: 15),
            TextField(controller: pass, obscureText: true, decoration: const InputDecoration(hintText: "Password")),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const DashboardScreen()));
                },
                child: const Text("Login"),
              ),
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("No account? "),
                GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SignupScreen())),
                  child: const Text("Sign up", style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
                )
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Signup")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const TextField(decoration: InputDecoration(hintText: "Email")),
            const SizedBox(height: 15),
            const TextField(obscureText: true, decoration: InputDecoration(hintText: "Password")),
            const SizedBox(height: 25),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Create Account"),
            )
          ],
        ),
      ),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int steps = 0;
  int goal = 10000;
  StreamSubscription<StepCount>? sub;

  @override
  void initState() {
    super.initState();
    sub = Pedometer.stepCountStream.listen((event) {
      setState(() {
        steps = event.steps;
      });
    });
  }

  @override
  void dispose() {
    sub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double progress = steps / goal;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.chat),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AIAssistant())),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Colors.blue, Colors.lightBlue]),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text("$steps Steps",
                  style: const TextStyle(color: Colors.white, fontSize: 35, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 20),
            LinearProgressIndicator(value: progress),
            const SizedBox(height: 20),
            info("Calories", "${(steps * 0.04).toStringAsFixed(2)} kcal"),
            info("Distance", "${(steps * 0.0008).toStringAsFixed(2)} km"),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HistoryScreen())),
              child: const Text("History"),
            ),
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AddActivityScreen())),
              child: const Text("Add Activity"),
            ),
          ],
        ),
      ),
    );
  }

  Widget info(String t, String v) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(t), Text(v)],
      ),
    );
  }
}
class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> data = [
    
      {"day": "Mon", "steps": 8200},
      {"day": "Tue", "steps": 7400},
      {"day": "Wed", "steps": 9800},
      {"day": "Thu", "steps": 5600},
      {"day": "Fri", "steps": 10200},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("History")),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: data.length,
        itemBuilder: (_, i) {
          return Card(
            child: ListTile(
              title: Text(data[i]["day"].toString()),
              trailing: Text("${data[i]["steps"]} steps"),
             
            ),
          );
        },
      ),
    );
  }
}

class AddActivityScreen extends StatefulWidget {
  const AddActivityScreen({super.key});

  @override
  State<AddActivityScreen> createState() => _AddActivityScreenState();
}

class _AddActivityScreenState extends State<AddActivityScreen> {
  String activity = "Walking";
  double minutes = 30;

  final list = ["Walking", "Running", "Cycling", "Gym", "Yoga"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Activity")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            DropdownButtonFormField(
              value: activity,
              items: list.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (v) => setState(() => activity = v.toString()),
            ),
            const SizedBox(height: 20),
            Text("Minutes: ${minutes.toInt()}"),
            Slider(
              value: minutes,
              min: 10,
              max: 120,
              onChanged: (v) => setState(() => minutes = v),
            ),
            ElevatedButton(
              onPressed: () {},
              child: const Text("Save Activity"),
            )
          ],
        ),
      ),
    );
  }
}

class AIAssistant extends StatefulWidget {
  const AIAssistant({super.key});

  @override
  State<AIAssistant> createState() => _AIAssistantState();
}

class _AIAssistantState extends State<AIAssistant> {
  final c = TextEditingController();
  List<Map<String, String>> msg = [];

  String reply(String t) {
    t = t.toLowerCase();
    if (t.contains("diet")) return "Eat balanced meals";
    if (t.contains("workout")) return "Train 4-5 times weekly";
    return "Stay consistent";
  }

  void send() {
    if (c.text.isEmpty) return;
    setState(() {
      msg.add({"u": c.text});
      msg.add({"b": reply(c.text)});
      c.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("AI Assistant")),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(10),
              children: msg.map((m) {
                bool u = m.containsKey("u");
                return Align(
                  alignment: u ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.all(6),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: u ? Colors.blue : Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Text(u ? m["u"]! : m["b"]!),
                  ),
                );
              }).toList(),
            ),
          ),
          Row(
            children: [
              Expanded(child: TextField(controller: c)),
              IconButton(onPressed: send, icon: const Icon(Icons.send))
            ],
          )
        ],
      ),
    );
  }
}