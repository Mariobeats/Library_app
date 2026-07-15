class StudentModel {
  final String id;
  final String name;
  final String mobile;
  final String address;
  final String shift;
  final String seatNo;
  final DateTime registrationDate;

  StudentModel({
    required this.id,
    required this.name,
    required this.mobile,
    required this.address,
    required this.shift,
    required this.seatNo,
    required this.registrationDate,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'mobile': mobile,
      'address': address,
      'shift': shift,
      'seatNo': seatNo,
      'registrationDate': registrationDate.toIso8601String(),
    };
  }

  factory StudentModel.fromMap(Map<String, dynamic> map) {
    return StudentModel(
      id: map['id'] as String,
      name: map['name'] as String,
      mobile: map['mobile'] as String,
      address: map['address'] as String,
      shift: map['shift'] as String,
      seatNo: (map['seatNo'] as String?) ?? 'Unassigned',
      registrationDate: DateTime.parse(map['registrationDate'] as String),
    );
  }
}
