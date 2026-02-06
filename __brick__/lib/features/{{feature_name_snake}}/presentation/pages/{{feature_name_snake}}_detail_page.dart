import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/{{feature_name_snake}}.dart';
import '../bloc/{{feature_name_snake}}_bloc.dart';
import '../bloc/{{feature_name_snake}}_event.dart';
import '{{feature_name_snake}}_form_page.dart';

class {{feature_name_pascal}}DetailPage extends StatelessWidget {
  final {{feature_name_pascal}} {{feature_name_camel}};

  const {{feature_name_pascal}}DetailPage({Key? key, required this.{{feature_name_camel}}}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('{{feature_name_title}} Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => _navigateToEdit(context),
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => _deleteConfirmation(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            {{#parsed_fields}}
            _DetailCard(
              title: '{{name_title}}',
              value: {{#is_datetime}}{{feature_name_camel}}.{{name_camel}}.toString(){{/is_datetime}}{{^is_datetime}}{{#is_bool}}{{feature_name_camel}}.{{name_camel}} ? 'Yes' : 'No'{{/is_bool}}{{^is_bool}}{{feature_name_camel}}.{{name_camel}}.toString(){{/is_bool}}{{/is_datetime}},
              {{#is_bool}}
              icon: {{feature_name_camel}}.{{name_camel}} ? Icons.check_circle : Icons.cancel,
              iconColor: {{feature_name_camel}}.{{name_camel}} ? Colors.green : Colors.red,
              {{/is_bool}}
            ),
            {{/parsed_fields}}
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _navigateToEdit(context),
        icon: const Icon(Icons.edit),
        label: const Text('Edit'),
      ),
    );
  }

  void _navigateToEdit(BuildContext context) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => {{feature_name_pascal}}FormPage({{feature_name_camel}}: {{feature_name_camel}}),
      ),
    );

    if (result == true) {
      if (context.mounted) {
        Navigator.pop(context);
      }
    }
  }

  void _deleteConfirmation(BuildContext context) {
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
              Navigator.pop(context);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

class _DetailCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData? icon;
  final Color? iconColor;

  const _DetailCard({
    required this.title,
    required this.value,
    this.icon,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            if (icon != null) ...[
              Icon(icon, color: iconColor, size: 32),
              const SizedBox(width: 16),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey[600],
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
