import 'package:flutter/material.dart';
import 'package:rick_and_morty_clean/core/widgets/message_view.dart';

class ErrorStateView extends StatelessWidget {
  const ErrorStateView({
    required this.message,
    required this.onRetry,
    super.key,
  });

  final String message;

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return MessageView(
      icon: Icons.error_outline_rounded,
      title: 'Что-то пошло не так',
      message: message,
      actionLabel: 'Повторить',
      onAction: onRetry,
    );
  }
}

class OfflineStateView extends StatelessWidget {
  const OfflineStateView({required this.onRetry, super.key});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return MessageView(
      icon: Icons.wifi_off_rounded,
      title: 'Нет подключения',
      message: 'Проверьте соединение с интернетом и попробуйте снова.',
      actionLabel: 'Повторить',
      onAction: onRetry,
    );
  }
}

class EmptyStateView extends StatelessWidget {
  const EmptyStateView({
    this.title = 'Ничего не найдено',
    this.message = 'Попробуйте изменить параметры поиска или фильтры.',
    this.onAction,
    this.actionLabel,
    super.key,
  });

  final String title;

  final String message;

  final VoidCallback? onAction;

  final String? actionLabel;

  @override
  Widget build(BuildContext context) {
    return MessageView(
      icon: Icons.search_off_rounded,
      title: title,
      message: message,
      actionLabel: actionLabel,
      onAction: onAction,
    );
  }
}
