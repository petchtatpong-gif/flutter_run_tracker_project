import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_run_tracker_app/models/run_model.dart';
import 'package:flutter_run_tracker_app/services/run_service.dart';

class AddRunUi extends StatefulWidget {
  const AddRunUi({super.key});

  @override
  State<AddRunUi> createState() => _AddRunUiState();
}

class _AddRunUiState extends State<AddRunUi> {
  final _formKey = GlobalKey<FormState>();
  final _runNameController = TextEditingController();
  final _runDateController = TextEditingController();
  final _runDistanceController = TextEditingController();

  File? _selectedImage;
  bool _isLoading = false;

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    }
  }

  @override
  void dispose() {
    _runNameController.dispose();
    _runDateController.dispose();
    _runDistanceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Run Tracker (เพิ่ม)", style: GoogleFonts.kanit(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blue[900],
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.directions_run, size: 80, color: Colors.blue),
              const SizedBox(height: 20),
              TextFormField(
                controller: _runNameController,
                decoration: InputDecoration(
                  labelText: "ชื่อทริป",
                  border: OutlineInputBorder(),
                  hintText: "เช่น วิ่งรอบเมือง",
                ),
                validator: (v) => v?.isEmpty ?? true ? "กรุณากรอกชื่อทริป" : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _runDateController,
                decoration: InputDecoration(
                  labelText: "วันที่วิ่ง",
                  border: OutlineInputBorder(),
                  hintText: "เช่น 27/11/2026",
                ),
                validator: (v) => v?.isEmpty ?? true ? "กรุณากรอกวันที่วิ่ง" : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _runDistanceController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "ระยะทาง",
                  border: OutlineInputBorder(),
                  hintText: "เช่น 5.2",
                ),
                validator: (v) => v?.isEmpty ?? true ? "กรุณากรอกระยะทาง" : null,
              ),
              const SizedBox(height: 20),
              Center(
                child: GestureDetector(
                  onTap: _pickImage,
                  child: Container(
                    height: 150,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: _selectedImage != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.file(
                              _selectedImage!,
                              fit: BoxFit.cover,
                              width: double.infinity,
                              height: double.infinity,
                            ),
                          )
                        : const Center(child: Text("แตะเพื่อเลือกรูปภาพ")),
                  ),
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: _isLoading
                    ? null
                    : () {
                        if (_formKey.currentState!.validate()) {
                          final name = _runNameController.text;
                          final date = _runDateController.text;
                          final distance = double.tryParse(_runDistanceController.text) ?? 0.0;

                          setState(() => _isLoading = true);

                          RunService.saveRun(
                            name: name,
                            date: date,
                            distance: distance,
                            imageFile: _selectedImage,
                          ).then((success) {
                            if (mounted) {
                              setState(() => _isLoading = false);
                              if (success) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text("บันทึกข้อมูลสำเร็จ"), backgroundColor: Colors.green),
                                );
                                Navigator.pop(context);
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text("เกิดข้อผิดพลาดในการบันทึก"), backgroundColor: Colors.red),
                                );
                              }
                            }
                          }).catchError((error) {
                            if (mounted) {
                              setState(() => _isLoading = false);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("เกิดข้อผิดพลาด: $error"), backgroundColor: Colors.red),
                              );
                            }
                          });
                        }
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: _isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Text("บันทึกข้อมูล", style: GoogleFonts.kanit(fontSize: 18)),
              ),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.red[100],
                  foregroundColor: Colors.red,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text("ยกเลิก", style: GoogleFonts.kanit(fontSize: 18)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}