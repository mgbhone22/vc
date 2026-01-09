import 'package:flutter/material.dart';
import 'package:videosdk/videosdk.dart';
import 'api.dart';

class OneToOneCallScreen extends StatefulWidget {
  final String roomId;
  const OneToOneCallScreen({super.key, required this.roomId});

  @override
  _OneToOneCallScreenState createState() => _OneToOneCallScreenState();
}

class _OneToOneCallScreenState extends State<OneToOneCallScreen> {
  Room? room;

  @override
  void initState() {
    super.initState();
    joinCall();
  }

  void joinCall() async {
    room = await VideoSDK.createRoom(
      roomId: widget.roomId,
      token: token,
      displayName: "Caller",
      micEnabled: true,
      camEnabled: true,
    );

    room?.onParticipantJoined = (participant) {
      print("${participant.displayName} joined");
      setState(() {});
    };

    room?.onParticipantLeft = (participant) {
      print("${participant.displayName} left");
      setState(() {});
    };

    room?.join();
  }

  @override
  void dispose() {
    room?.leave();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: room != null
          ? Row(
              children: [
                // Local video
                Expanded(
                  child: VideoView(
                    participant: room!.localParticipant,
                    mirror: true,
                  ),
                ),
                // Remote video
                Expanded(
                  child: room!.remoteParticipants.isNotEmpty
                      ? VideoView(
                          participant: room!.remoteParticipants.first)
                      : Center(child: Text("Waiting for the other person...")),
                ),
              ],
            )
          : Center(child: CircularProgressIndicator()),
    );
  }
}
