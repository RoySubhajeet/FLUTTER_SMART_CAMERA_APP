
import 'dart:convert';
import 'package:http/http.dart' as http;
const int DEVICE_HTTP_COMMAND_PORT = 8081;
class NetworkUtils {

  /// Sends a JSON command to the SmartCamera and returns true if successful.
  Future<String?> sendDeviceCommand(String deviceIp, Map<String, dynamic> commandJson) async {
    final uri = Uri.parse('http://$deviceIp:$DEVICE_HTTP_COMMAND_PORT/command');

    try {
      final jsonBody = jsonEncode(commandJson);
      final bodyBytes = utf8.encode(jsonBody);

      final request = http.Request('POST', uri)
        ..headers['Content-Type'] = 'application/json'
        ..headers['Accept'] = 'application/json'
        ..headers['Content-Length'] = bodyBytes.length.toString()
        ..bodyBytes = bodyBytes;

      print("Sending command to $uri");
      print("Command JSON: $jsonBody");

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      // print("Command Response: ${response.statusCode} ${response.reasonPhrase}");
      // print("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        return response.body; // Return the response body on success
      } else {
        print("Command failed with status code: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      print("Error sending command: $e");
      return null;
    }
  }

  Future<void> updateDeviceName(String deviceIp) async {
    final newName = "FlutterControlledCamera_${DateTime.now().millisecondsSinceEpoch}";

    final command = {
      "command": "SET_DEVICE_NAME",
      "arguments": {
        "name": newName,
      }
    };

    final success = await sendDeviceCommand(deviceIp, command);

    if (success != null) {
      print("Update Device Name Test: SUCCESS - New name: $newName");
    } else {
      print("Update Device Name Test: FAILED");
    }
  }
  Future<String?> getDeviceName(String deviceIp) async {
    final command = {
      "command": "GET_DEVICE_NAME",
    };

    try {
      final responseBody = await sendDeviceCommand(deviceIp, command);

      if (responseBody == null) {
        print("Failed to get response body for device name.");
        return null;
      }

      // Parse the JSON response
      final Map<String, dynamic> jsonResponse = jsonDecode(responseBody);

      // Check if status is OK and device_name exists
      if (jsonResponse['status'] == 'OK' && jsonResponse.containsKey('device_name')) {
        return jsonResponse['device_name'] as String?;
      } else {
        print("Invalid response format or status not OK: $jsonResponse");
        return null;
      }
    } catch (e) {
      print("Error parsing device name response: $e");
      return null;
    }
  }

}
