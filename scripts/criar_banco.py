"""
Script utilitário: criar_banco.py

Recria o arquivo de banco de dados SQLite "comunidade_digital_segura.db"
a partir dos scripts SQL versionados na pasta sql/, na ordem correta:
  1. 01_esquema.sql              -> cria as tabelas (DDL)
  2. 02_dados.sql                -> insere os dados iniciais (DML)
  3. 04_atualizacoes_remocoes.sql -> aplica UPDATE/DELETE de demonstração

O arquivo 03_consultas.sql contém apenas SELECTs de demonstração e não
é executado por este script; pode ser aberto em qualquer cliente SQLite
(ex.: DB Browser for SQLite, extensão SQLite do VS Code) para consulta.

Uso:
    python3 scripts/criar_banco.py
"""

import sqlite3
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
CAMINHO_BANCO = RAIZ / "comunidade_digital_segura.db"
PASTA_SQL = RAIZ / "sql"

SCRIPTS_EM_ORDEM = [
    "01_esquema.sql",
    "02_dados.sql",
    "04_atualizacoes_remocoes.sql",
]


def main():
    if CAMINHO_BANCO.exists():
        CAMINHO_BANCO.unlink()

    conexao = sqlite3.connect(CAMINHO_BANCO)
    conexao.execute("PRAGMA foreign_keys = ON")

    for nome_script in SCRIPTS_EM_ORDEM:
        caminho_script = PASTA_SQL / nome_script
        sql = caminho_script.read_text(encoding="utf-8")
        conexao.executescript(sql)
        print(f"Executado: {nome_script}")

    conexao.commit()
    conexao.close()
    print(f"\nBanco de dados criado em: {CAMINHO_BANCO}")


if __name__ == "__main__":
    main()
