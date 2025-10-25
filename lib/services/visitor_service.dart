import 'dart:math';
import '../models/visitor.dart';

class VisitorService {
  // 模拟数据存储
  static List<Visitor> _visitors = [];

  // 获取所有访客
  static List<Visitor> getAllVisitors() {
    return _visitors;
  }

  // 获取当前在访客
  static List<Visitor> getCurrentVisitors() {
    return _visitors.where((visitor) => visitor.leaveTime == null).toList();
  }

  // 获取历史访客
  static List<Visitor> getHistoricalVisitors() {
    return _visitors.where((visitor) => visitor.leaveTime != null).toList();
  }

  // 添加访客
  static void addVisitor(Visitor visitor) {
    _visitors.add(visitor);
  }

  // 更新访客离开时间
  static void markVisitorAsLeft(String visitorId) {
    final visitor = _visitors.firstWhere(
      (visitor) => visitor.id == visitorId,
      orElse: () => throw Exception('访客未找到'),
    );

    final index = _visitors.indexOf(visitor);
    _visitors[index] = Visitor(
      id: visitor.id,
      name: visitor.name,
      phoneNumber: visitor.phoneNumber,
      idCard: visitor.idCard,
      visitReason: visitor.visitReason,
      visitTime: visitor.visitTime,
      leaveTime: DateTime.now(),
      visitedDepartment: visitor.visitedDepartment,
      visitorImage: visitor.visitorImage,
    );
  }

  // 根据ID查找访客
  static Visitor? findVisitorById(String id) {
    try {
      return _visitors.firstWhere((visitor) => visitor.id == id);
    } catch (e) {
      return null;
    }
  }

  // 生成随机访客数据用于演示
  static void generateSampleData() {
    if (_visitors.isNotEmpty) return;

    final departments = ['物业办公室', '工程部', '客服中心', '安保部', '财务部'];
    final reasons = ['业务洽谈', '设备维修', '投诉处理', '参观考察', '其他事务'];
    final names = ['张三', '李四', '王五', '赵六', '钱七', '孙八', '周九', '吴十'];
    final phones = [
      '13800138000',
      '13900139000',
      '13700137000',
      '13600136000',
      '13500135000',
    ];
    final idCards = [
      '11010119900307XXXX',
      '11010119850307XXXX',
      '11010119920307XXXX',
      '11010119880307XXXX',
      '11010119950307XXXX',
    ];

    final random = Random();

    for (int i = 0; i < 15; i++) {
      final isLeft = random.nextBool();
      final visitTime = DateTime.now().subtract(
        Duration(
          days: random.nextInt(3),
          hours: random.nextInt(24),
          minutes: random.nextInt(60),
        ),
      );

      _visitors.add(
        Visitor(
          id: 'V${1000 + i}',
          name: names[random.nextInt(names.length)],
          phoneNumber: phones[random.nextInt(phones.length)],
          idCard: idCards[random.nextInt(idCards.length)],
          visitReason: reasons[random.nextInt(reasons.length)],
          visitTime: visitTime,
          leaveTime: isLeft
              ? visitTime.add(
                  Duration(
                    hours: random.nextInt(5),
                    minutes: random.nextInt(60),
                  ),
                )
              : null,
          visitedDepartment: departments[random.nextInt(departments.length)],
          visitorImage: 'assets/images/visitor_${random.nextInt(5) + 1}.png',
        ),
      );
    }
  }
}
