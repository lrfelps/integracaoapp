import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:integracao/components/menu_component.dart';
import 'package:integracao/controllers/loja_controller.dart';
import 'package:integracao/services/loja_service.dart';


class LojaListScreen extends StatefulWidget {

  final controller = Get.put(LojaController(
      service: LojaService()));

  @override
  State<LojaListScreen> createState() => _LojaListState();

}

class _LojaListState extends State<LojaListScreen> {

  String _formatCnpj(String cnpj) {
    if (cnpj.length != 14) return cnpj;
    return '${cnpj.substring(0, 2)}.${cnpj.substring(2, 5)}.${cnpj.substring(5, 8)}/${cnpj.substring(8, 12)}-${cnpj.substring(12)}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: const Text("Lista de Lojas"),
        ),
        drawer: MenuComponent(),
        body: Obx((){
          if(widget.controller.isLoading.value){
            return const Center(child: CircularProgressIndicator());
          }
          if(widget.controller.error.isNotEmpty){
            return Center(child: Text('Erro: ${widget.controller.error}'));
          }
          if(widget.controller.lojas.isEmpty){
            return const Center(child: Text('Nenhuma loja encontrada'));
          }

          return ListView.builder(
              itemCount: widget.controller.lojas.length,
              itemBuilder: (context, i){
                final loja = widget.controller.lojas[i];

                final cnpjFormatado = _formatCnpj(loja.cnpj ?? '');

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: ListTile(
                    title: Text(
                      loja.nome ?? 'Loja Sem Nome',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text('CNPJ: $cnpjFormatado'),
                        Text(loja.endereco ?? 'Endereço não informado'),
                      ],
                    ),
                    isThreeLine: true,
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        IconButton(
                          onPressed: () {
                            Get.toNamed('/lojaForm', arguments: loja);
                          },
                          icon: const Icon(Icons.edit, color: Colors.black54),
                        ),
                        IconButton(
                          onPressed: () {
                            Get.defaultDialog(
                              title: "Tem certeza?",
                              middleText: 'Deseja remover "${loja.nome}"?',
                              textCancel: "Cancelar",
                              textConfirm: "Remover",
                              onConfirm: () {
                                widget.controller.remover(loja.id);
                                Get.back();
                              }
                            );
                          },
                          icon: const Icon(Icons.delete, color: Colors.red),
                        ),
                      ],
                    ),
                  ),
                );
              }
          );
        })
    );
  }
}