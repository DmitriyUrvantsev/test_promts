import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/generation_bloc.dart';

class PromptInputScreen extends StatefulWidget {
  const PromptInputScreen({super.key});

  @override
  State<PromptInputScreen> createState() => _PromptInputScreenState();
}

class _PromptInputScreenState extends State<PromptInputScreen> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: context.read<GenerationBloc>().currentPrompt,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<GenerationBloc, GenerationState>(
      listener: (context, state) {
        if (state is PromptInputState) {
          if (_controller.text != state.prompt) {
            _controller.text = state.prompt;
            _controller.selection = TextSelection.fromPosition(
              TextPosition(offset: state.prompt.length),
            );
          }
        }
      },
      child: TextField(
        controller: _controller,
        onChanged: (value) {
          context.read<GenerationBloc>().add(PromptChanged(value));
        },
        maxLines: 3,
        decoration: InputDecoration(
          hintText: 'Describe what you want to see…',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          filled: true,
          fillColor: Colors.grey[50],
          contentPadding: const EdgeInsets.all(16),
        ),
      ),
    );
  }
}
