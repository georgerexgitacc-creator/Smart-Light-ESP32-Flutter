import 'dart:async';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isLightOn = false;
  bool isEspOnline = false;
  Timer? connectionTimer;

  // Turn ON the light
  Future<void> turnOn() async {
    try {
      await http.get(
        Uri.parse("http://$esp32Ip/on"),
      );
    } catch (e) {
      debugPrint("Error turning ON: $e");
    }
  }

  // Turn OFF the light
  Future<void> turnOff() async {
    try {
      await http.get(
        Uri.parse("http://$esp32Ip/off"),
      );
    } catch (e) {
      debugPrint("Error turning OFF: $e");
    }
  }

  // Check if ESP32 is online
  Future<void> checkConnection() async {
  print("Checking connection...");

  try {
    final response = await http
        .get(Uri.parse("http://$esp32Ip/status"))
        .timeout(const Duration(seconds: 2));

    print("Response: ${response.statusCode}");
    print("Body: ${response.body}");

    if (!mounted) return;

    setState(() {
      isEspOnline = response.statusCode == 200;
    });
  } catch (e) {
    print("ERROR: $e");

    if (!mounted) return;

    setState(() {
      isEspOnline = false;
    });
  }
}
 @override
void initState() {
  super.initState();

  checkConnection();

  connectionTimer = Timer.periodic(
    const Duration(seconds: 2),
    (timer) {
      checkConnection();
    },
  );
}
@override
void dispose() {
  connectionTimer?.cancel();
  super.dispose();
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
  backgroundColor: const Color(0xFF0F172A),

  appBar: AppBar(
    backgroundColor: const Color(0xFF1E293B),
    elevation: 0,
    centerTitle: true,
    title: const Text(
      "Smart Light",
      style: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
    ),
  ),

  body: Center(
        child: Card(
  color: const Color(0xFF1E293B),
  elevation: 12,
  shadowColor: Colors.black54,
  margin: const EdgeInsets.all(20),
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(25),
  ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedContainer(
  duration: const Duration(milliseconds: 300),
  padding: const EdgeInsets.all(20),
  decoration: BoxDecoration(
    shape: BoxShape.circle,
    boxShadow: isLightOn
        ? [
            BoxShadow(
              color: Colors.amber.withOpacity(0.5),
              blurRadius: 40,
              spreadRadius: 8,
            ),
          ]
        : [],
  ),
  child: Icon(
    Icons.lightbulb,
    size: 100,
    color: isLightOn ? Colors.amber : Colors.grey.shade500,
  ),
),
                const SizedBox(height: 20),

                const Text(
  "Light",
  style: TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  ),
),

                const SizedBox(height: 10),

                Text(
  isLightOn ? "Status : ON" : "Status : OFF",
  style: TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
   color: isLightOn ? Colors.amber : Colors.grey.shade500,
  ),
),
                const SizedBox(height: 20),

                Switch(
                  value: isLightOn,
                  activeColor: Colors.yellow,
                  onChanged: (value) async {
                    setState(() {
                      isLightOn = value;
                    });

                    if (value) {
                      await turnOn();
                    } else {
                      await turnOff();
                    }

                    checkConnection();
                  },
                ),

                const SizedBox(height: 25),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.circle,
                      color: isEspOnline ? Colors.green : Colors.red,
                      size: 12,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      isEspOnline
                          ? "ESP32 : Online"
                          : "ESP32 : Offline",
                      style: const TextStyle(
  fontSize: 16,
  color: Colors.white,
  fontWeight: FontWeight.w500,
),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}