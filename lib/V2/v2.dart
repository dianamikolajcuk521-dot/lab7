import 'package:flutter/material.dart';

class V2 extends StatefulWidget {
  const V2({super.key});

  @override
  State<V2> createState() => _V2State();
}

class _V2State extends State<V2> {
  double _tl = 0.0;
  double _tr = 0.0;
  double _bl = 0.0;
  double _br = 0.0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 150,
          height: 150,
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(_tl),
              topRight: Radius.circular(_tr),
              bottomLeft: Radius.circular(_bl),
              bottomRight: Radius.circular(_br),
            ),
          ),
        ),
        const SizedBox(height: 24),

        // Верхні кути
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Column(
              children: [
                Text("TL: ${_tl.toStringAsFixed(2)}"),
                Slider(
                  value: _tl,
                  min: 0,
                  max: 75,
                  onChanged: (val) => setState(() => _tl = val),
                ),
              ],
            ),
            Column(
              children: [
                Text("TR: ${_tr.toStringAsFixed(2)}"),
                Slider(
                  value: _tr,
                  min: 0,
                  max: 75,
                  onChanged: (val) => setState(() => _tr = val),
                ),
              ],
            ),
          ],
        ),

        // Нижні кути
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Column(
              children: [
                Text("BL: ${_bl.toStringAsFixed(2)}"),
                Slider(
                  value: _bl,
                  min: 0,
                  max: 75,
                  onChanged: (val) => setState(() => _bl = val),
                ),
              ],
            ),
            Column(
              children: [
                Text("BR: ${_br.toStringAsFixed(2)}"),
                Slider(
                  value: _br,
                  min: 0,
                  max: 75,
                  onChanged: (val) => setState(() => _br = val),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
