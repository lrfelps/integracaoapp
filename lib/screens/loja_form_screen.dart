import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:integracao/components/menu_component.dart';
import 'package:integracao/models/loja_model.dart';

class FormLojaScreen extends StatefulWidget {
  const FormLojaScreen ({super.key, required this.title});

  final String title;

  @override
  State<FormLojaScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormLojaScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nomeCtrl = TextEditingController();
  final _enderecoCtrl = TextEditingController();
  final _cnpjCtrl = TextEditingController();
  String ? id;
  @override
  void initState () {
    super.initState();
    final arg = Get.arguments;
    if (arg != null && arg is LojaModel){
      id = arg.id;
      _nomeCtrl.text = arg.nome;
      _enderecoCtrl.text = arg.endereco;
      _cnpjCtrl.text = arg.cnpj;
    }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Formulario Loja'),
      ),
      //drawer: MenuComponent(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nomeCtrl,
                decoration: const InputDecoration(labelText: 'Nome da Loja:'),
              ),
              TextFormField(
                controller: _enderecoCtrl,
                decoration: const InputDecoration(labelText: 'Endereço:'),
              ),
              TextFormField(
                controller: _cnpjCtrl,
                decoration: const InputDecoration(labelText: 'CNPJ:'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}