import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: DeviceMonitorScreen(),
  ));
}


mixin DeviceAlertMixin {
  void showAlert(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Device Alert"),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  void logEvent(String event) {
    debugPrint("Event Logged: $event");
  }
}

class DeviceMonitorScreen extends StatefulWidget {
  const DeviceMonitorScreen({super.key});

  @override
  State<DeviceMonitorScreen> createState() => _DeviceMonitorScreenState();
}


class _DeviceMonitorScreenState extends State<DeviceMonitorScreen>
    with DeviceAlertMixin {
  bool isConnected = true;

  void toggleConnection() {
    setState(() {
      isConnected = !isConnected;
    });
    logEvent("Device connection toggled: ${isConnected ? 'Online' : 'Offline'}");
    showAlert(context,
        isConnected ? "Device is Online ✅" : "Device is Offline ❌");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Device Monitor")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isConnected ? Icons.wifi : Icons.wifi_off,
              color: isConnected ? Colors.green : Colors.red,
              size: 80,
            ),
            const SizedBox(height: 20),
            Text(
              isConnected ? "Connected" : "Disconnected",
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: toggleConnection,
              child: const Text("Toggle Connection"),
            ),
          ],
        ),
      ),
    );
  }
}
