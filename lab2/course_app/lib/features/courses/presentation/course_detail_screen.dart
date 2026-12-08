import 'dart:async';

import 'package:course_app/features/courses/domain/entities/course.dart';
import 'package:course_app/features/enrollments/domain/entities/enrollment.dart';
import 'package:course_app/features/enrollments/presentation/enrollments_notifier.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class CourseDetailScreen extends StatefulWidget {
  const CourseDetailScreen({super.key, required this.course});

  static const String routeName = '/course-detail';
  final Course course;

  @override
  State<CourseDetailScreen> createState() => _CourseDetailScreenState();
}

class _CourseDetailScreenState extends State<CourseDetailScreen> {
  bool _adding = false;

  Future<void> _openUri(Uri uri) async {
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not open ${uri.toString()}')),
      );
    }
  }

  Future<void> _addToCollection() async {
    if (_adding) return;
    setState(() => _adding = true);
    try {
      final draft = Enrollment(
        id: '',
        courseTitle: widget.course.title,
        targetDate: DateTime.now().add(const Duration(days: 30)),
        status: 'Planned',
        progressPercent: 0,
        notes: 'Added from catalogue (#${widget.course.id})',
      );
      await context.read<EnrollmentsNotifier>().addEnrollment(draft);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Added to My Enrollments')),
      );
    } on Exception catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to add: $e')),
      );
    } finally {
      if (mounted) setState(() => _adding = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final course = widget.course;
    final webUrl = course.instructor.websiteUrl;
    return Scaffold(
      appBar: AppBar(title: Text(course.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(course.title, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text(
            '${course.formattedPrice} • ${course.lessonsCount} lessons',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          Text(course.description),
          const Divider(height: 32),
          Text(
            'Instructor: ${course.instructor.name}',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.email_outlined),
            title: Text(course.instructor.email),
            onTap: () => unawaited(
              _openUri(Uri(scheme: 'mailto', path: course.instructor.email)),
            ),
          ),
          if (webUrl != null && webUrl.isNotEmpty)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.public),
              title: Text(webUrl),
              onTap: () => unawaited(_openUri(Uri.parse(webUrl))),
            ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: _adding ? null : _addToCollection,
            icon: _adding
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.bookmark_add_outlined),
            label: const Text('Add to My Collection'),
          ),
        ],
      ),
    );
  }
}
