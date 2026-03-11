import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

class ApiClient {
  static final http.Client _client = http.Client();
  static const String _baseUrl = "http://192.168.0.14/emergenciaprehospitalariobackend/public/api/";

  static Map<String, String> _headers() {
    return {"Content-Type": "application/json"};
  }

  static Future<http.Response> get(String endpoint) async {
    final uri = Uri.parse('$_baseUrl$endpoint');

    return await _client
        .get(uri, headers: _headers())
        .timeout(const Duration(seconds: 60));
  }

  static Future<http.Response> post(
    String endpoint,
    Map<String, dynamic> body,
  ) async {
    final uri = Uri.parse('$_baseUrl$endpoint');

    return await _client
        .post(uri, headers: _headers(), body: jsonEncode(body))
        .timeout(const Duration(seconds: 60));
  }

  static Future<http.Response> postMultipart({
    required String endpoint,
    required Map<String, String> fields,
    File? file,
    String fileFieldName = "file",
  }) async {
    final uri = Uri.parse('$_baseUrl$endpoint');

    var request = http.MultipartRequest("POST", uri);

    request.fields.addAll(fields);

    if (file != null) {
      request.files.add(
        await http.MultipartFile.fromPath(
          fileFieldName,
          file.path,
          contentType: MediaType("image", "jpeg"),
        ),
      );
    }

    final streamedResponse = await request.send().timeout(
      const Duration(seconds: 60),
    );

    return await http.Response.fromStream(streamedResponse);
  }
}
