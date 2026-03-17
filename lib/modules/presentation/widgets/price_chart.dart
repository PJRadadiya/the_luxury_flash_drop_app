import 'package:flutter/material.dart';
import 'package:the_luxury_flash_drop/utils/app_colors.dart';
import 'package:the_luxury_flash_drop/utils/sizeutils.dart';
import '../../domain/entities/product_price.dart';

class LuxuryLineChart extends StatelessWidget {
  final List<ProductPrice> data;
  final double currentPrice;

  const LuxuryLineChart({
    super.key,
    required this.data,
    required this.currentPrice,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: SizeUtils.verticalBlockSize * 30,
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: SizeUtils.verticalBlockSize * 4,
      ),
      child: CustomPaint(
        painter: _ChartPainter(data, currentPrice),
      ),
    );
  }
}

class _ChartPainter extends CustomPainter {
  final List<ProductPrice> data;
  final double currentPrice;

  _ChartPainter(this.data, this.currentPrice);

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;

    // Use a subset of data for the chart to keep it performant and readable
    // Looking at the last 50 points
    final displayData = data.length > 50 ? data.sublist(data.length - 50) : data;

    double minPrice = displayData.map((e) => e.price).reduce((a, b) => a < b ? a : b);
    double maxPrice = displayData.map((e) => e.price).reduce((a, b) => a > b ? a : b);

    // Padding
    final priceRange = maxPrice - minPrice;
    minPrice -= priceRange * 0.1;
    maxPrice += priceRange * 0.1;
    final adjustedRange = maxPrice - minPrice;

    final paint = Paint()
      ..color = AppColors.activeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          AppColors.activeColor.withValues(alpha: 0.2),
          AppColors.activeColor.withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final path = Path();
    final fillPath = Path();

    final double xInterval = size.width / (displayData.length - 1);

    for (int i = 0; i < displayData.length; i++) {
      final x = i * xInterval;
      final y = size.height - ((displayData[i].price - minPrice) / adjustedRange * size.height);

      if (i == 0) {
        path.moveTo(x, y);
        fillPath.moveTo(x, size.height);
        fillPath.lineTo(x, y);
      } else {
        path.lineTo(x, y);
        fillPath.lineTo(x, y);
      }

      if (i == displayData.length - 1) {
        fillPath.lineTo(x, size.height);
        fillPath.close();
      }
    }

    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(path, paint);

    // Draw current price dot
    final lastX = size.width;
    final lastY = size.height - ((currentPrice - minPrice) / adjustedRange * size.height);

    final dotPaint = Paint()..color = AppColors.activeColor;
    final glowPaint = Paint()
      ..color = AppColors.activeColor.withValues(alpha: 0.3)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);

    canvas.drawCircle(Offset(lastX, lastY), 8, glowPaint);
    canvas.drawCircle(Offset(lastX, lastY), 4, dotPaint);
  }

  @override
  bool shouldRepaint(covariant _ChartPainter oldDelegate) {
    return oldDelegate.currentPrice != currentPrice || oldDelegate.data.length != data.length;
  }
}
