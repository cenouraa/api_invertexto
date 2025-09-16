import 'package:apk_invertexto/service/invertexto_service.dart';
import 'package:flutter/material.dart';

class ValidaCpfPage extends StatefulWidget {
  const ValidaCpfPage({super.key});

  @override
  State<ValidaCpfPage> createState() => _ValidaCpfPageState();
}

class _ValidaCpfPageState extends State<ValidaCpfPage> {
  String? campo;
  String? resultado;
  final apiService = InvertextoService();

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
                labelText: 'Digite um CPF',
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
            Expanded(
              child: FutureBuilder(
                future: apiService.buscaCPF(campo),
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
                            'Erro ao buscar o CPF!',
                            style: TextStyle(color: Colors.red, fontSize: 16),
                            softWrap: true,
                          ),
                        );
                      } else if (snapshot.data == null) {
                        return Padding(
                          padding: EdgeInsets.only(top: 10.0),
                          child: Text(
                            'Digite um CPF',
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
    if (snapshot.data != false) {
      if (snapshot.data["valid"] == true) {
        String valido = 'O CPF é válido!\n';
        valido += snapshot.data["formatted"];
        return Padding(
          padding: EdgeInsets.only(top: 10.0),
          child: Text(
            valido,
            style: TextStyle(color: Colors.white, fontSize: 18),
            softWrap: true,
          ),
        );
      } else {
        return Padding(
          padding: EdgeInsets.only(top: 10.0),
          child: Text(
            'O CPF não é válido!',
            style: TextStyle(color: Colors.white, fontSize: 18),
            softWrap: true,
          ),
        );
      }
    }
    return Padding(
      padding: EdgeInsets.only(top: 10.0),
      child: Text(
        'Aguardando validação...',
        style: TextStyle(color: Colors.white, fontSize: 18),
        softWrap: true,
      ),
    );
  }
}
