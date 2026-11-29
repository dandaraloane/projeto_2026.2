# ✨ Lumina

> **Uma solução moderna desenvolvida em Dart para simplificar e automatizar o gerenciamento de   aulas!**

![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![VS Code](https://img.shields.io/badge/VS%20Code-007ACC?style=for-the-badge&logo=visual-studio-code&logoColor=white)
![Status](https://img.shields.io/badge/Status-Em%20Desenvolvimento-yellow?style=for-the-badge)

---

## 📋 Índice

- [Sobre o Projeto](#-sobre-o-projeto)
- [Como Funciona](#-como-funciona)
- [Funcionalidades](#-funcionalidades)
- [Estrutura de Pastas](#-estrutura-de-pastas)
- [Pré-requisitos e Instalação do Dart](#-pré-requisitos-e-instalação-do-dart)
- [Configurando o VS Code](#-configurando-o-vs-code)
- [Como Rodar o Projeto](#-como-rodar-o-projeto)

---

## 💡 Sobre o Projeto

O **Lumina** foi criado com o objetivo de **ajudar os alunos com prazos, dimunuindo assim as pendências e atrsasos em atividades importantes. Tambem serve como um lembrete pessual do usuário.**. 

Desenvolvido inteiramente em **Dart**, o projeto busca unir desempenho e facilidade de manutenção!
---

## ⚙️ Como Funciona

A arquitetura e o fluxo de execução do **Lumina** seguem etapas bem definidas:

1. **Inicialização :** Ao iniciar a aplicação, o arquivo principal carrega as configurações iniciais e prepara o ambiente de execução.
2. **Processamento e Regras de Negócio :** Os módulos internos tratam a lógica principal do Lumina, aplicando cálculos, filtros, transformações ou consultas necessárias.
3. **Saída e Feedback :** Por fim, o resultado processado é formatado e exibido de maneira clara para o usuário, tratando possíveis erros ou exceções ao longo do caminho.

---

## 🚀 Funcionalidades

- [x] **[Funcionalidade 1 — : Cadastro e personalização do perfil.]**
- [x] **[Funcionalidade 2 — : Definição de lembretes, visualização das matérias do dia e atividades importantes naquele dia.]**
- [x] **[Funcionalidade 3 — : Serve como calendário, permitindo o usuário a se organizar melhor.]**
- [ ] **[Funcionalidade futura — : Num futuro, o Lumina pode servir como um ambiente virtual real para as intituições!]**

---

## 📂 Estrutura de Pastas

Organização padrão dos arquivos do projeto (ajuste os nomes das pastas/arquivos conforme o seu repositório):

```text
lumina/
├── .dart_tool
├── .idea
├── android
├── build
├── ios
├── lib/           
│   ├── agenda.dart        # Tela responsável pelas data dos alunos
│   ├── aulas.dart         # Grade curricular do aluno
│   ├── cadastro.dart      # Tela de cadastro do aluno
│   ├── inicio.dart        # Tela inicial da aplicação 
│   ├── main.dart          # Login do protótipo
│   ├── perfil.dart        # Perfil do aluno
│   └── tarfefas.dart      # Tela responsável por armazenar as tarefas  e pendencias dos alunos      
├── linux
├── macos
├── test
├── web
.gitignore
README.md
...              # Documentação do projeto****
