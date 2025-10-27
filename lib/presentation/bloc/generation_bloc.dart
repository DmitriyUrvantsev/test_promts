import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/utils/mock_api.dart';

part 'generation_event.dart';
part 'generation_state.dart';

class GenerationBloc extends Bloc<GenerationEvent, GenerationState> {
  String _currentPrompt = '';

  GenerationBloc() : super(PromptInputState('')) {
    on<PromptChanged>(_onPromptChanged);
    on<GeneratePressed>(_onGeneratePressed);
    on<TryAnotherPressed>(_onTryAnotherPressed);
    on<RetryPressed>(_onRetryPressed);
    on<BackToPrompt>(_onBackToPrompt);
    on<ClearPrompt>(_onClearPrompt);
  }

  String get currentPrompt => _currentPrompt;

  void _onPromptChanged(PromptChanged event, Emitter<GenerationState> emit) {
    _currentPrompt = event.prompt;
    emit(PromptInputState(_currentPrompt));
  }

 bool _isGenerating = false;

Future<void> _generateImage(Emitter<GenerationState> emit) async {
  if (_currentPrompt.isEmpty || _isGenerating) return;

  _isGenerating = true;
  emit(Generating(_currentPrompt));

  try {
    final imageUrl = await generate(_currentPrompt);
    emit(GenerationSuccess(imageUrl));
  } catch (e) {
    emit(GenerationError(e.toString().replaceFirst('Exception: ', '')));
  } finally {
    _isGenerating = false;
  }
}

  Future<void> _onGeneratePressed(
      GeneratePressed event, Emitter<GenerationState> emit) async {
    await _generateImage(emit);
  }

  Future<void> _onTryAnotherPressed(
      TryAnotherPressed event, Emitter<GenerationState> emit) async {
    await _generateImage(emit);
  }

  void _onRetryPressed(RetryPressed event, Emitter<GenerationState> emit) {
    add(TryAnotherPressed());
  }

  void _onBackToPrompt(BackToPrompt event, Emitter<GenerationState> emit) {
    emit(PromptInputState(_currentPrompt));
  }

  void _onClearPrompt(ClearPrompt event, Emitter<GenerationState> emit) {
    _currentPrompt = '';
    emit(PromptInputState(''));
  }
}
