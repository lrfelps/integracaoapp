import 'package:get/get.dart';
import 'package:integracao/models/produto_model.dart';
import 'package:integracao/services/produto_service.dart';

class ProdutoController extends GetxController {
    final ProdutoService service;
    ProdutoController({required this.service});

    final produtos = <ProdutoModel>[].obs;
    final isLoading = false.obs;
    final error = ''.obs;

    @override
  void onInit() {
      super.onInit();
      listar();
    }

    Future<void> listar() async {
      try{
       isLoading.value = true;
       error.value = '';
       //assing busca todos os produtos do servico e atualiza a lista de forma reativa
       produtos.assignAll(await service.listar());
      }catch(e){
        error.value = e.toString();
      }finally {
        isLoading.value = false;
      }
    }
}
