import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Flex 布局示例',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const FlexLayoutDemo(),
    );
  }
}

/// Flex 布局学习页面：通过可滚动示例理解 Row / Column / Expanded / Flexible
class FlexLayoutDemo extends StatelessWidget {
  const FlexLayoutDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Flutter Flex 布局详解'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _sectionTitle('1. Row —— 水平排列子组件'),
          _sectionSubtitle('mainAxisAlignment: 主轴对齐（水平方向）'),
          _box(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _cell('A', color: Colors.blue),
                _cell('B', color: Colors.green),
                _cell('C', color: Colors.orange),
              ],
            ),
          ),
          _sectionSubtitle('crossAxisAlignment: 交叉轴对齐（垂直方向）'),
          _box(
            height: 80,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _cell('矮', color: Colors.blue, height: 30),
                _cell('中', color: Colors.green, height: 50),
                _cell('高', color: Colors.orange, height: 70),
              ],
            ),
          ),
          _sectionTitle('2. Column —— 垂直排列子组件'),
          _box(
            height: 140,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _cell('上', color: Colors.teal),
                _cell('中', color: Colors.indigo),
                _cell('下', color: Colors.amber),
              ],
            ),
          ),
          _sectionTitle('3. Expanded —— 占据剩余空间（仅用于 Flex 子节点）'),
          _sectionSubtitle('未使用 Expanded：子组件按自身大小排列'),
          _box(
            child: Row(
              children: [
                _cell('固定', color: Colors.blue, width: 60),
                _cell('固定', color: Colors.green, width: 60),
              ],
            ),
          ),
          _sectionSubtitle('使用 Expanded：子组件平分剩余空间'),
          _box(
            child: Row(
              children: [
                _cell('固定', color: Colors.blue, width: 50),
                Expanded(child: _cell('占满剩余', color: Colors.green)),
                Expanded(child: _cell('占满剩余', color: Colors.orange)),
              ],
            ),
          ),
          _sectionSubtitle('Expanded(flex: 2) 与 Expanded(flex: 1) —— 按比例分配'),
          _box(
            child: Row(
              children: [
                Expanded(flex: 2, child: _cell('flex:2', color: Colors.purple)),
                Expanded(flex: 1, child: _cell('flex:1', color: Colors.pink)),
              ],
            ),
          ),
          _sectionTitle('4. Flexible —— 弹性空间，可设置不填满（fit: FlexFit.loose）'),
          _box(
            child: Row(
              children: [
                Flexible(
                  flex: 1,
                  fit: FlexFit.tight, // 等同 Expanded，占满分配空间
                  child: _cell('Flexible tight', color: Colors.cyan),
                ),
                Flexible(
                  flex: 1,
                  fit: FlexFit.loose, // 最多占分配空间，可更小
                  child: _cell('loose', color: Colors.deepOrange),
                ),
              ],
            ),
          ),
          _sectionTitle('5. Spacer —— 占位空白（相当于 Flexible + 空子组件）'),
          _box(
            child: Row(
              children: [
                _cell('左', color: Colors.blue),
                const Spacer(),
                _cell('右', color: Colors.orange),
              ],
            ),
          ),
          _sectionTitle('6. Flex + direction —— 用 direction 统一 Row/Column'),
          _box(
            height: 100,
            child: Flex(
              direction: Axis.vertical,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _cell('Flex 垂直', color: Colors.brown),
                _cell('Axis.vertical', color: Colors.brown.shade300),
              ],
            ),
          ),
          _sectionSubtitle('Flex direction: Axis.horizontal 等价于 Row'),
          _box(
            child: Flex(
              direction: Axis.horizontal,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _cell('A', color: Colors.blue),
                _cell('B', color: Colors.green),
              ],
            ),
          ),
          _sectionTitle('7. MainAxisSize —— 主轴尺寸'),
          _sectionSubtitle('MainAxisSize.max（默认）：占满父级主轴'),
          _box(
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                _cell('1', color: Colors.blue),
                _cell('2', color: Colors.green),
              ],
            ),
          ),
          _sectionSubtitle('MainAxisSize.min：只占子组件需要的空间'),
          _box(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _cell('1', color: Colors.blue),
                _cell('2', color: Colors.green),
              ],
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  static Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 8),
      child: Text(
        text,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  static Widget _sectionSubtitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 4),
      child: Text(
        text,
        style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
      ),
    );
  }

  static Widget _box({required Widget child, double? height}) {
    return Container(
      height: height ?? 56,
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: child,
    );
  }

  static Widget _cell(
    String label, {
    Color color = Colors.grey,
    double? width,
    double? height,
  }) {
    return Container(
      width: width,
      height: height ?? 40,
      margin: const EdgeInsets.all(4),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.3),
        border: Border.all(color: color),
        borderRadius: BorderRadius.circular(6),
      ),
      alignment: Alignment.center,
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          color: color.computeLuminance() > 0.5 ? Colors.black87 : Colors.white,
        ),
      ),
    );
  }
}
