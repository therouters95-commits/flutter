import 'package:flutter/material.dart';

void main() {
  runApp(const DrawApp());
}

class DrawApp extends StatelessWidget {
  const DrawApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shape Drawer App',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        useMaterial3: true,
      ),
      home: const DrawScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

enum ShapeType { circle, rectangle, line }

class DrawnShape {
  ShapeType type;
  Offset startPoint;
  Offset endPoint;
  Color color;
  double strokeWidth;

  DrawnShape({
    required this.type,
    required this.startPoint,
    required this.endPoint,
    this.color = Colors.black,
    this.strokeWidth = 3.0,
  });
}

class DrawScreen extends StatefulWidget {
  const DrawScreen({Key? key}) : super(key: key);

  @override
  _DrawScreenState createState() => _DrawScreenState();
}

class _DrawScreenState extends State<DrawScreen> {
  ShapeType selectedShape = ShapeType.rectangle;
  List<DrawnShape> shapes = [];
  DrawnShape? currentShape;
  Color selectedColor = Colors.deepPurple;
  double strokeWidth = 3.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text("Draw Shapes"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.undo),
            onPressed: shapes.isNotEmpty
                ? () {
              setState(() {
                shapes.removeLast();
              });
            }
                : null,
            tooltip: 'Undo',
          ),
          IconButton(
            icon: const Icon(Icons.delete_forever),
            onPressed: shapes.isNotEmpty
                ? () {
              setState(() {
                shapes.clear();
              });
            }
                : null,
            tooltip: 'Clear All',
          ),
        ],
      ),
      body: Column(
        children: [
          _buildToolbar(),
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  )
                ],
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: GestureDetector(
                  onPanStart: (details) {
                    setState(() {
                      currentShape = DrawnShape(
                        type: selectedShape,
                        startPoint: details.localPosition,
                        endPoint: details.localPosition,
                        color: selectedColor,
                        strokeWidth: strokeWidth,
                      );
                    });
                  },
                  onPanUpdate: (details) {
                    setState(() {
                      if (currentShape != null) {
                        currentShape!.endPoint = details.localPosition;
                      }
                    });
                  },
                  onPanEnd: (details) {
                    setState(() {
                      if (currentShape != null) {
                        shapes.add(currentShape!);
                        currentShape = null;
                      }
                    });
                  },
                  child: CustomPaint(
                    painter: ShapePainter(
                      shapes: shapes,
                      currentShape: currentShape,
                    ),
                    size: Size.infinite,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToolbar() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
      color: Colors.grey.shade200,
      child: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildShapeButton(ShapeType.rectangle, Icons.crop_square, 'Rectangle'),
                const SizedBox(width: 8),
                _buildShapeButton(ShapeType.circle, Icons.radio_button_unchecked, 'Circle'),
                const SizedBox(width: 8),
                _buildShapeButton(ShapeType.line, Icons.show_chart, 'Line'),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Colors: ', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(width: 8),
                _buildColorButton(Colors.deepPurple),
                _buildColorButton(Colors.red),
                _buildColorButton(Colors.green),
                _buildColorButton(Colors.blue),
                _buildColorButton(Colors.orange),
                _buildColorButton(Colors.black),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShapeButton(ShapeType type, IconData icon, String label) {
    final isSelected = selectedShape == type;
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        foregroundColor: isSelected ? Colors.white : Colors.black87,
        backgroundColor: isSelected ? Colors.deepPurple : Colors.white,
        elevation: isSelected ? 4 : 1,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      onPressed: () {
        setState(() {
          selectedShape = type;
        });
      },
      icon: Icon(icon, size: 20),
      label: Text(label),
    );
  }

  Widget _buildColorButton(Color color) {
    final isSelected = selectedColor == color;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedColor = color;
        });
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6.0),
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected ? Colors.black87 : Colors.transparent,
            width: 3,
          ),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
      ),
    );
  }
}

class ShapePainter extends CustomPainter {
  final List<DrawnShape> shapes;
  final DrawnShape? currentShape;

  ShapePainter({required this.shapes, this.currentShape});

  @override
  void paint(Canvas canvas, Size size) {
    // Draw all completed shapes
    for (var shape in shapes) {
      _drawShape(canvas, shape);
    }

    // Draw the shape currently being drawn
    if (currentShape != null) {
      _drawShape(canvas, currentShape!);
    }
  }

  void _drawShape(Canvas canvas, DrawnShape shape) {
    final paint = Paint()
      ..color = shape.color
      ..strokeWidth = shape.strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    switch (shape.type) {
      case ShapeType.line:
        canvas.drawLine(shape.startPoint, shape.endPoint, paint);
        break;
      case ShapeType.rectangle:
        final rect = Rect.fromPoints(shape.startPoint, shape.endPoint);
        canvas.drawRect(rect, paint);
        break;
      case ShapeType.circle:
        final rect = Rect.fromPoints(shape.startPoint, shape.endPoint);
        canvas.drawOval(rect, paint);
        break;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}