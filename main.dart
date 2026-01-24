import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/profile',
      routes: {
        '/profile': (context) => const ProfileScreen(),
        '/timer': (context) => const TimerScreen(),
        '/projects': (context) => const ProjectsScreen(),
      },
    );
  }
}

// Screen 1: Profile Screen
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Image header
          Container(
            width: double.infinity,
            height: 300,
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Colors.black54],
                    ),
                  ),
                ),
                Positioned(
                  top: 40,
                  left: 40,
                  right: 40,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.network(
                      'https://tse4.mm.bing.net/th/id/OIP.uoqza9X8OvJ0N_yvC5adIQHaHa?pid=Api&P=0&h=220',
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          Container(height: 200, color: Colors.grey[300], child: const Icon(Icons.person, size: 80, color: Colors.grey)),
                    ),
                  ),
                ),
                Positioned(
                  top: 60,
                  right: 50,
                  child: Column(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.phone, color: Colors.white, size: 30),
                        style: IconButton.styleFrom(backgroundColor: Colors.blue[700]),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.email, color: Colors.white, size: 30),
                        style: IconButton.styleFrom(backgroundColor: Colors.green[700]),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(30.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Srinivasa Rao',
                    style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold, color: Colors.black87),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Roll No: 23JK1A4232',
                    style: TextStyle(fontSize: 50, fontWeight: FontWeight.w500, color: Colors.black54),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'KITS AKSHAR INSTITUTION OF TECHNOLOGY',
                    style: TextStyle(fontSize: 50, letterSpacing: 1.5, color: Colors.black54),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => Navigator.pushNamed(context, '/timer'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue[700],
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                          ),
                          child: const Text('Study Timer', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => Navigator.pushNamed(context, '/projects'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green[700],
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                          ),
                          child: const Text('My Projects', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Screen 2: Timer Screen
class TimerScreen extends StatefulWidget {
  const TimerScreen({super.key});

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {
  Stopwatch _stopwatch = Stopwatch();
  Timer? _timer;
  bool _isRunning = false;

  String _formatDuration(Duration d) {
    return '${d.inMinutes.toString().padLeft(2, '0')}:${(d.inSeconds % 60).toString().padLeft(2, '0')}';
  }

  void _start() {
    setState(() => _isRunning = true);
    _stopwatch.start();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => setState(() {}));
  }

  void _pause() {
    _stopwatch.stop();
    _timer?.cancel();
    setState(() => _isRunning = false);
  }

  void _stopReset() {
    _stopwatch.reset();
    _timer?.cancel();
    setState(() => _isRunning = false);
  }

  void _setDuration(int minutes) {
    _stopReset();
    _start();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(
        title: const Text('Study Timer'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(40),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 20)],
            ),
            child: Column(
              children: [
                Text(
                  _formatDuration(_stopwatch.elapsed),
                  style: const TextStyle(fontSize: 72, fontWeight: FontWeight.bold, color: Colors.blue),
                ),
                const SizedBox(height: 20),
                Text(_isRunning ? 'Running...' : 'Paused', style: TextStyle(fontSize: 24, color: Colors.grey[600])),
              ],
            ),
          ),
          const SizedBox(height: 50),
          Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
            _presetButton('15m', 15),
            _presetButton('30m', 30),
          ]),
          const SizedBox(height: 20),
          Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
            _presetButton('45m', 45),
            _presetButton('60m', 60),
          ]),
          const SizedBox(height: 50),
          Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
            ElevatedButton(
              onPressed: _isRunning ? null : _start,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green, shape: const CircleBorder()),
              child: const Icon(Icons.play_arrow, size: 40, color: Colors.white),
            ),
            ElevatedButton(
              onPressed: _isRunning ? _pause : null,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, shape: const CircleBorder()),
              child: const Icon(Icons.pause, size: 40, color: Colors.white),
            ),
            ElevatedButton(
              onPressed: _stopReset,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red, shape: const CircleBorder()),
              child: const Icon(Icons.stop, size: 40, color: Colors.white),
            ),
          ]),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.blue[700],
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back, color: Colors.white, size: 30)),
            const Text('Roll No: 23JK1A4232', style: TextStyle(color: Colors.white, fontSize: 16)),
            IconButton(onPressed: _stopReset, icon: const Icon(Icons.refresh, color: Colors.white, size: 30)),
          ]),
        ),
      ),
    );
  }

  Widget _presetButton(String label, int minutes) {
    return ElevatedButton(
      onPressed: () => _setDuration(minutes),
      style: ElevatedButton.styleFrom(backgroundColor: Colors.purple[400], padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
      child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
    );
  }
}

// Screen 3: Projects Screen
class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[50],
      appBar: AppBar(
        title: const Text('My Projects'),
        backgroundColor: Colors.green[700],
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Srinivasa Rao\n23JK1A4232\nKITS AKSHAR INSTITUTION OF TECHNOLOGY',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: ListView(
                children: [
                  _projectCard('Flutter Student App', 'Profile + Timer screens with tabs', Icons.code),
                  _projectCard('Python NLP Project', 'Text processing with NLTK', Icons.analytics),
                  _projectCard('Food Habits Tracker', 'Weekly documentation app', Icons.restaurant),
                ],
              ),
            ),
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green[700], foregroundColor: Colors.white),
                child: const Text('Back to Profile', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _projectCard(String title, String desc, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      child: ListTile(
        leading: Icon(icon, color: Colors.green[700], size: 40),
        title: Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        subtitle: Text(desc),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {},
      ),
    );
  }
}
