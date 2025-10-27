part of 'generation_bloc.dart';

abstract class GenerationEvent {}

class PromptChanged extends GenerationEvent {
  final String prompt;
  PromptChanged(this.prompt);
}

class GeneratePressed extends GenerationEvent {}

class TryAnotherPressed extends GenerationEvent {}

class RetryPressed extends GenerationEvent {}

class BackToPrompt extends GenerationEvent {}

class ClearPrompt extends GenerationEvent {}