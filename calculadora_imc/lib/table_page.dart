import 'package:flutter/material.dart';

class TabelaClassificacao extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> _classificacoes = [
      {'imc': 'Abaixo de 18,5', 'classificacao': 'Abaixo do peso', 'cor': Colors.yellow},
      {'imc': '18,5 - 24,9', 'classificacao': 'Peso normal', 'cor': Colors.green},
      {'imc': '25,0 - 29,9', 'classificacao': 'Sobrepeso', 'cor': Colors.orange},
      {'imc': '30,0 - 34,9', 'classificacao': 'Obesidade Grau I', 'cor': Colors.red},
      {'imc': '35,0 - 39,9', 'classificacao': 'Obesidade Grau II', 'cor': Colors.red[700]!},
      {'imc': 'Acima de 40,0', 'classificacao': 'Obesidade Grau III', 'cor': Colors.red[900]!},
    ];

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Classificação do IMC',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _classificacoes.length,
                itemBuilder: (context, index) {
                  final item = _classificacoes[index];
                  return Container(
                    margin: EdgeInsets.only(bottom: 8),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey[300]!),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ListTile(
                      leading: Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: item['cor'],
                          shape: BoxShape.circle,
                        ),
                      ),
                      title: Text(item['classificacao']),
                      trailing: Text(
                        item['imc'],
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}