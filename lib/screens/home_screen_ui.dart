import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_run_tracker_app/services/run_service.dart';
import 'package:flutter_run_tracker_app/screens/add_run_ui.dart';
import 'package:flutter_run_tracker_app/screens/run_detail_ui.dart';
import '../models/run_model.dart';

class HomeScreenUi extends StatefulWidget {
  const HomeScreenUi({super.key});

  @override
  State<HomeScreenUi> createState() => _HomeScreenUiState();
}

class _HomeScreenUiState extends State<HomeScreenUi> {
  late Future<List<Run>> _runsFuture;

  @override
  void initState() {
    super.initState();
    _runsFuture = RunService.fetchRuns();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Run Tracker",
          style: GoogleFonts.kanit(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue[900],
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Logo and Title Section
          Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Image.asset(
                  'assets/images/logo.png',
                  height: 100,
                ),
                const SizedBox(height: 10),
                Text(
                  "วิ่งกันเถอะ",
                  style: GoogleFonts.kanit(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[900],
                  ),
                ),
              ],
            ),
          ),
          // List of Runs
          Expanded(
            child: FutureBuilder<List<Run>>(
              future: _runsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text("เกิดข้อผิดพลาด: ${snapshot.error}"));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text("ยังไม่มีข้อมูลการวิ่ง"));
                }

                final runs = snapshot.data!;
                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: runs.length,
                  itemBuilder: (context, index) {
                    final run = runs[index];
                    return Card(
                      elevation: 2,
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            run.imageUrl ?? '',
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                const Icon(Icons.directions_run),
                          ),
                        ),
                        title: Text(
                          run.name,
                          style: GoogleFonts.kanit(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          "${run.date} | ${run.distance} km",
                          style: GoogleFonts.kanit(fontSize: 12),
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => RunDetailUi(run: run),
                            ),
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
          // Add Button
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: FloatingActionButton.large(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AddRunUi()),
                );
              },
              backgroundColor: Colors.blue[900],
              child: const Icon(Icons.add, color: Colors.white, size: 30),
            ),
          ),
        ],
      ),
    );
  }
}
