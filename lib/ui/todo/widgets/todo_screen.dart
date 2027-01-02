import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sample_flutter/domain/models/todo/todo.dart';
import 'package:sample_flutter/ui/core/l10n/app_localizations.dart';
import 'package:sample_flutter/ui/core/ui/app_bar.dart';
import 'package:sample_flutter/ui/todo/view_models/todo_viewmodel.dart';

class TodoScreen extends ConsumerWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final todos = ref.watch(todoViewModelProvider);

    return Scaffold(
      appBar: CustomAppBar(title: l10n.todo_list_title),
      body: todos.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l10n.todo_load_error),
              TextButton(
                onPressed: () => ref.invalidate(todoViewModelProvider),
                child: Text(l10n.todo_retry),
              ),
            ],
          ),
        ),
        data: (items) => ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) =>
              _TodoListTile(key: ValueKey(items[index].id), todo: items[index]),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.todo_add,
        onPressed: todos.isLoading || todos.hasError
            ? null
            : () => showDialog<void>(
                context: context,
                barrierDismissible: false,
                builder: (context) => const _CreateTodoDialog(),
              ),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _TodoListTile extends ConsumerStatefulWidget {
  const _TodoListTile({super.key, required this.todo});

  final Todo todo;

  @override
  ConsumerState<_TodoListTile> createState() => _TodoListTileState();
}

class _TodoListTileState extends ConsumerState<_TodoListTile> {
  bool _isUpdating = false;

  Future<void> _runAction(
    Future<void> Function() action,
    String errorMessage,
  ) async {
    if (_isUpdating) return;
    setState(() => _isUpdating = true);
    try {
      await action();
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..removeCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(errorMessage)));
      }
    } finally {
      if (mounted) setState(() => _isUpdating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final todo = widget.todo;
    return ListTile(
      title: Text(
        todo.title,
        style: todo.finished
            ? const TextStyle(decoration: TextDecoration.lineThrough)
            : null,
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ElevatedButton(
            onPressed: _isUpdating || todo.finished
                ? null
                : () => _runAction(
                    () =>
                        ref.read(todoViewModelProvider.notifier).complete(todo),
                    l10n.todo_complete_error,
                  ),
            child: Text(l10n.todo_complete),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            onPressed: _isUpdating
                ? null
                : () => _runAction(
                    () => ref
                        .read(todoViewModelProvider.notifier)
                        .delete(todo.id),
                    l10n.todo_delete_error,
                  ),
            child: Text(l10n.todo_delete),
          ),
        ],
      ),
    );
  }
}

class _CreateTodoDialog extends ConsumerStatefulWidget {
  const _CreateTodoDialog();

  @override
  ConsumerState<_CreateTodoDialog> createState() => _CreateTodoDialogState();
}

class _CreateTodoDialogState extends ConsumerState<_CreateTodoDialog> {
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();
  bool _saving = false;
  bool _hasError = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _create() async {
    if (_saving || !_formKey.currentState!.validate()) return;

    setState(() {
      _saving = true;
      _hasError = false;
    });

    try {
      await ref
          .read(todoViewModelProvider.notifier)
          .create(_controller.text.trim());
      if (mounted) Navigator.of(context).pop();
    } catch (error) {
      if (mounted) {
        setState(() => _hasError = true);
      }
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(l10n.todo_add),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _controller,
              autofocus: true,
              enabled: !_saving,
              maxLines: 1,
              decoration: InputDecoration(labelText: l10n.todo_label),
              validator: (value) => value == null || value.trim().isEmpty
                  ? l10n.validation_required(l10n.todo_label)
                  : null,
            ),
            if (_hasError) Text(l10n.todo_create_error),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.of(context).pop(),
          child: Text(l10n.todo_cancel),
        ),
        ElevatedButton(
          onPressed: _saving ? null : _create,
          child: Text(l10n.todo_create),
        ),
      ],
    );
  }
}
