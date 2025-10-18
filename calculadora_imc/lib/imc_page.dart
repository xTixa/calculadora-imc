// imc_page.dart
import 'package:flutter/material.dart';
import 'table_page.dart';

class IMCPage extends StatefulWidget {
  @override
  _IMCPageState createState() => _IMCPageState();
}

class _IMCPageState extends State<IMCPage> {
  final TextEditingController _pesoController = TextEditingController();
  final TextEditingController _alturaController = TextEditingController();
  double _imc = 0.0;
  String _classificacao = '';
  Color _corClassificacao = Colors.grey;

  void _calcularIMC() {
    final double peso = double.tryParse(_pesoController.text) ?? 0;
    final double altura = double.tryParse(_alturaController.text) ?? 0;

    if (peso > 0 && altura > 0) {
      setState(() {
        _imc = peso / (altura * altura);
        _classificarIMC();
      });
    }
  }

  void _classificarIMC() {
    if (_imc < 18.5) {
      _classificacao = 'Abaixo do peso';
      _corClassificacao =  Colors.yellow;
    } else if (_imc < 24.9) {
      _classificacao = 'Peso normal';
      _corClassificacao = Colors.green;
    } else if (_imc < 29.9) {
      _classificacao = 'Sobrepeso';
      _corClassificacao = Colors.orange;
    } else if (_imc < 34.9) {
      _classificacao = 'Obesidade Grau I';
      _corClassificacao = Colors.red;
    } else if (_imc < 39.9) {
      _classificacao = 'Obesidade Grau II';
      _corClassificacao = Colors.red[700]!;
    } else {
      _classificacao = 'Obesidade Grau III';
      _corClassificacao = Colors.red[900]!;
    }
  }

  void _limparCampos() {
    setState(() {
      _pesoController.clear();
      _alturaController.clear();
      _imc = 0.0;
      _classificacao = '';
      _corClassificacao = Colors.grey;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Calculadora de IMC'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Campo de Peso
            TextField(
              controller: _pesoController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Peso (kg)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.fitness_center),
              ),
            ),
            SizedBox(height: 16),
            
            // Campo de Altura
            TextField(
              controller: _alturaController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Altura (m)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.height),
                hintText: 'Ex: 1.75',
              ),
            ),
            SizedBox(height: 24),
            
            // Botões
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _calcularIMC,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 15),
                    ),
                    child: Text('Calcular IMC'),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _limparCampos,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 15),
                    ),
                    child: Text('Limpar'),
                  ),
                ),
              ],
            ),
            SizedBox(height: 32),
            
            // Resultado
            if (_imc > 0) ...[
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Text(
                        'IMC:',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey[600],
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        _imc.toStringAsFixed(2),
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: _corClassificacao,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        _classificacao,
                        style: TextStyle(
                          fontSize: 20,
                          color: _corClassificacao,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
            
            // Tabela de Classificação
            SizedBox(height: 24),
            Expanded(
              child: TabelaClassificacao(),
            ),
          ],
        ),
      ),
    );
  }
}