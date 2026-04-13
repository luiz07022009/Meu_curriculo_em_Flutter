import 'package:flutter/material.dart';

void main() {
  runApp(const MeuApp());
}

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TelaCadastro(),
    );
  }
}

/// TELA DE CADASTRO

class TelaCadastro extends StatelessWidget {
  const TelaCadastro({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cadastro"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 77, 77, 77),
      ),
      body: Center(
        child: Container(
          width: 300,
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const TextField(
                decoration: InputDecoration(
                  labelText: "Nome",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              const TextField(
                decoration: InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const TelaCurriculo(),
                    ),
                  );
                },
                child: const Text("Entrar no Currículo"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// MENU DO CURRÍCULO

class TelaCurriculo extends StatelessWidget {
  const TelaCurriculo({super.key});

  Widget fotoUsuario() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Image.asset(
        "images/foto.jpeg",
        width: 150,
        height: 150,
        fit: BoxFit.cover,
      ),
    );
  }

  Widget botaoPagina(BuildContext context, String titulo) {
    return Dismissible(
      key: Key(titulo),
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => TelaInfos(titulo: titulo),
            ),
          );
        },
        child: Text(titulo),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Meu Currículo"),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: Center(
        child: Container(
          width: MediaQuery.of(context).size.width * 0.85,
          child: Column(
            children: [
              const SizedBox(height: 20),
              fotoUsuario(),
              const SizedBox(height: 20),
              botaoPagina(context, "Escolaridade"),
              botaoPagina(context, "Projetos"),
              botaoPagina(context, "Recomendações"),
            ],
          ),
        ),
      ),
    );
  }
}

/// PÁGINAS DE INFORMAÇÕES

class TelaInfos extends StatefulWidget {
  final String titulo;

  const TelaInfos({super.key, required this.titulo});

  @override
  State<TelaInfos> createState() => _TelaInfosState();
}

class _TelaInfosState extends State<TelaInfos> {
  List<String> infos = [];

  @override
  void initState() {
    super.initState();

    if (widget.titulo == "Escolaridade") {
      infos = [
        "Ensino fundamental 1 completo - Escola Básica Bem Me Quer (2011-2019)",
        "Ensino fundamental 2 completo - EBM Waldemar Pfeiffer (2020-2023)",
        "Ensino médio incompleto - IFC campus Concórdia (2024-2026)",
      ];
    }

    if (widget.titulo == "Projetos") {
      infos = [
        "https://github.com/luiz07022009 - GitHub",
        "https://www.linkedin.com/in/luiz-eduardo-rosa-libano-298230374/ - LinkedIn",
        "Semana de Ensino e pesquisa - IFC campus Concórdia - A Evolução Do Heavy Metal (2024)",
        "Semana de Ensino e pesquisa - IFC campus Concórdia - O Mundo Microscopico dos Processadores (2025)",
      ];
    }

    if (widget.titulo == "Recomendações") {
      infos = [
        "Neymar Jr - O Luiz é dedicado, joga em equipe e sempre busca evoluir.",
        "Galvão Bueno - É talento, é competência, é trabalho bem feito! Esse garoto tem futuro!"
        "Padaria do Seu Juca - O Luiz é um ótimo funcionário, sempre disposto a ajudar e aprender.",
        "Tiririca - O Luiz é engraçado, tem carisma e é um ótimo companheiro de trabalho.",
        "Sérgio Mallandro - O Luiz é profissional, comprometido e sempre busca melhorar.",
        "Chaves - O Luiz é simpático, divertido e é um ótimo colega de trabalho.",
        "Thiago - O Luiz é dedicado, trabalha bem em equipe e sempre está disposto a ajudar."
      ];
    }
  }

  /// ADICIONAR

  void adicionarInfo() {
    TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Adicionar informação"),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: "Digite a informação",
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                if (controller.text.isNotEmpty) {
                  setState(() {
                    infos.add(controller.text);
                  });
                }
                Navigator.pop(context);
              },
              child: const Text("Salvar"),
            ),
          ],
        );
      },
    );
  }

  /// REMOVER

  void removerInfo(int index) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Remover informação"),
          content:
              const Text("Deseja realmente excluir esta informação?"),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancelar"),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  infos.removeAt(index);
                });
                Navigator.pop(context);
              },
              child: const Text("Excluir"),
            ),
          ],
        );
      },
    );
  }

  /// INTERFACE

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.titulo),
        backgroundColor: const Color.fromARGB(255, 129, 129, 129),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: adicionarInfo,
          )
        ],
      ),
      body: ListView.builder(
        itemCount: infos.length,
        itemBuilder: (context, index) {
          return Expanded(
            child: ListTile(
              leading: const Icon(Icons.person),
              title: Text(infos[index]),

              /// BOTÃO DE LIXEIRA
              trailing: IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () {
                  removerInfo(index);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}