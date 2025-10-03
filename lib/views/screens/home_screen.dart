import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/home_viewmodel.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HomeViewModel()..loadInitialData(),
      child: Consumer<HomeViewModel>(
        builder: (context, vm, _) {
          return Scaffold(
            appBar: AppBar(title: const Text('Home (MVVM)')),
            body: Center(
              child: vm.isLoading
                  ? const CircularProgressIndicator()
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Counter: ${vm.counter}', style: Theme.of(context).textTheme.headlineMedium),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: vm.increment,
                          child: const Text('Increment'),
                        ),
                        if (vm.hasError) ...[
                          const SizedBox(height: 16),
                          Text(vm.errorMessage ?? '', style: const TextStyle(color: Colors.red)),
                        ],
                      ],
                    ),
            ),
          );
        },
      ),
    );
  }
}