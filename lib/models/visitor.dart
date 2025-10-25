class Visitor {
  final String id;
  final String name;
  final String phoneNumber;
  final String idCard;
  final String visitReason;
  final DateTime visitTime;
  final DateTime? leaveTime;
  final String visitedDepartment;
  final String visitorImage;

  Visitor({
    required this.id,
    required this.name,
    required this.phoneNumber,
    required this.idCard,
    required this.visitReason,
    required this.visitTime,
    this.leaveTime,
    required this.visitedDepartment,
    required this.visitorImage,
  });

  // 计算访问时长
  String get visitDuration {
    if (leaveTime == null) return '正在访问';
    
    final duration = leaveTime!.difference(visitTime);
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    
    if (hours > 0) {
      return '${hours}小时${minutes}分钟';
    } else {
      return '${minutes}分钟';
    }
  }

  // 转换为Map用于存储
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phoneNumber': phoneNumber,
      'idCard': idCard,
      'visitReason': visitReason,
      'visitTime': visitTime.toIso8601String(),
      'leaveTime': leaveTime?.toIso8601String(),
      'visitedDepartment': visitedDepartment,
      'visitorImage': visitorImage,
    };
  }

  // 从Map创建Visitor对象
  factory Visitor.fromJson(Map<String, dynamic> json) {
    return Visitor(
      id: json['id'],
      name: json['name'],
      phoneNumber: json['phoneNumber'],
      idCard: json['idCard'],
      visitReason: json['visitReason'],
      visitTime: DateTime.parse(json['visitTime']),
      leaveTime: json['leaveTime'] != null ? DateTime.parse(json['leaveTime']) : null,
      visitedDepartment: json['visitedDepartment'],
      visitorImage: json['visitorImage'],
    );
  }
}