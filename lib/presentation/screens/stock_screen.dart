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
  String _id = '';
  String _name = '';
  String _salary = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Post Stock Data')),
      body: BlocListener<StockCubit, StockState>(
        listener: (context, state) {
          if (state is StockActionSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          } else if (state is StockFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextFormField(
                  decoration: const InputDecoration(labelText: 'ID'),
                  onChanged: (v) => _id = v,
                  validator: (v) => v != null && v.isNotEmpty ? null : 'Enter ID',
                ),
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Name'),
                  onChanged: (v) => _name = v,
                  validator: (v) => v != null && v.isNotEmpty ? null : 'Enter Name',
                ),
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Salary'),
                  keyboardType: TextInputType.number,
                  onChanged: (v) => _salary = v,
                  validator: (v) => v != null && v.isNotEmpty ? null : 'Enter Salary',
                ),
                const SizedBox(height: 24),
                BlocBuilder<StockCubit, StockState>(
                  builder: (context, state) {
                    if (state is StockLoading) {
                      return const CircularProgressIndicator();
                    }
                    return ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          context.read<StockCubit>().postData(_id, _name, _salary);
                        }
                      },
                      child: const Text('Post Data'),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
