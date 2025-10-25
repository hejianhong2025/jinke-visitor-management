import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/visitor.dart';
import '../services/visitor_service.dart';

class VisitorCard extends StatelessWidget {
  final Visitor visitor;
  final bool isCurrentVisitor;
  final VoidCallback? onLeave;

  const VisitorCard({
    Key? key,
    required this.visitor,
    required this.isCurrentVisitor,
    this.onLeave,
  }) : super(key: key);

  void _markAsLeft(BuildContext context) {
    // 显示确认对话框
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('确认离开'),
          content: Text('确认标记 ${visitor.name} 已离开?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('取消'),
            ),
            TextButton(
              onPressed: () {
                // 更新访客状态
                VisitorService.markVisitorAsLeft(visitor.id);
                // 关闭对话框
                Navigator.of(context).pop();
                // 刷新列表
                if (onLeave != null) {
                  onLeave!();
                }
                // 显示成功消息
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${visitor.name} 已标记为离开')),
                );
              },
              child: const Text('确认'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 访客基本信息行
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 访客头像占位符
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.blue[100],
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Icon(Icons.person, size: 30, color: Colors.blue[800]),
                ),
                const SizedBox(width: 16),
                // 访客信息
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            visitor.name,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (isCurrentVisitor)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.green[100],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text(
                                '访问中',
                                style: TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        visitor.phoneNumber,
                        style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        visitor.idCard,
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // 访问信息
            _buildInfoRow(Icons.business, '访问部门', visitor.visitedDepartment),
            const SizedBox(height: 8),
            _buildInfoRow(Icons.note, '来访事由', visitor.visitReason),
            const SizedBox(height: 8),
            _buildInfoRow(
              Icons.access_time,
              '访问时间',
              DateFormat('yyyy-MM-dd HH:mm').format(visitor.visitTime),
            ),
            if (!isCurrentVisitor) ...[
              const SizedBox(height: 8),
              _buildInfoRow(Icons.timer, '访问时长', visitor.visitDuration),
            ],

            const SizedBox(height: 16),

            // 操作按钮
            if (isCurrentVisitor)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => _markAsLeft(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                  ),
                  icon: const Icon(Icons.exit_to_app),
                  label: const Text('标记离开'),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.blue),
        const SizedBox(width: 8),
        Text(
          '$label: ',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        Expanded(child: Text(value, style: const TextStyle(fontSize: 14))),
      ],
    );
  }
}
