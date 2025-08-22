import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Screen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Device Control',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const DeviceControlScreen(),
    );
  }
}

class DeviceControlScreen extends StatefulWidget {
  const DeviceControlScreen({super.key});

  @override
  State<DeviceControlScreen> createState() => _DeviceControlScreenState();
}

class _DeviceControlScreenState extends State<DeviceControlScreen> {
  static const platform = MethodChannel("samples.flutter.dev/device");
  String _volumeLevel = "Noma'lum";

  Future<void> _getVolumeLevel() async {
    try {
      final int result = await platform.invokeMethod("getVolumeLevel");
      setState(() {
        _volumeLevel = "Tovush darajasi: $result% 🔊";
      });
    } on PlatformException catch (e) {
      setState(() {
        _volumeLevel = "Xato: ${e.message}";
      });
    }
  }

  Future<void> _vibrate() async {
    try {
      await platform.invokeMethod("vibrate");
    } on PlatformException catch (e) {
      print("Tebratishda xato: ${e.message}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Platform Channel misoli")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_volumeLevel, style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _getVolumeLevel,
              child: const Text("Tovush darajasini olish"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _vibrate,
              child: const Text("Tebratish"),
            ),
          ],
        ),
      ),
    );
  }
}