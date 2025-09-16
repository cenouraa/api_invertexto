import 'package:apk_invertexto/service/invertexto_service.dart';
import 'package:flutter/material.dart';

class PorExtensoPage extends StatefulWidget {
  const PorExtensoPage({super.key});

  @override
  State<PorExtensoPage> createState() => _PorExtensoPageState();
}

class _PorExtensoPageState extends State<PorExtensoPage> {
  String? campo;
  String? resultado;
  String? moeda;
  final apiService = InvertextoService();

  final List<String> moedas = ['BRL', 'USD', 'EUR', 'GBP', 'JPY', 'ARS', 'MXN', 'UYU', 'PYG', 'BOB', 'CLP', 'COP', 'CUP']; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/imgs/logo.png',
              fit: BoxFit.contain,
              height: 40,
            ),
          ],
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
      ),
      backgroundColor: Colors.black,
      body: Padding(
        padding: EdgeInsets.all(10.0),
        child: Column(
          children: <Widget>[
            TextField(
              decoration: InputDecoration(
                labelText: 'Digite um número',
                labelStyle: TextStyle(color: Colors.white),
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
              style: TextStyle(color: Colors.white, fontSize: 18),
              onSubmitted: (value) {
                setState(() {
                  campo = value;
                });
              },
            ),
            Padding(
              padding: EdgeInsets.only(top: 16.0), 
              child: 
                DropdownButtonFormField<String>(
                  value: moeda, 
                  style: TextStyle(
                    color: Colors.white
                    ), 
                    dropdownColor: Colors.grey, 
                    decoration: InputDecoration(
                      labelText: 'Selecione a moeda',
                      labelStyle: TextStyle(color: Colors.white),
                      border: OutlineInputBorder(),
                    ),
                    items: moedas.map((String valor) {
                      return DropdownMenuItem(
                        value: valor, 
                        child: Text(valor),
                      );
                    }).toList(),
                    onChanged: (String? novoValor) {
                      setState(() {
                        moeda = novoValor;
                      });
                    },
                ),
            ),
            Expanded(
              child: FutureBuilder(
                future: apiService.convertePorExtenso(campo, moeda),
                builder: (context, snapshot) {
                  switch (snapshot.connectionState) {
                    case ConnectionState.waiting:
                    case ConnectionState.none:
                      return Container(
                        width: 200,
                        height: 200,
                        alignment: Alignment.center,
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                          strokeWidth: 5.0,
                        ),
                      );
                    default:
                      if (snapshot.hasError) {
                        return Padding(
                          padding: EdgeInsets.only(top: 10.0),
                          child: Text(
                            'Erro ao escrever o número por extenso',
                            style: TextStyle(color: Colors.red, fontSize: 16),
                            softWrap: true,
                          ),
                        );
                      } else if (snapshot.data == null) {
                        return Padding(
                          padding: EdgeInsets.only(top: 10.0),
                          child: Text(
                            'Digite um número',
                            style: TextStyle(color: Colors.white, fontSize: 16),
                            softWrap: true,
                          ),
                        );
                      } else {
                        return exibeResultado(context, snapshot);
                      }
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget exibeResultado(BuildContext context, AsyncSnapshot snapshot) {
    return Padding(
      padding: EdgeInsets.only(top: 10.0),
      child: Text(
        snapshot.data["text"] ?? '',
        style: TextStyle(color: Colors.white, fontSize: 18),
        softWrap: true,
      ),
    );
  }
}
