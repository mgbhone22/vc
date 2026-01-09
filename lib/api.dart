import 'dart:convert';
import 'package:http/http.dart' as http;

String token = "<YOUR_GENERATED_TOKEN>";

Future<String> createRoom() async {
  final response = await http.post(
    Uri.parse("https://api.videosdk.live/v2/rooms"),
    headers: {'Authorization': token, 'Content-Type': 'application/json'},
    body: jsonEncode({
      "name": "1-to-1 Room",
      "mode": "peer-to-peer", // 1-to-1
    }),
  );

  if (response.statusCode == 200 || response.statusCode == 201) {
    final data = jsonDecode(response.body);
    return data['roomId'];
  } else {
    throw Exception('Failed to create room: ${response.body}');
  }
}
