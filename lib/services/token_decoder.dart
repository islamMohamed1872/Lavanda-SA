// Automatic FlutterFlow imports
// Imports other custom actions
// Imports custom functions
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:jwt_decoder/jwt_decoder.dart';

Future<String> tokenDecoder(String token) async {
  // Add your function code here!
  Map<String, dynamic> decodedToken = JwtDecoder.decode(token);
  // Now you can use your decoded token
  print("sfadsgfadsgd${decodedToken['data']['user']['id']}");

  return decodedToken['data']['user']['id'];
}
