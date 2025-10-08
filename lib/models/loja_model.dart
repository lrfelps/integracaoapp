
class LojaModel {
  final String id;
  final String nome;
  final String endereco;
  final String cnpj;

  LojaModel({required this.id,
    required this.nome,
    required this.endereco,
    required this.cnpj,
  });

  //constructor que cria um modelo de produto a partir de um json
  factory LojaModel.fromJson(Map<String, dynamic> json){
    return LojaModel(
        id: json['id']!.toString(),
        nome: json['nome']?? '',
        endereco: json['endereco'] ?? '',
        cnpj: json['cnpj'] ?? ''
    );
  }

  //converter o objeto produto model para json

  Map<String, dynamic> toJson() => {
    'id': id,
    'nome': nome,
    'endereco': endereco,
    'cnpj': cnpj
  };








}