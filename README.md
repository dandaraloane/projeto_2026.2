# ✨ Lumina

> **Uma solução moderna desenvolvida em Flutter e Dart para simplificar e organizar aulas, tarefas e compromissos acadêmicos!**

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![VS Code](https://img.shields.io/badge/VS%20Code-007ACC?style=for-the-badge&logo=visual-studio-code&logoColor=white)](https://code.visualstudio.com)
![Status](https://img.shields.io/badge/Status-Em%20Desenvolvimento-yellow?style=for-the-badge)

🌐 **Demo online (Render):** [https://lumina-zpdi.onrender.com](https://lumina-zpdi.onrender.com)

---

## 📋 Índice

- [Sobre o Projeto](#-sobre-o-projeto)
- [Como Funciona](#-como-funciona)
- [Funcionalidades](#-funcionalidades)
- [Estrutura de Pastas](#-estrutura-de-pastas)
- [Pré-requisitos e Instalação](#️-pré-requisitos-e-instalação)
- [Configurando o VS Code](#-configurando-o-vs-code)
- [Como Rodar o Projeto](#-como-rodar-o-projeto)

---

## 💡 Sobre o Projeto

O **Lumina** foi criado com o objetivo de **ajudar os alunos com prazos, diminuindo pendências e atrasos em atividades importantes**. Também funciona como um lembrete pessoal do usuário para acompanhar a rotina acadêmica.

Desenvolvido em **Dart** com **Flutter**, o projeto busca unir boa experiência visual, organização e facilidade de manutenção.

---

## ⚙️ Como Funciona

A arquitetura e o fluxo de execução do **Lumina** seguem etapas bem definidas:

1. **Inicialização:** Ao iniciar a aplicação, o arquivo principal (`main.dart`) carrega o tema, as rotas iniciais e prepara o ambiente de execução.
2. **Processamento e Regras de Negócio:** Os módulos internos tratam a lógica principal do Lumina, aplicando filtros, estados de tela e organização de aulas, tarefas e eventos.
3. **Saída e Feedback:** Por fim, as informações são exibidas de forma clara na interface, com feedbacks visuais ao criar, editar ou concluir itens.

---

## 🚀 Funcionalidades

- [x] **Cadastro e personalização do perfil** (nome, curso/período e preferências).
- [x] **Definição de lembretes, visualização das aulas do dia e atividades importantes**.
- [x] **Calendário e agenda** para visualizar compromissos por dia, semana ou mês.
- [ ] **Funcionalidade futura:** ambiente virtual integrado para instituições de ensino.

---

## 📂 Estrutura de Pastas

Organização principal dos arquivos do projeto:

```text
projeto_2026.2/
├── lumina/
│   ├── android/
│   ├── build/
│   ├── ios/
│   ├── lib/
│   │   ├── agenda.dart       # Tela responsável pela agenda e compromissos
│   │   ├── aulas.dart        # Grade semanal e horários das aulas
│   │   ├── cadastro.dart     # Tela de cadastro do usuário
│   │   ├── inicio.dart       # Tela inicial / resumo do dia
│   │   ├── main.dart         # Ponto de entrada, tema e tela de login
│   │   ├── perfil.dart       # Perfil e configurações do aluno
│   │   └── tarefas.dart      # Tela de tarefas e lembretes
│   ├── linux/
│   ├── macos/
│   ├── test/
│   ├── web/
│   └── pubspec.yaml
├── .gitignore
└── README.md
