import 'package:flutter/material.dart';
import '../models/visitor.dart';
import '../services/visitor_service.dart';
import '../widgets/visitor_card.dart';

class VisitorListScreen extends StatefulWidget {
  const VisitorListScreen({Key? key}) : super(key: key);

  @override
  _VisitorListScreenState createState() => _VisitorListScreenState();
}

class _VisitorListScreenState extends State<VisitorListScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<Visitor> _currentVisitors = [];
  List<Visitor> _historicalVisitors = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadVisitors();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _loadVisitors() {
    setState(() {
      _currentVisitors = VisitorService.getCurrentVisitors();
      _historicalVisitors = VisitorService.getHistoricalVisitors();
    });
  }

  void _refreshVisitors() {
    _loadVisitors();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('访客管理'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: '当前访客'),
            Tab(text: '历史记录'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refreshVisitors,
          ),
        ],
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // 当前访客列表
          _buildVisitorList(_currentVisitors, true),
          // 历史访客列表
          _buildVisitorList(_historicalVisitors, false),
        ],
      ),
    );
  }

  Widget _buildVisitorList(List<Visitor> visitors, bool isCurrent) {
    if (visitors.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isCurrent ? Icons.people_outline : Icons.history_outlined,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              isCurrent ? '暂无当前访客' : '暂无历史记录',
              style: TextStyle(fontSize: 18, color: Colors.grey[600]),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        _loadVisitors();
      },
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: visitors.length,
        itemBuilder: (context, index) {
          return VisitorCard(
            visitor: visitors[index],
            isCurrentVisitor: isCurrent,
            onLeave: _refreshVisitors,
          );
        },
      ),
    );
  }
}
