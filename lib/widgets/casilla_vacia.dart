import 'package:flutter/material.dart';

class CasillaVaciaw extends StatelessWidget {
  final double ladoCelda;
  final String coordenada; // Nuestro secreto
  final VoidCallback onPressed;
  final bool isMoveTarget;

  const CasillaVaciaw({
    super.key,
    required this.ladoCelda,
    required this.coordenada,
    required this.onPressed,
    this.isMoveTarget = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isMoveTarget) {
      const gold = Color(0xFFFFC857);
      return SizedBox(
        width: ladoCelda,
        height: ladoCelda,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onPressed,
          child: Padding(
            padding: EdgeInsets.all(ladoCelda * 0.05),
            child: Container(
              width: ladoCelda,
              height: ladoCelda,
              decoration: BoxDecoration(
                color: gold.withValues(alpha: 0.16),
                border: Border.all(color: gold, width: 2),
                borderRadius: BorderRadius.circular(ladoCelda * 0.05),
              ),
              child: Icon(
                Icons.arrow_downward_rounded,
                color: gold,
                size: ladoCelda * 0.32,
              ),
            ),
          ),
        ),
      );
    }

    final double tamanoBoton = ladoCelda * 0.9; // 90% como te gustó
    final double radioBorde = ladoCelda * 0.05; // Radio proporcional

    return Container(
      width: ladoCelda,
      height: ladoCelda,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.transparent), // Sin borde
      ),
      child: Center(
        child: SizedBox(
          width: tamanoBoton,
          height: tamanoBoton,
          child: ElevatedButton(
            onPressed: onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey[300],
              foregroundColor: Colors.grey[600],
              elevation: 4,
              padding: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(radioBorde),
              ),
            ),
            child: Icon(Icons.add, size: tamanoBoton * 0.4),
          ),
        ),
      ),
    );
  }
}
