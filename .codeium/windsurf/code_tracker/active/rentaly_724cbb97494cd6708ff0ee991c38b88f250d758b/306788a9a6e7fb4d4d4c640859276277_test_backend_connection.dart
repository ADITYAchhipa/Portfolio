‡import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  print('Testing backend connection...');
  
  try {
    // Test backend login endpoint
    final url = Uri.parse('http://localhost:4000/api/user/login');
    print('Calling: $url');
    
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': 'user@test.com',
        'password': 'user123',
      }),
    );

    print('Response Status: ${response.statusCode}');
    print('Response Body: ${response.body}');
    
    final data = jsonDecode(response.body);
    
    if (data['success'] == true) {
      print('‚úÖ SUCCESS! Backend is working correctly');
      print('User: ${data['user']}');
      print('Token: ${data['token']}');
    } else {
      print('‚ùå FAILED! ${data['message']}');
    }
  } catch (e) {
    print('‚ùå ERROR: $e');
    print('Make sure backend is running on http://localhost:4000');
  }
}
‡*cascade08"(724cbb97494cd6708ff0ee991c38b88f250d758b2]file:///c:/Users/adich/OneDrive/Documents/projects/Final/rentaly/test_backend_connection.dart:@file:///c:/Users/adich/OneDrive/Documents/projects/Final/rentaly