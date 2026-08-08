import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_shopping_app/logic/cubits/stock_cubit.dart';
import 'package:my_shopping_app/logic/states/stock_state.dart';

class StockScreen extends StatefulWidget {
  const StockScreen({super.key});

  @override
  State<StockScreen> createState() => _StockScreenState();
}

class _StockScreenState extends State<StockScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _idController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _salaryController = TextEditingController();

  void _clearForm() {
    _idController.clear();
    _nameController.clear();
    _salaryController.clear();
    _formKey.currentState?.reset();
  }

  @override
  void dispose() {
    _idController.dispose();
    _nameController.dispose();
    _salaryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Stock Information'),
        centerTitle: true,
        elevation: 0,
      ),
      body: BlocListener<StockCubit, StockState>(
        listener: (context, state) {
          if (state is StockActionSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.green,
                behavior: SnackBarBehavior.floating,
              ),
            );
            _clearForm();
          } else if (state is StockFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: BlocBuilder<StockCubit, StockState>(
                builder: (context, state) {
                  final isLoading = state is StockLoading;
                  
                  return Card(
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (isLoading)
                              const Padding(
                                padding: EdgeInsets.only(bottom: 16),
                                child: LinearProgressIndicator(),
                              ),
                            Text(
                              'Stock Information',
                              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).primaryColor,
                              ),
                            ),
                            const SizedBox(height: 24),
                            TextFormField(
                              controller: _idController,
                              enabled: !isLoading,
                              decoration: InputDecoration(
                                labelText: 'ID',
                                prefixIcon: const Icon(Icons.badge_outlined),
                                border: const OutlineInputBorder(),
                                suffixIcon: _idController.text.isNotEmpty
                                    ? IconButton(
                                        icon: const Icon(Icons.clear),
                                        onPressed: () => setState(() => _idController.clear()),
                                      )
                                    : null,
                              ),
                              onChanged: (_) => setState(() {}),
                              validator: (v) => v != null && v.isNotEmpty ? null : 'Enter ID',
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: _nameController,
                              enabled: !isLoading,
                              decoration: InputDecoration(
                                labelText: 'Token',
                                prefixIcon: const Icon(Icons.person_outline),
                                border: const OutlineInputBorder(),
                                suffixIcon: _nameController.text.isNotEmpty
                                    ? IconButton(
                                        icon: const Icon(Icons.clear),
                                        onPressed: () => setState(() => _nameController.clear()),
                                      )
                                    : null,
                              ),
                              onChanged: (_) => setState(() {}),
                              validator: (v) => v != null && v.isNotEmpty ? null : 'Enter Token',
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: _salaryController,
                              enabled: !isLoading,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: 'Salary',
                                prefixIcon: const Icon(Icons.payments_outlined),
                                border: const OutlineInputBorder(),
                                suffixIcon: _salaryController.text.isNotEmpty
                                    ? IconButton(
                                        icon: const Icon(Icons.clear),
                                        onPressed: () => setState(() => _salaryController.clear()),
                                      )
                                    : null,
                              ),
                              onChanged: (_) => setState(() {}),
                              validator: (v) => v != null && v.isNotEmpty ? null : 'Enter Salary',
                            ),
                            const SizedBox(height: 32),
                            Row(
                              children: [
                                Expanded(
                                  child: OutlinedButton(
                                    onPressed: isLoading ? null : _clearForm,
                                    style: OutlinedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(vertical: 16),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    child: const Text('Clear'),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  flex: 2,
                                  child: ElevatedButton.icon(
                                    onPressed: isLoading
                                        ? null
                                        : () {
                                            if (_formKey.currentState!.validate()) {
                                              context.read<StockCubit>().postData(
                                                    _idController.text,
                                                    _nameController.text,
                                                    _salaryController.text,
                                                  );
                                            }
                                          },
                                    icon: isLoading
                                        ? const SizedBox(
                                            width: 20,
                                            height: 20,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                              color: Colors.white,
                                            ),
                                          )
                                        : const Icon(Icons.send),
                                    label: const Text('Send Token'),
                                    style: ElevatedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(vertical: 16),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: OutlinedButton(
                                    onPressed: isLoading ? null : _clearForm,
                                    style: OutlinedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(vertical: 16),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    child: const Text('Kill Switch'),
                                  ),
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
