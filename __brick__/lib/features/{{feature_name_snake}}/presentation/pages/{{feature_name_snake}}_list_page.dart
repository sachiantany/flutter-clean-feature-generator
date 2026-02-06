import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/{{feature_name_snake}}.dart';
import '../bloc/{{feature_name_snake}}_bloc.dart';
import '../bloc/{{feature_name_snake}}_event.dart';
import '../bloc/{{feature_name_snake}}_state.dart';
import '{{feature_name_snake}}_detail_page.dart';
import '{{feature_name_snake}}_form_page.dart';

class {{feature_name_pascal}}ListPage extends StatefulWidget {
  const {{feature_name_pascal}}ListPage({Key? key}) : super(key: key);

  @override
  State<{{feature_name_pascal}}ListPage> createState() => _{{feature_name_pascal}}ListPageState();
}

class _{{feature_name_pascal}}ListPageState extends State<{{feature_name_pascal}}ListPage> {
  @override
  void initState() {
    super.initState();
    context.read<{{feature_name_pascal}}Bloc>().add(const Load{{feature_name_pascal}}s());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('{{feature_name_title}}s'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<{{feature_name_pascal}}Bloc>().add(const Load{{feature_name_pascal}}s());
            },
          ),
        ],
      ),
      body: BlocBuilder<{{feature_name_pascal}}Bloc, {{feature_name_pascal}}State>(
        builder: (context, state) {
          if (state.status == {{feature_name_pascal}}Status.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == {{feature_name_pascal}}Status.error) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(state.errorMessage ?? 'An error occurred'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<{{feature_name_pascal}}Bloc>().add(const Load{{feature_name_pascal}}s());
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (state.{{feature_name_camel}}s.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.inbox, size: 48, color: Colors.grey),
                  const SizedBox(height: 16),
                  const Text('No {{feature_name.snakeCase()}}s found'),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () => _navigateToForm(context),
                    icon: const Icon(Icons.add),
                    label: const Text('Add {{feature_name_title}}'),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            itemCount: state.{{feature_name_camel}}s.length,
            itemBuilder: (context, index) {
              final {{feature_name_camel}} = state.{{feature_name_camel}}s[index];
              return _{{feature_name_pascal}}ListTile(
                {{feature_name_camel}}: {{feature_name_camel}},
                onTap: () => _navigateToDetail(context, {{feature_name_camel}}),
                onDelete: () => _deleteConfirmation(context, {{feature_name_camel}}),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navigateToForm(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _navigateToForm(BuildContext context, [{{feature_name_pascal}}? {{feature_name_camel}}]) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => {{feature_name_pascal}}FormPage({{feature_name_camel}}: {{feature_name_camel}}),
      ),
    );

    if (result == true) {
      if (mounted) {
        context.read<{{feature_name_pascal}}Bloc>().add(const Load{{feature_name_pascal}}s());
      }
    }
  }

  void _navigateToDetail(BuildContext context, {{feature_name_pascal}} {{feature_name_camel}}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => {{feature_name_pascal}}DetailPage({{feature_name_camel}}: {{feature_name_camel}}),
      ),
    );
  }

  void _deleteConfirmation(BuildContext context, {{feature_name_pascal}} {{feature_name_camel}}) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete {{feature_name_title}}'),
        content: const Text('Are you sure you want to delete this {{feature_name.snakeCase()}}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              {{#has_id_field}}
              context.read<{{feature_name_pascal}}Bloc>().add(Delete{{feature_name_pascal}}Event({{feature_name_camel}}.id));
              {{/has_id_field}}
              Navigator.pop(dialogContext);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

class _{{feature_name_pascal}}ListTile extends StatelessWidget {
  final {{feature_name_pascal}} {{feature_name_camel}};
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const _{{feature_name_pascal}}ListTile({
    required this.{{feature_name_camel}},
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        onTap: onTap,
        title: Text('{{feature_name_title}}: ${ {{feature_name_camel}} .toString()}'),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            {{#non_id_fields}}
            Text('{{name_title}}: ${ {{feature_name_camel}} .{{name_camel}}}'),
            {{/non_id_fields}}
          ],
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: onDelete,
        ),
      ),
    );
  }
}
