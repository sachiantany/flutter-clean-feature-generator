import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/{{feature_name_snake}}.dart';
import '../bloc/{{feature_name_snake}}_bloc.dart';
import '../bloc/{{feature_name_snake}}_event.dart';
import '../bloc/{{feature_name_snake}}_state.dart';

class {{feature_name_pascal}}FormPage extends StatefulWidget {
  final {{feature_name_pascal}}? {{feature_name_camel}};

  const {{feature_name_pascal}}FormPage({Key? key, this.{{feature_name_camel}}}) : super(key: key);

  @override
  State<{{feature_name_pascal}}FormPage> createState() => _{{feature_name_pascal}}FormPageState();
}

class _{{feature_name_pascal}}FormPageState extends State<{{feature_name_pascal}}FormPage> {
  final _formKey = GlobalKey<FormState>();
  late bool _isEditMode;

  {{#parsed_fields}}
  {{^name.equals.id}}
  {{#is_bool}}
  late bool _{{name_camel}};
  {{/is_bool}}
  {{^is_bool}}
  final _{{name_camel}}Controller = TextEditingController();
  {{/is_bool}}
  {{/name.equals.id}}
  {{/parsed_fields}}

  @override
  void initState() {
    super.initState();
    _isEditMode = widget.{{feature_name_camel}} != null;

    if (_isEditMode) {
      {{#parsed_fields}}
      {{^name.equals.id}}
      {{#is_bool}}
      _{{name_camel}} = widget.{{feature_name_camel}}!.{{name_camel}};
      {{/is_bool}}
      {{^is_bool}}
      _{{name_camel}}Controller.text = {{#is_datetime}}widget.{{feature_name_camel}}!.{{name_camel}}.toIso8601String(){{/is_datetime}}{{^is_datetime}}widget.{{feature_name_camel}}!.{{name_camel}}.toString(){{/is_datetime}};
      {{/is_bool}}
      {{/name.equals.id}}
      {{/parsed_fields}}
    }{{#parsed_fields}}{{^name.equals.id}}{{#is_bool}} else {
      _{{name_camel}} = false;
    }{{/is_bool}}{{/name.equals.id}}{{/parsed_fields}}
  }

  @override
  void dispose() {
    {{#parsed_fields}}
    {{^name.equals.id}}
    {{^is_bool}}
    _{{name_camel}}Controller.dispose();
    {{/is_bool}}
    {{/name.equals.id}}
    {{/parsed_fields}}
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditMode ? 'Edit {{feature_name_title}}' : 'Add {{feature_name_title}}'),
      ),
      body: BlocListener<{{feature_name_pascal}}Bloc, {{feature_name_pascal}}State>(
        listener: (context, state) {
          if (state.status == {{feature_name_pascal}}Status.success) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  _isEditMode
                      ? '{{feature_name_title}} updated successfully'
                      : '{{feature_name_title}} created successfully',
                ),
                backgroundColor: Colors.green,
              ),
            );
            Navigator.pop(context, true);
          } else if (state.status == {{feature_name_pascal}}Status.error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage ?? 'An error occurred'),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: BlocBuilder<{{feature_name_pascal}}Bloc, {{feature_name_pascal}}State>(
          builder: (context, state) {
            return Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  {{#parsed_fields}}
                  {{^name.equals.id}}
                  {{#is_bool}}
                  SwitchListTile(
                    title: const Text('{{name_title}}'),
                    value: _{{name_camel}},
                    onChanged: (value) {
                      setState(() {
                        _{{name_camel}} = value;
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  {{/is_bool}}
                  {{^is_bool}}
                  TextFormField(
                    controller: _{{name_camel}}Controller,
                    decoration: const InputDecoration(
                      labelText: '{{name_title}}',
                      border: OutlineInputBorder(),
                    ),
                    {{#is_int}}
                    keyboardType: TextInputType.number,
                    {{/is_int}}
                    {{#is_double}}
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    {{/is_double}}
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter {{name_snake}}';
                      }
                      {{#is_int}}
                      if (int.tryParse(value) == null) {
                        return 'Please enter a valid number';
                      }
                      {{/is_int}}
                      {{#is_double}}
                      if (double.tryParse(value) == null) {
                        return 'Please enter a valid number';
                      }
                      {{/is_double}}
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  {{/is_bool}}
                  {{/name.equals.id}}
                  {{/parsed_fields}}
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: state.status == {{feature_name_pascal}}Status.loading
                        ? null
                        : _submit,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: state.status == {{feature_name_pascal}}Status.loading
                          ? const CircularProgressIndicator()
                          : Text(_isEditMode ? 'Update' : 'Create'),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final {{feature_name_camel}} = {{feature_name_pascal}}(
        {{#parsed_fields}}
        {{name_camel}}: {{#name.equals.id}}_isEditMode ? widget.{{feature_name_camel}}!.{{name_camel}} : 0{{/name.equals.id}}{{^name.equals.id}}{{#is_bool}}_{{name_camel}}{{/is_bool}}{{^is_bool}}{{#is_int}}int.parse(_{{name_camel}}Controller.text){{/is_int}}{{#is_double}}double.parse(_{{name_camel}}Controller.text){{/is_double}}{{#is_datetime}}DateTime.tryParse(_{{name_camel}}Controller.text) ?? DateTime.now(){{/is_datetime}}{{#is_string}}_{{name_camel}}Controller.text{{/is_string}}{{/is_bool}}{{/name.equals.id}},
        {{/parsed_fields}}
      );

      if (_isEditMode) {
        context.read<{{feature_name_pascal}}Bloc>().add(Update{{feature_name_pascal}}Event({{feature_name_camel}}));
      } else {
        context.read<{{feature_name_pascal}}Bloc>().add(Create{{feature_name_pascal}}Event({{feature_name_camel}}));
      }
    }
  }
}
