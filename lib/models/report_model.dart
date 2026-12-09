class ReportModel {
  final String id;
  final String title;
  final String category;
  final String dormitory;
  final String roomNumber;
  final String description;
  final String date;
  final bool isAnonymous;
  final String? imagePath;

  String status;
  String response;

  ReportModel({
    required this.id,
    required this.title,
    required this.category,
    required this.dormitory,
    required this.roomNumber,
    required this.description,
    required this.date,
    this.isAnonymous = false,
    this.imagePath,
    this.status = 'Pending',
    this.response = '',
  });
}

class ReportData {
  static final List<ReportModel> reports = [
    ReportModel(
      id: 'R001',
      title: 'Broken Air Conditioner',
      category: 'Facilities',
      dormitory: 'West Female Dormitory',
      roomNumber: '201',
      description: 'The air conditioner is not working.',
      date: '8 December 2026',
      status: 'Pending',
    ),
    ReportModel(
      id: 'R002',
      title: 'Wi-Fi Connection Issue',
      category: 'Internet',
      dormitory: 'East Female Dormitory',
      roomNumber: '105',
      description: 'The internet connection is unstable.',
      date: '7 December 2026',
      status: 'Processed',
      response: 'Our technician is checking the connection.',
    ),
    ReportModel(
      id: 'R003',
      title: 'Bathroom Light',
      category: 'Maintenance',
      dormitory: 'West Female Dormitory',
      roomNumber: '203',
      description: 'The bathroom light is broken.',
      date: '5 December 2026',
      status: 'Completed',
      response: 'The bathroom light has been replaced.',
    ),
  ];
}