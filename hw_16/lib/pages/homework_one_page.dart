import 'package:flutter/material.dart';
import 'package:hw_16/homework_one/counter_list_model.dart';
import 'package:provider/provider.dart';

class HomeworkOnePage extends StatefulWidget {
  const HomeworkOnePage({super.key});

  @override
  State<HomeworkOnePage> createState() => _Homework1PageState();
}

class _Homework1PageState extends State<HomeworkOnePage> {
  final _titleController = TextEditingController();
  final _categoryController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _categoryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    void showSnackBarMessage(String message) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
    }

    return ChangeNotifierProvider(
      create: (context) => CounterListModel(),
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(title: const Text('ДЗ №1'), centerTitle: true),
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.all(15),
              child: Column(
                children: [
                  TextField(
                    controller: _titleController,
                    onTapOutside: ((event) {
                      FocusScope.of(context).unfocus();
                    }),
                    decoration: InputDecoration(
                      labelText: 'Заголовок',
                      labelStyle: const TextStyle(color: Colors.black, fontSize: 16.0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: const BorderSide(width: 2.0, color: Colors.grey),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: const BorderSide(width: 2.0, color: Colors.grey),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10.0),
                  TextField(
                    controller: _categoryController,
                    onTapOutside: ((event) {
                      FocusScope.of(context).unfocus();
                    }),
                    decoration: InputDecoration(
                      labelText: 'Категория',
                      labelStyle: const TextStyle(color: Colors.black, fontSize: 16.0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: const BorderSide(width: 2.0, color: Colors.grey),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: const BorderSide(width: 2.0, color: Colors.grey),
                      ),
                    ),
                  ),
                  const SizedBox(height: 5.0),
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: TextButton(
                      onPressed: () {
                        if (_titleController.text.isNotEmpty &&
                            _categoryController.text.isNotEmpty) {
                          context.read<CounterListModel>().addNote(
                            _titleController.text,
                            _categoryController.text,
                          );
                          _titleController.clear();
                          _categoryController.clear();
                        } else {
                          showSnackBarMessage('Заполните поля');
                        }
                      },
                      child: const Text(
                        'Добавить заметку',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  Consumer<CounterListModel>(
                    builder: (context, model, child) {
                      return Expanded(
                        child: ListView.separated(
                          itemCount: model.list.length,
                          separatorBuilder: (context, _) => const Divider(),
                          itemBuilder: (context, index) {
                            return ListTile(
                              title: Text(model.list[index].name),
                              subtitle: Text(model.list[index].category),
                              contentPadding: const EdgeInsets.only(right: 0.0, left: 10.0),
                              trailing: IconButton(
                                onPressed: () {
                                  final name = model.list[index].name;
                                  context.read<CounterListModel>().removeNote(index);
                                  showSnackBarMessage('Note $name removed');
                                },
                                icon: const Icon(Icons.close),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}