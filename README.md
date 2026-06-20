# Comunidade Digital Segura — Banco de Dados e Controle de Versão

Repositório do **Módulo 3** do Projeto de Extensão UFMS Digital
(95DX7.200525), referente à ação *"Comunidade Digital Segura: aplicação
web para educação em segurança digital"*.

Este repositório contém a **modelagem e a implementação do banco de
dados relacional** que sustenta as entidades já apresentadas na
aplicação web do Módulo 2 (Alertas, Guias e Quizzes), agora com
persistência real em SQL, além do controle de versão do código por
meio do Git/GitHub.

> Aplicação web (Módulo 2): https://stefanyneubaner-ufms.github.io/comunidade-digital-segura/

## Estrutura do repositório

```
comunidade-digital-segura-bd/
├── sql/
│   ├── 01_esquema.sql                 # DDL: criação das tabelas, PKs, FKs e restrições
│   ├── 02_dados.sql                   # DML: inserção dos dados iniciais (INSERT)
│   ├── 03_consultas.sql               # DQL: consultas de demonstração (SELECT)
│   └── 04_atualizacoes_remocoes.sql   # DML: exemplos de UPDATE e DELETE
├── scripts/
│   └── criar_banco.py                 # Recria o banco SQLite a partir dos scripts SQL
├── docs/
│   └── der.png                        # Diagrama Entidade-Relacionamento (DER)
├── comunidade_digital_segura.db       # Banco de dados SQLite já populado
├── .gitignore
└── README.md
```

## Modelo de dados

O modelo é composto por nove entidades:

- **Administrador** — responsável por cadastrar alertas, guias e quizzes.
- **Alerta** — avisos de golpes digitais, com nível de gravidade (`seguro`, `alerta`, `perigo`).
- **Guia** — guia prático de segurança digital, composto por **Passos** ordenados.
- **Quiz** — conjunto de **Perguntas**, cada uma com várias **Opções** de resposta.
- **Usuário** — visitante que responde aos quizzes.
- **Resposta** — tabela associativa que registra a opção escolhida por um usuário em cada pergunta (relacionamento N:N entre Usuário e Opção, resolvido com atributo próprio).

O diagrama completo está em [`docs/der.png`](docs/der.png).

## Como executar localmente

Pré-requisito: Python 3.10+ (já inclui o módulo `sqlite3`).

```bash
# 1. Clonar o repositório
git clone https://github.com/stefanyneubaner-ufms/comunidade-digital-segura-bd.git
cd comunidade-digital-segura-bd

# 2. Recriar o banco de dados a partir dos scripts SQL versionados
python3 scripts/criar_banco.py

# 3. Explorar o banco (opcional, via Python)
python3 -c "
import sqlite3
con = sqlite3.connect('comunidade_digital_segura.db')
cur = con.cursor()
cur.execute('SELECT titulo, nivel FROM alerta')
print(cur.fetchall())
"
```

O arquivo `comunidade_digital_segura.db` também pode ser aberto
diretamente em ferramentas gráficas como o **DB Browser for SQLite**
ou a extensão **SQLite Viewer** do VS Code, sem necessidade de
instalar um servidor de banco de dados.

## Stack técnico

- **SGBD:** SQLite 3 (escolhido pela leveza e ausência de servidor, coerente com a proposta de aplicação leve definida desde o Módulo 1)
- **Linguagem dos scripts utilitários:** Python 3 (módulo `sqlite3`, nativo)
- **Controle de versão:** Git e GitHub, com *feature branches* e *Pull Requests*

## Organização do versionamento

O histórico de commits documenta a evolução do projeto em etapas
incrementais (modelagem → esquema → dados → consultas →
atualizações/remoções → documentação), seguindo a mesma estratégia de
*feature branches* adotada no Módulo 2.

## Licença

Este projeto reutiliza a licença definida no repositório da aplicação
web principal do projeto de extensão.
