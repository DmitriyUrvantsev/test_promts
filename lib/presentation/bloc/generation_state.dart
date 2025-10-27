part of 'generation_bloc.dart';

abstract class GenerationState {}

class PromptInputState extends GenerationState {
  final String prompt;
  PromptInputState(this.prompt);
}

class Generating extends GenerationState {
  final String prompt;
  Generating(this.prompt);
}

class GenerationSuccess extends GenerationState {
  final String imageUrl;
  GenerationSuccess(this.imageUrl);
}

class GenerationError extends GenerationState {
  final String message;
  GenerationError(this.message);
}
