import 'package:flutter/material.dart';

void main() {
  runApp(const CpApp());
}

class CpApp extends StatelessWidget {
  const CpApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CP-02-Components',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const CadastroEventoScreen(),
    );
  }
}

// ─── Enums ───────────────────────────────────────────────────────────────────

enum TipoIngresso {
  padrao(title: 'Padrão'),
  vip(title: 'VIP'),
  estudante(title: 'Estudante');

  final String title;
  const TipoIngresso({required this.title});
}

// ─── Tela principal ──────────────────────────────────────────────────────────

class CadastroEventoScreen extends StatefulWidget {
  const CadastroEventoScreen({super.key});

  @override
  State<CadastroEventoScreen> createState() => _CadastroEventoScreenState();
}

class _CadastroEventoScreenState extends State<CadastroEventoScreen> {
  // 2. Campo nome
  final TextEditingController _nomeController = TextEditingController();

  // 3. Tipo de ingresso
  TipoIngresso tipoSelecionado = TipoIngresso.padrao;

  // 4. Atividades de interesse
  bool palestras = false;
  bool workshops = false;
  bool networking = false;

  // 5. Participação em grupo
  bool participarEmGrupo = false;
  final TextEditingController _qtdPessoasController = TextEditingController();

  // 6. Nível de interesse
  double nivelInteresse = 5;

  @override
  void dispose() {
    _nomeController.dispose();
    _qtdPessoasController.dispose();
    super.dispose();
  }

  void confirmarInscricao() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResumoScreen(
          nome: _nomeController.text.trim().isEmpty
              ? 'Não informado'
              : _nomeController.text.trim(),
          tipoIngresso: tipoSelecionado,
          palestras: palestras,
          workshops: workshops,
          networking: networking,
          participarEmGrupo: participarEmGrupo,
          qtdPessoas: _qtdPessoasController.text.trim(),
          nivelInteresse: nivelInteresse,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      // 1. Header
                      Row(
                        children: const [
                          Icon(Icons.event),
                          SizedBox(width: 8),
                          Text(
                            'Cadastro de Evento',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // 2. Campo nome
                      TextField(
                        controller: _nomeController,
                        decoration: const InputDecoration(
                          labelText: 'Nome completo',
                          border: OutlineInputBorder(),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // 3. Tipo de ingresso — RadioButton
                      const Text('Tipo de ingresso'),
                      ...TipoIngresso.values.map((tipo) {
                        return RadioListTile<TipoIngresso>(
                          value: tipo,
                          groupValue: tipoSelecionado,
                          title: Text(tipo.title),
                          onChanged: (value) {
                            setState(() {
                              tipoSelecionado = value!;
                            });
                          },
                        );
                      }),

                      // 4. Atividades de interesse — Checkbox
                      const Text('Atividades de interesse'),
                      CheckboxListTile(
                        value: palestras,
                        title: const Text('Palestras'),
                        controlAffinity: ListTileControlAffinity.leading,
                        onChanged: (value) {
                          setState(() {
                            palestras = value ?? false;
                          });
                        },
                      ),
                      CheckboxListTile(
                        value: workshops,
                        title: const Text('Workshops'),
                        controlAffinity: ListTileControlAffinity.leading,
                        onChanged: (value) {
                          setState(() {
                            workshops = value ?? false;
                          });
                        },
                      ),
                      CheckboxListTile(
                        value: networking,
                        title: const Text('Networking'),
                        controlAffinity: ListTileControlAffinity.leading,
                        onChanged: (value) {
                          setState(() {
                            networking = value ?? false;
                          });
                        },
                      ),

                      // 5. Participação em grupo — Switch
                      Row(
                        children: [
                          const Expanded(child: Text('Participar em grupo')),
                          Switch(
                            value: participarEmGrupo,
                            onChanged: (value) {
                              setState(() {
                                participarEmGrupo = value;
                              });
                            },
                          ),
                        ],
                      ),

                      if (participarEmGrupo) ...[
                        const SizedBox(height: 8),
                        TextField(
                          controller: _qtdPessoasController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Quantidade de pessoas',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],

                      // 6. Nível de interesse — Slider
                      Text(
                        'Nível de interesse: ${nivelInteresse.toInt()}',
                      ),
                      Slider(
                        value: nivelInteresse,
                        min: 0,
                        max: 10,
                        divisions: 10,
                        label: nivelInteresse.toInt().toString(),
                        onChanged: (value) {
                          setState(() {
                            nivelInteresse = value;
                          });
                        },
                      ),

                    ],
                  ),
                ),
              ),

              // 7. Botão confirmar inscrição
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: confirmarInscricao,
                  child: const Text('Confirmar inscrição'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Tela de resumo ──────────────────────────────────────────────────────────

class ResumoScreen extends StatelessWidget {
  final String nome;
  final TipoIngresso tipoIngresso;
  final bool palestras;
  final bool workshops;
  final bool networking;
  final bool participarEmGrupo;
  final String qtdPessoas;
  final double nivelInteresse;

  const ResumoScreen({
    super.key,
    required this.nome,
    required this.tipoIngresso,
    required this.palestras,
    required this.workshops,
    required this.networking,
    required this.participarEmGrupo,
    required this.qtdPessoas,
    required this.nivelInteresse,
  });

  String get atividadesSelecionadas {
    final lista = <String>[];
    if (palestras) lista.add('Palestras');
    if (workshops) lista.add('Workshops');
    if (networking) lista.add('Networking');
    return lista.isEmpty ? 'Nenhuma' : lista.join(', ');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Header (mesmo da tela principal)
              Row(
                children: const [
                  Icon(Icons.event),
                  SizedBox(width: 8),
                  Text(
                    'Cadastro de Evento',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              const Text(
                'Resumo da inscrição',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              Text('Nome: $nome'),
              Text('Ingresso: ${tipoIngresso.title}'),
              Text('Atividades: $atividadesSelecionadas'),
              Text(
                'Participação em grupo: ${participarEmGrupo ? 'Sim (${qtdPessoas.isEmpty ? '?' : qtdPessoas} pessoas)' : 'Não'}',
              ),
              Text('Nível de interesse: ${nivelInteresse.toInt()}'),

              const SizedBox(height: 32),

              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text('Voltar'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
