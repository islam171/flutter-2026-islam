import 'dart:async';

import 'package:course_app/features/enrollments/domain/entities/enrollment.dart';
import 'package:course_app/features/enrollments/presentation/enrollments_notifier.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class EnrollmentFormScreen extends StatefulWidget {
  const EnrollmentFormScreen({super.key, this.existing});

  final Enrollment? existing;

  @override
  State<EnrollmentFormScreen> createState() => _EnrollmentFormScreenState();
}

class _EnrollmentFormScreenState extends State<EnrollmentFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _dateController;
  late final TextEditingController _notesController;
  late DateTime _targetDate;
  late String _status;
  late int _progress;
  bool _saving = false;
  bool _allowPopAfterSave = false;

  static const _statuses = <String>['Planned', 'In Progress', 'Completed'];

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _titleController = TextEditingController(text: e?.courseTitle ?? '');
    _targetDate = e?.targetDate ?? DateTime.now().add(const Duration(days: 14));
    _dateController = TextEditingController(text: _formatDate(_targetDate));
    _notesController = TextEditingController(text: e?.notes ?? '');
    _status = e?.status ?? 'Planned';
    _progress = e?.progressPercent ?? 0;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _dateController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  String _formatDate(DateTime dt) =>
      '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';

  bool get _isDirty {
    final e = widget.existing;
    if (e == null) {
      return _titleController.text.isNotEmpty || _notesController.text.isNotEmpty;
    }
    return _titleController.text != e.courseTitle ||
        _notesController.text != e.notes ||
        _status != e.status ||
        _progress != e.progressPercent;
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _targetDate,
      firstDate: DateTime(2025),
      lastDate: DateTime(2030),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _targetDate = picked;
      _dateController.text = _formatDate(picked);
    });
  }

  Future<void> _save() async {
    if (_saving || !(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _saving = true);
    try {
      final notifier = context.read<EnrollmentsNotifier>();
      final draft = Enrollment(
        id: widget.existing?.id ?? '',
        courseTitle: _titleController.text.trim(),
        targetDate: _targetDate,
        status: _status,
        progressPercent: _progress,
        notes: _notesController.text.trim(),
      );
      final saved = widget.existing == null
          ? await notifier.addEnrollment(draft)
          : await notifier.editEnrollment(draft);
      if (!mounted) return;
      _allowPopAfterSave = true;
      Navigator.of(context).pop(saved);
    } on Exception catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Save failed: $e')),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _allowPopAfterSave || !_isDirty,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final discard = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Discard changes?'),
            content: const Text('You have unsaved edits on this form.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(false),
                child: const Text('Keep editing'),
              ),
              FilledButton(
                onPressed: () => Navigator.of(ctx).pop(true),
                child: const Text('Discard'),
              ),
            ],
          ),
        );
        if (discard == true && mounted) {
          setState(() => _allowPopAfterSave = true);
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.existing == null ? 'New Plan' : 'Edit Plan'),
        ),
        body: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextFormField(
                controller: _titleController,
                textInputAction: TextInputAction.next,
                onTapOutside: (_) => FocusScope.of(context).unfocus(),
                decoration: const InputDecoration(
                  labelText: 'Course Title',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    (v == null || v.trim().length < 3) ? 'Min 3 characters' : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _status,
                decoration: const InputDecoration(
                  labelText: 'Status',
                  border: OutlineInputBorder(),
                ),
                items: _statuses
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _status = val);
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _dateController,
                readOnly: true,
                onTap: () => unawaited(_pickDate()),
                decoration: const InputDecoration(
                  labelText: 'Target Completion Date',
                  suffixIcon: Icon(Icons.calendar_today),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _notesController,
                textInputAction: TextInputAction.done,
                maxLines: 3,
                onTapOutside: (_) => FocusScope.of(context).unfocus(),
                decoration: const InputDecoration(
                  labelText: 'Study Notes',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: _saving ? null : () => unawaited(_save()),
                child: _saving
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
