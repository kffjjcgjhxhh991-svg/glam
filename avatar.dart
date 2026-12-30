import 'package:flutter/material.dart';
import '../data/items.dart';

class Avatar extends StatelessWidget {
  final Map<String, String> look;
  const Avatar(this.look, {super.key});
  @override
  Widget build(BuildContext context) => FittedBox(
      child: CustomPaint(size: const Size(300, 520), painter: _P(Map.of(look))));
}

class _P extends CustomPainter {
  final Map<String, String> look;
  _P(this.look);

  @override
  void paint(Canvas c, Size size) {
    I it(String k) => item(look[k]!);
    Paint p(int v, [double a = 1]) => Paint()..color = Color(v).withOpacity(a);
    Paint line(Color col, double w) => Paint()
      ..color = col..strokeWidth = w..style = PaintingStyle.stroke..strokeCap = StrokeCap.round;
    void oval(double x, double y, double w, double h, Paint q) =>
        c.drawOval(Rect.fromCenter(center: Offset(x, y), width: w, height: h), q);
    void dot(double x, double y, double r, Paint q) => c.drawCircle(Offset(x, y), r, q);

    final skin = it('foundation').color, hair = it('hair'), hj = it('hijab'), d = it('dress');
    // glowing stage
    oval(150, 495, 260, 45, p(0xFFFFD54F, .6));
    oval(150, 490, 230, 34, p(0xFFFFFFFF, .9));
    // hair or hijab behind
    if (hj.style == 1) {
      oval(150, 135, 124, 165, p(hj.color));
    } else if (hj.style == 0) {
      if (hair.style == 0) c.drawRRect(RRect.fromLTRBR(93, 65, 207, 300, const Radius.circular(55)), p(hair.color));
      if (hair.style == 1) dot(150, 58, 28, p(hair.color));
      if (hair.style == 2) c.drawRRect(RRect.fromLTRBR(97, 65, 203, 160, const Radius.circular(45)), p(hair.color));
    }
    // neck, arms, shoes
    c.drawRect(const Rect.fromLTRB(139, 140, 161, 190), p(skin));
    final arm = line(Color(d.style == 0 ? skin : d.color), 15);
    c.drawLine(const Offset(120, 192), const Offset(88, 300), arm);
    c.drawLine(const Offset(180, 192), const Offset(212, 300), arm);
    dot(87, 306, 8, p(skin)); dot(213, 306, 8, p(skin));
    oval(132, 484, 28, 14, p(it('shoes').color));
    oval(168, 484, 28, 14, p(it('shoes').color));
    // dress
    final wide = d.style == 2 ? 65.0 : 120.0;
    final top = d.style == 0 ? 190.0 : 170.0;
    final dress = Path()
      ..moveTo(116, top)..quadraticBezierTo(150, top + 16, 184, top)
      ..lineTo(172, 258)
      ..quadraticBezierTo(150 + wide * .7, 340, 150 + wide, 470)
      ..quadraticBezierTo(150, 500, 150 - wide, 470)
      ..quadraticBezierTo(150 - wide * .7, 340, 128, 258)..close();
    c.drawPath(dress, p(d.color));
    c.drawPath(dress, line(const Color(0xFFFFD700), 2));
    for (var k = 0; k < 45; k++) {
      final y = 280 + (k * 37 % 180).toDouble();
      dot(150 + ((k * 53 % 100) - 50) * (y - 220) / 250 * wide / 80, y, 1.6, p(0xFFFFFFFF, .9));
    }
    c.drawLine(const Offset(128, 258), const Offset(172, 258), line(const Color(0xFFFFD700), 6));
    // face
    oval(150, 110, 82, 98, p(skin));
    for (final x in [132.0, 168.0]) {
      oval(x, 108, 21, 9, p(it('shadow').color, .75));
      oval(x, 115, 19, 12, p(0xFFFFFFFF));
      dot(x, 115, 6, p(0xFF5D3A1A)); dot(x, 115, 3, p(0xFF000000)); dot(x + 2, 113, 1.8, p(0xFFFFFFFF));
      final side = x < 150 ? -1.0 : 1.0;
      final lid = line(Colors.black, it('lashes').style == 1 ? 3 : 1.6);
      c.drawArc(Rect.fromCenter(center: Offset(x, 115), width: 20, height: 13), 3.3, 2.8, false, lid);
      c.drawLine(Offset(x + side * 9, 112), Offset(x + side * 13, it('lashes').style == 1 ? 105 : 109), lid);
      final e = it('liner').style;
      if (e > 0) c.drawLine(Offset(x + side * 9, 115), Offset(x + side * (12 + e * 4), 113 - e * 3), line(Colors.black, e + 1));
      c.drawArc(Rect.fromCenter(center: Offset(x, 103), width: 25, height: 14), 3.6, 2.2, false, line(const Color(0xFF4E342E), 2.5));
      oval(150 + side * 25, 131, 18, 11, p(it('blush').color, .4));
    }
    c.drawArc(const Rect.fromLTRB(146, 123, 154, 132), .3, 2.5, false, line(Colors.brown, 1.2));
    c.drawPath(Path()..moveTo(138, 141)..quadraticBezierTo(144, 136, 150, 140)
      ..quadraticBezierTo(156, 136, 162, 141)..quadraticBezierTo(150, 153, 138, 141), p(it('lip').color));
    // front hair / hijab
    if (hj.style == 1) {
      final wrap = Path()..fillType = PathFillType.evenOdd
        ..addOval(Rect.fromCenter(center: const Offset(150, 108), width: 110, height: 128))
        ..addOval(Rect.fromCenter(center: const Offset(150, 115), width: 74, height: 90));
      c.drawPath(wrap, p(hj.color));
      c.drawPath(Path()..moveTo(105, 140)..quadraticBezierTo(150, 180, 195, 140)
        ..lineTo(188, 212)..quadraticBezierTo(150, 235, 112, 212)..close(), p(hj.color));
    } else {
      c.drawPath(Path()..moveTo(108, 112)..cubicTo(105, 42, 195, 42, 192, 112)
        ..quadraticBezierTo(180, 72, 152, 68)..quadraticBezierTo(122, 78, 108, 112),
        p(hj.style == 2 ? hj.color : hair.color));
      if (hj.style == 2) dot(150, 62, 13, p(hj.color));
    }
    // accessories
    final cr = it('crown'), nk = it('necklace'), er = it('earrings'), bag = it('bag');
    if (cr.price > 0) {
      c.drawPath(Path()..moveTo(123, 66)..lineTo(120, 40)..lineTo(137, 52)..lineTo(150, 28)
        ..lineTo(163, 52)..lineTo(180, 40)..lineTo(177, 66)..close(), p(cr.color));
      dot(150, 53, 4, p(0xFFE91E63));
    }
    for (var k = 0; k < 9; k++) {
      final t = (k - 4) / 4;
      if (nk.id != 'n0') dot(150 + t * 18, 188 - t * t * 16, 2.8, p(nk.color));
    }
    if (er.id != 'r0' && hj.style != 1) {
      for (final x in [108.0, 192.0]) { dot(x, 128, 3, p(er.color)); oval(x, 140, 7, 12, p(er.color)); }
    }
    if (bag.id != 'g0') {
      c.drawArc(const Rect.fromLTRB(200, 295, 228, 335), 3.14, 3.14, false, line(Color(bag.color), 3));
      c.drawRRect(RRect.fromLTRBR(194, 312, 236, 342, const Radius.circular(8)), p(bag.color));
    }
  }

  @override
  bool shouldRepaint(_P o) => true;
}
