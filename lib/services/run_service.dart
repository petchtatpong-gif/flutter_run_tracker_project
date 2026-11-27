import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_run_tracker_app/core/supabase_config.dart';
import 'package:flutter_run_tracker_app/models/run_model.dart';

class RunService {
  static final SupabaseClient _client = SupabaseConfig.client;

  /// ดึงข้อมูลการวิ่งทั้งหมดจากฐานข้อมูล
  static Future<List<Run>> fetchRuns() async {
    try {
      final response = await _client.from('run_tb').select();
      return (response as List).map((data) => Run(
        id: data['id'],
        name: data['run_name'] ?? '',
        date: data['run_date'] ?? '',
        distance: (data['run_distance'] as num).toDouble(),
        imageUrl: data['image_url'],
      )).toList();
    } catch (e) {
      print('Error fetching runs: $e');
      return [];
    }
  }

  /// อัปโหลดรูปภาพไปยัง Storage และส่งคืน URL
  static Future<String?> uploadImage(File file) async {
    try {
      final fileName = '${DateTime.now().millisecondsSinceEpoch}_${file.path.split(Platform.pathSeparator).last}';
      final path = 'runs/$fileName';
      
      await _client.storage
        .from('run_bk')
        .upload(path, file);
      
      // ดึง URL ของรูปภาพ (Public URL)
      final publicUrl = _client.storage
        .from('run_bk')
        .getPublicUrl(path);
        
      return publicUrl;
    } catch (e) {
      print('Error uploading image: $e');
      return null;
    }
  }

  /// บันทึกข้อมูลการวิ่งลงฐานข้อมูล
  static Future<bool> saveRun({
    required String name,
    required String date,
    required double distance,
    File? imageFile,
  }) async {
    try {
      String? imageUrl;
      if (imageFile != null) {
        imageUrl = await uploadImage(imageFile);
      }

      await _client.from('run_tb').insert({
        'run_name': name,
        'run_date': date,
        'run_distance': distance,
        'image_url': imageUrl,
      });
      
      return true;
    } catch (e) {
      print('Error saving run: $e');
      return false;
    }
  }
}
