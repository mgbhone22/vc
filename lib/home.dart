import 'package:flutter/material.dart';
import 'package:vc/vc.dart';
import 'api.dart'; // the createRoom function

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void startCall(BuildContext context) async {
    try {
      String roomId = await createRoom();
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => OneToOneCallScreen(roomId: roomId),
        ),
      );
    } catch (e) {
      print("Error creating room: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("1-to-1 Video Call")),
      body: Center(
        child: ElevatedButton(
          onPressed: () => startCall(context),
          child: const Text("Call User"),
        ),
      ),
    );
  }
}
