import 'package:flutter/material.dart';
import 'package:app89/constantes.dart' as cons;
import 'dart:math';

class Principal extends StatefulWidget {
  const Principal({super.key});

  @override
  State<Principal> createState() => _PrincipalState();
}

class _PrincipalState extends State<Principal> {
  late List<List<Color>> gridColors;

  final List<List<Color>> initialColors = List.generate(
    6,
    (rowIndex) => List.generate(
      4,
      (colIndex) {
        if (rowIndex == 2) {
          // Fila 3: colores fijos
          if (colIndex == 0) return cons.azul1;
          if (colIndex == 1) return cons.azul2;
          if (colIndex == 2) return cons.azul3;
          return cons.gris;
        }
        // Otras filas: colores aleatorios
        return getRandomColor();
      },
    ),
  );

  @override
  void initState() {
    super.initState();
    gridColors = initialColors.map((row) => List<Color>.from(row)).toList();
  }

  void _exchangeRow3(int col) {
    setState(() {
      // Solo intercambia en la fila 3 (índice 2)
      if (col == 0 || col == 3) {
        final temp = gridColors[2][0];
        gridColors[2][0] = gridColors[2][3];
        gridColors[2][3] = temp;
      } else if (col == 1 || col == 2) {
        final temp = gridColors[2][1];
        gridColors[2][1] = gridColors[2][2];
        gridColors[2][2] = temp;
      }
    });
  }

  void _randomizeRow5Rest() {
    setState(() {
      for (int c = 1; c < 4; c++) {
        gridColors[4][c] = getRandomColor();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GridView.builder(
        itemCount: 24,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
        ),
        itemBuilder: (context, index) {
          int row = index ~/ 4;
          int col = index % 4;

          return InkWell(
            onTap: () {
              // --- Row 0: cada celda cambia su color aleatoriamente ---
              if (row == 0) {
                setState(() {
                  gridColors[row][col] = getRandomColor();
                });
              }
              // --- Row 2: intercambios especiales ---
              else if (row == 2) {
                _exchangeRow3(col);
              }
              // --- Row 4: primer celda cambia el resto ---
              else if (row == 4 && col == 0) {
                _randomizeRow5Rest();
              }
            },
            child: Container(
              decoration: BoxDecoration(
                color: gridColors[row][col],
                border: Border.all(color: Colors.black12, width: 0.5),
              ),
            ),
          );
        },
      ),
    );
  }
}

Color getRandomColor() {
  Random random = Random();
  return Color.fromARGB(
    255,
    random.nextInt(256),
    random.nextInt(256),
    random.nextInt(256),
  );
}