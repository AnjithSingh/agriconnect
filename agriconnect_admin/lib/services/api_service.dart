import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://13.239.65.132:8000/api";

  // =========================
  // CREATE LAND OWNER (WITH IMAGES)
  // =========================
  static Future<bool> createLandOwner(
      Map<String, dynamic> data,
      File? landImage,
      File? surveyDoc,
      ) async {
    try {
      final uri = Uri.parse("$baseUrl/land-owners/");
      final request = http.MultipartRequest("POST", uri);

      // -------- TEXT FIELDS --------
      data.forEach((key, value) {
        request.fields[key] = value.toString();
      });

      // -------- LAND IMAGE --------
      if (landImage != null) {
        request.files.add(
          await http.MultipartFile.fromPath(
            "land_image",
            landImage.path,
          ),
        );
      }

      // -------- SURVEY DOCUMENT --------
      if (surveyDoc != null) {
        request.files.add(
          await http.MultipartFile.fromPath(
            "survey_document",
            surveyDoc.path,
          ),
        );
      }

      final response = await request.send();
      final resBody = await response.stream.bytesToString();

      if (response.statusCode == 201 || response.statusCode == 200) {
        return true;
      } else {
        print("LandOwner Error: $resBody");
        return false;
      }
    } catch (e) {
      print("LandOwner Exception: $e");
      return false;
    }
  }

  // =========================
  // CREATE TENANT (NO IMAGE)
  // =========================
  static Future<bool> createTenant(Map<String, dynamic> data) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/tenants/"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(data),
      );

      return response.statusCode == 201 || response.statusCode == 200;
    } catch (e) {
      print("Tenant Exception: $e");
      return false;
    }
  }
}
