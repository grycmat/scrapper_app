import 'package:flutter/material.dart';
import '../theme/colors.dart';

/// A normalized price sample (0..1 on the y-axis where 1 == highest).
class MarketPoint {
  const MarketPoint(this.value, {this.label});
  final double value;
  final String? label;
}

/// "Market Volatility" card: header with trend badge, a smooth line chart with
/// HIGH / LOW markers, and an x-axis date row.
class MarketVolatilityCard extends StatelessWidget {
  const MarketVolatilityCard({
    super.key,
    required this.points,
    required this.trendLabel,
    this.title = 'Market Volatility',
    this.subtitle = '30-day historical trend',
    this.high,
    this.low,
    this.xLabels = const ['Oct 14', 'Oct 28', 'Today'],
    this.trendPositive = false,
  });

  final List<MarketPoint> points;
  final String trendLabel;
  final String title;
  final String subtitle;

  /// Optional ("label", normalized-x 0..1) markers for the peak / trough.
  final ({String text, double t})? high;
  final ({String text, double t})? low;
  final List<String> xLabels;
  final bool trendPositive;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 4),
                    Text(subtitle, style: theme.textTheme.bodyMedium),
                  ],
                ),
              ),
              _TrendBadge(label: trendLabel, positive: trendPositive),
            ],
          ),
          const SizedBox(height: 20),
          AspectRatio(
            aspectRatio: 1.9,
            child: CustomPaint(
              painter: _ChartPainter(points: points, high: high, low: low),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (var i = 0; i < xLabels.length; i++)
                Text(
                  xLabels[i],
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight:
                        i == xLabels.length - 1 ? FontWeight.w700 : FontWeight.w500,
                    color: i == xLabels.length - 1
                        ? AppColors.textPrimary
                        : AppColors.textSecondary,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TrendBadge extends StatelessWidget {
  const _TrendBadge({required this.label, required this.positive});
  final String label;
  final bool positive;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            positive ? Icons.trending_up : Icons.trending_down,
            size: 16,
            color: AppColors.mint,
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _ChartPainter extends CustomPainter {
  _ChartPainter({required this.points, this.high, this.low});

  final List<MarketPoint> points;
  final ({String text, double t})? high;
  final ({String text, double t})? low;

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2) return;

    const topPad = 14.0;
    const bottomPad = 6.0;
    final chartH = size.height - topPad - bottomPad;

    Offset at(double t, double v) =>
        Offset(t * size.width, topPad + (1 - v) * chartH);

    // Faint baseline grid lines.
    final grid = Paint()
      ..color = AppColors.border.withValues(alpha: 0.5)
      ..strokeWidth = 1;
    for (final y in [0.25, 0.55, 0.85]) {
      canvas.drawLine(
        Offset(0, topPad + y * chartH),
        Offset(size.width, topPad + y * chartH),
        grid,
      );
    }

    // Build a smooth (Catmull-Rom-ish) path through the points.
    final pts = <Offset>[
      for (var i = 0; i < points.length; i++)
        at(i / (points.length - 1), points[i].value),
    ];

    final path = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (var i = 0; i < pts.length - 1; i++) {
      final p0 = i == 0 ? pts[i] : pts[i - 1];
      final p1 = pts[i];
      final p2 = pts[i + 1];
      final p3 = i + 2 < pts.length ? pts[i + 2] : p2;
      final cp1 = Offset(p1.dx + (p2.dx - p0.dx) / 6, p1.dy + (p2.dy - p0.dy) / 6);
      final cp2 = Offset(p2.dx - (p3.dx - p1.dx) / 6, p2.dy - (p3.dy - p1.dy) / 6);
      path.cubicTo(cp1.dx, cp1.dy, cp2.dx, cp2.dy, p2.dx, p2.dy);
    }

    // Soft area fill under the line.
    final fillPath = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(
      fillPath,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.mint.withValues(alpha: 0.18),
            AppColors.mint.withValues(alpha: 0.0),
          ],
        ).createShader(Offset.zero & size),
    );

    // The line.
    canvas.drawPath(
      path,
      Paint()
        ..color = AppColors.mint
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    // Markers.
    if (high != null) {
      _marker(canvas, at(high!.t, _valueAt(high!.t)), high!.text,
          AppColors.warning, above: true);
    }
    if (low != null) {
      _marker(canvas, at(low!.t, _valueAt(low!.t)), low!.text,
          AppColors.priceGreen, above: false);
    }
  }

  double _valueAt(double t) {
    final pos = t * (points.length - 1);
    final i = pos.floor().clamp(0, points.length - 1);
    final j = (i + 1).clamp(0, points.length - 1);
    return points[i].value + (points[j].value - points[i].value) * (pos - i);
  }

  void _marker(Canvas canvas, Offset p, String text, Color color,
      {required bool above}) {
    // Dot.
    canvas.drawCircle(p, 6, Paint()..color = color);
    canvas.drawCircle(
        p, 6, Paint()..color = AppColors.background..style = PaintingStyle.stroke..strokeWidth = 2);

    // Label chip.
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: AppColors.onMint,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    const padH = 8.0, padV = 4.0;
    final w = tp.width + padH * 2;
    final h = tp.height + padV * 2;
    final dy = above ? p.dy - 14 - h : p.dy + 14;
    var dx = p.dx - w / 2;
    final rect = Rect.fromLTWH(dx, dy, w, h);
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(6)),
      Paint()..color = color,
    );
    tp.paint(canvas, Offset(dx + padH, dy + padV));
  }

  @override
  bool shouldRepaint(covariant _ChartPainter old) =>
      old.points != points || old.high != high || old.low != low;
}
