import 'dart:async';

import 'package:course_app/core/api/api_exception.dart';
import 'package:course_app/features/courses/presentation/widgets/async_state_views.dart';
import 'package:course_app/features/enrollments/domain/entities/enrollment.dart';
import 'package:course_app/features/enrollments/presentation/enrollment_form_screen.dart';
import 'package:course_app/features/enrollments/presentation/enrollments_notifier.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class EnrollmentsScreen extends StatelessWidget {
  const EnrollmentsScreen({super.key});

  Future<void> _openForm(BuildContext context, [Enrollment? existing]) async {
    final saved = await Navigator.of(context).push<Enrollment>(
      MaterialPageRoute<Enrollment>(
        builder: (_) => EnrollmentFormScreen(existing: existing),
      ),
    );
    if (saved == null || !context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Saved "${saved.courseTitle}"')),
    );
  }

  Future<void> _confirmDelete(BuildContext context, Enrollment item) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Remove enrollment?'),
        content: Text('Delete "${item.courseTitle}" from your collection?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    await context.read<EnrollmentsNotifier>().removeEnrollment(item.id);
  }

  @override
  Widget build(BuildContext context) {
    final notifier = context.watch<EnrollmentsNotifier>();
    return Scaffold(
      appBar: AppBar(title: const Text('My Collection')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => unawaited(_openForm(context)),
        icon: const Icon(Icons.add),
        label: const Text('New Plan'),
      ),
      body: _buildBody(context, notifier),
    );
  }

  Widget _buildBody(BuildContext context, EnrollmentsNotifier notifier) {
    if (notifier.loading) {
      return const LoadingStateView(message: 'Loading collection…');
    }
    final err = notifier.error;
    if (err != null) {
      final msg = switch (err) {
        NoConnectionException() => 'Offline — cannot reach collection server.',
        UnauthorizedException() => 'Unauthorized — sign in again.',
        NotFoundException() => 'Collection resource not found.',
        ServerException(:final statusCode) => 'Server error ($statusCode).',
        BadResponseException(:final message) => 'Bad response: $message',
      };
      return ErrorStateView(
        message: msg,
        onRetry: () => unawaited(context.read<EnrollmentsNotifier>().load()),
      );
    }
    if (notifier.items.isEmpty) {
      return EmptyStateView(
        message: 'Your study collection is empty.',
        actionLabel: 'Add first course plan',
        onAction: () => unawaited(_openForm(context)),
      );
    }
    return RefreshIndicator(
      onRefresh: () => context.read<EnrollmentsNotifier>().load(),
      child: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: notifier.items.length,
        itemBuilder: (context, index) {
          final item = notifier.items[index];
          return Card(
            child: ListTile(
              onTap: () => unawaited(_openForm(context, item)),
              title: Text(item.courseTitle),
              subtitle: Text('${item.status} • ${item.progressPercent}%'),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: () => unawaited(_confirmDelete(context, item)),
              ),
            ),
          );
        },
      ),
    );
  }
}
