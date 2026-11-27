import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_run_tracker_app/models/run_model.dart';

class RunDetailUi extends StatelessWidget {
  final Run run;

  const RunDetailUi({super.key, required this.run});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(run.name, style: GoogleFonts.kanit(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blue[900],
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                run.imageUrl ?? '',
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => 
                    Container(height: 250, color: Colors.grey, child: Icon(Icons.image)),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "รายละเอียดการวิ่ง",
              style: GoogleFonts.kanit(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            _buildDetailRow("วันที่", run.date),
            _buildDetailRow("ระยะทาง", "${run.distance} km"),
            const SizedBox(height: 30),
            Text("เมนูจัดการ", style: GoogleFonts.kanit(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                    child: const Text("แก้ไขข้อมูล"),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                    child: const Text("ลบข้อมูล"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: GoogleFonts.kanit(fontSize: 14, color: Colors.grey)),
          Text(value, style: GoogleFonts.kanit(fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
