import 'package:belajar_flutter/on_off_indicator.dart';
import 'package:belajar_flutter/states.dart';
import 'package:flutter/material.dart';

class StateViewer extends StatefulWidget {
  final States initialState;
  final void Function(States state)? onStateChanged;
  const StateViewer({
    super.key,
    this.onStateChanged,
    required this.initialState,
  });

  @override
  State<StateViewer> createState() => _StateViewerState();
}

class _StateViewerState extends State<StateViewer> {
  late States _states;

  @override
  void initState() {
    super.initState();
    _states = widget.initialState;
  }

  @override
  Widget build(BuildContext context) {
    return UnconstrainedBox(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _states = States.values[(_states.index + 1) % States.values.length];
          });
          if (widget.onStateChanged != null) {
            widget.onStateChanged!(_states);
          }
        },

        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(22.5),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 15),
            ],
          ),
          child: Column(
            children: [
              OnOffIndicator(color: Colors.red, isOn: _states == States.danger),
              OnOffIndicator(
                color: Colors.yellow,
                isOn: _states == States.warning,
              ),
              const SizedBox(width: 5),
              OnOffIndicator(
                color: Colors.lightGreen,
                isOn: _states == States.safe,
              ),
              const SizedBox(width: 5),
            ],
          ),
        ),
      ),
    );
  }
}
