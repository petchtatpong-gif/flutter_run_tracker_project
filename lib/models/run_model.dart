class Run {
  final String id;
  final String name;
  final String date;
  final double distance;
  final String? imageUrl;

  Run({
    required this.id,
    required this.name,
    required this.date,
    required this.distance,
    this.imageUrl,
  });
}

// Mock data for the list
final List<Run> mockRuns = [
  Run(id: "1", name: "วิ่งรอบเมือง", date: "26 มิ.ย. 2026", distance: 5.2, imageUrl: "assets/images/s11.jpg"),
  Run(id: "2", name: "วิ่งสวนสาธารณะ", date: "22 มิ.ย. 2026", distance: 3.0, imageUrl: "assets/images/s12.jpg"),
  Run(id: "3", name: "วิ่งทางไกล", date: "18 มิ.ย. 2026", distance: 10.5, imageUrl: "assets/images/s13.jpg"),
];
