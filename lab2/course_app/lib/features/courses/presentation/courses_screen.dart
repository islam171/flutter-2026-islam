import 'dart:async';

import 'package:course_app/core/api/api_exception.dart';
import 'package:course_app/features/courses/domain/entities/course.dart';
import 'package:course_app/features/courses/presentation/course_detail_screen.dart';
import 'package:course_app/features/courses/presentation/courses_notifier.dart';
import 'package:course_app/features/courses/presentation/widgets/async_state_views.dart';
import 'package:course_app/features/courses/presentation/widgets/course_tile.dart';
import 'package:course_app/features/courses/presentation/widgets/offline_banner.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CoursesScreen extends StatefulWidget {
  const CoursesScreen({super.key});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () {
      if (!mounted) return;
      unawaited(context.read<CoursesNotifier>().load(searchQuery: value));
    });
  }

  @override
  Widget build(BuildContext context) {
    final notifier = context.watch<CoursesNotifier>();
    return Scaffold(
      appBar: AppBar(title: const Text('Course Catalogue')),
      body: Column(
        children: [
          if (notifier.isOfflineStale) const OfflineBanner(),
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _searchController,
              textInputAction: TextInputAction.search,
              onChanged: _onSearchChanged,
              onSubmitted: (v) =>
                  unawaited(context.read<CoursesNotifier>().load(searchQuery: v)),
              onTapOutside: (_) => FocusScope.of(context).unfocus(),
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search courses…',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(child: _buildBody(context, notifier)),
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context, CoursesNotifier notifier) {
    if (notifier.loading) {
      return const LoadingStateView(message: 'Loading courses…');
    }
    final err = notifier.error;
    if (err != null) {
      final msg = switch (err) {
        NoConnectionException() => 'No connection. Check your network.',
        UnauthorizedException() => 'Session expired. Please sign in again.',
        NotFoundException() => 'Course catalogue endpoint not found.',
        ServerException(:final statusCode) =>
          'Server error ($statusCode). Try again.',
        BadResponseException(:final message) => 'Bad data: $message',
      };
      return ErrorStateView(
        message: msg,
        onRetry: () => unawaited(context.read<CoursesNotifier>().load()),
      );
    }
    if (notifier.items.isEmpty) {
      return EmptyStateView(
        message: 'No courses matched your search.',
        actionLabel: 'Reset search',
        onAction: () {
          _searchController.clear();
          unawaited(context.read<CoursesNotifier>().load(searchQuery: ''));
        },
      );
    }
    return RefreshIndicator(
      onRefresh: () => context.read<CoursesNotifier>().load(),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 600;
          if (!isWide) {
            return ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: notifier.items.length,
              itemBuilder: (context, index) =>
                  _buildItem(context, notifier.items[index]),
            );
          }
          return GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 3.2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            itemCount: notifier.items.length,
            itemBuilder: (context, index) =>
                _buildItem(context, notifier.items[index]),
          );
        },
      ),
    );
  }

  Widget _buildItem(BuildContext context, Course course) {
    return CourseTile(
      course: course,
      onTap: () => Navigator.of(context).pushNamed(
        CourseDetailScreen.routeName,
        arguments: course,
      ),
    );
  }
}
