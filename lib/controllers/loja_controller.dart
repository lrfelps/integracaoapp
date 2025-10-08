import 'package:get/get.dart';
import 'package:integracao/models/loja_model.dart';
import 'package:integracao/services/loja_service.dart';

class LojaController extends GetxController {
  final LojaService service;
  LojaController({required this.service});

  final lojas = <LojaModel>[].obs;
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
      lojas.assignAll(await service.listar());
    }catch(e){
      error.value = e.toString();
    }finally {
      isLoading.value = false;
    }
  }

  Future<void> remover(String id) async{
    try{
      isLoading.value = true;
      final res = await service.delete(id);
      Get.snackbar('Sucesso!', res);
      listar();

    }catch(e){
      Get.snackbar('Erro', e.toString());
    }finally{
      isLoading.value = false;
    }
  }
}
