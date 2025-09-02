import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';

class SmoothStopwatch extends StatefulWidget {
  const SmoothStopwatch({super.key});

  @override
  State<SmoothStopwatch> createState() => _SmoothStopwatchState();
}

class _SmoothStopwatchState extends State<SmoothStopwatch>
    with SingleTickerProviderStateMixin {
  late Ticker _ticker;
  final Stopwatch _stopwatch = Stopwatch();

  @override
  void initState() {
    super.initState();
    _ticker = createTicker((_) {
      if (_stopwatch.isRunning) {
        setState(() {});
      }
    });
  }

  void _startStop() {
    if (_stopwatch.isRunning) {
      _stopwatch.stop();
      _ticker.stop();
    } else {
      _stopwatch.start();
      _ticker.start();
    }
    setState(() {});
  }

  void _reset() {
    _stopwatch.reset();
    setState(() {});
  }

  String _formatTime(Duration d) {
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    final millis =
    (d.inMilliseconds.remainder(1000) ~/ 10).toString().padLeft(2, '0');
    return "$minutes:$seconds.$millis";
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final elapsed = _stopwatch.elapsed;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text("Futuristic Stopwatch"),
        backgroundColor: Colors.transparent,
        elevation: 3,
        centerTitle: true,
        foregroundColor: Colors.cyanAccent,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.black, Color(0xFF0F2027)], // cyber black gradient
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Card(
            elevation: 15,
            shadowColor: Colors.cyanAccent.withOpacity(0.7),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(24)),
            ),
            color: Colors.black.withOpacity(0.6),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 40),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  //  digital time
                  Text(
                    _formatTime(elapsed),
                    style: GoogleFonts.orbitron(
                      textStyle: const TextStyle(
                        fontSize: 72,
                        fontWeight: FontWeight.bold,
                        color: Colors.cyanAccent,
                        letterSpacing: 4,
                      ),
                    ),
                  ),
                  const SizedBox(height: 50),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _stopwatch.isRunning
                              ? Colors.deepOrangeAccent
                              : Colors.greenAccent,
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(
                              vertical: 16, horizontal: 28),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          elevation: 6,
                        ),
                        onPressed: _startStop,
                        icon: Icon(
                          _stopwatch.isRunning ? Icons.pause : Icons.play_arrow,
                          size: 28,
                        ),
                        label: Text(
                          _stopwatch.isRunning ? "Pause" : "Start",
                          style: const TextStyle(fontSize: 18),
                        ),
                      ),
                      const SizedBox(width: 25),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.redAccent,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              vertical: 16, horizontal: 28),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          elevation: 6,
                        ),
                        onPressed: _reset,
                        icon: const Icon(Icons.refresh, size: 26),
                        label: const Text(
                          "Reset",
                          style: TextStyle(fontSize: 18),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
