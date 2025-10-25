import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/visitor.dart';
import '../services/visitor_service.dart';

class VisitorRegistrationScreen extends StatefulWidget {
  const VisitorRegistrationScreen({Key? key}) : super(key: key);

  @override
  _VisitorRegistrationScreenState createState() =>
      _VisitorRegistrationScreenState();
}

class _VisitorRegistrationScreenState extends State<VisitorRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  // 控制器
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _idCardController = TextEditingController();
  final _visitReasonController = TextEditingController();

  // 下拉选项值
  String? _selectedDepartment;
  final List<String> _departments = [
    '物业办公室',
    '工程部',
    '客服中心',
    '安保部',
    '财务部',
    '其他部门',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _idCardController.dispose();
    _visitReasonController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      // 创建访客对象
      final visitor = Visitor(
        id: 'V${DateTime.now().millisecondsSinceEpoch.toString().substring(5)}',
        name: _nameController.text.trim(),
        phoneNumber: _phoneController.text.trim(),
        idCard: _idCardController.text.trim(),
        visitReason: _visitReasonController.text.trim(),
        visitTime: DateTime.now(),
        visitedDepartment: _selectedDepartment ?? '未知部门',
        visitorImage: 'assets/images/default_visitor.png',
      );

      // 添加到服务中
      VisitorService.addVisitor(visitor);

      // 显示成功消息
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('访客登记成功')));

      // 清空表单
      _formKey.currentState!.reset();
      _nameController.clear();
      _phoneController.clear();
      _idCardController.clear();
      _visitReasonController.clear();
      setState(() {
        _selectedDepartment = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('访客登记'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '访客信息登记',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(height: 20),

              // 姓名输入框
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: '姓名 *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return '请输入访客姓名';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // 手机号输入框
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: '手机号码 *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.phone),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return '请输入手机号码';
                  }
                  // 简单的手机号验证
                  if (!RegExp(r'^1[3-9]\d{9}$').hasMatch(value)) {
                    return '请输入正确的手机号码';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // 身份证号输入框
              TextFormField(
                controller: _idCardController,
                keyboardType: TextInputType.text,
                decoration: const InputDecoration(
                  labelText: '身份证号码 *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.credit_card),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return '请输入身份证号码';
                  }
                  // 简单的身份证验证
                  if (value.length != 18) {
                    return '身份证号码应为18位';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // 访问部门下拉框
              DropdownButtonFormField<String>(
                value: _selectedDepartment,
                decoration: const InputDecoration(
                  labelText: '访问部门 *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.business),
                ),
                items: _departments.map((department) {
                  return DropdownMenuItem(
                    value: department,
                    child: Text(department),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedDepartment = value;
                  });
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return '请选择访问部门';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // 来访事由输入框
              TextFormField(
                controller: _visitReasonController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: '来访事由 *',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                  prefixIcon: Icon(Icons.note),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return '请输入来访事由';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // 登记按钮
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    '登记访客',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
