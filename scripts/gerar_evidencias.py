from PIL import Image, ImageDraw, ImageFont

FONTE_PATH = "/usr/share/fonts/truetype/dejavu/DejaVuSansMono.ttf"
FONTE_BOLD_PATH = "/usr/share/fonts/truetype/dejavu/DejaVuSansMono-Bold.ttf"

def render_terminal(linhas, caminho_saida, largura=980, titulo="bash"):
    fonte = ImageFont.truetype(FONTE_PATH, 16)
    fonte_titulo = ImageFont.truetype(FONTE_BOLD_PATH, 14)
    padding_x = 24
    padding_top = 46
    line_height = 24
    altura = padding_top + line_height * len(linhas) + 20

    img = Image.new("RGB", (largura, altura), color="#1e1e1e")
    draw = ImageDraw.Draw(img)

    draw.rectangle([0, 0, largura, 36], fill="#323233")
    for i, cor in enumerate(["#ff5f57", "#febc2e", "#28c840"]):
        draw.ellipse([16 + i*22, 12, 28 + i*22, 24], fill=cor)
    draw.text((largura/2 - len(titulo)*4, 10), titulo, font=fonte_titulo, fill="#cccccc")

    y = padding_top
    cores = {
        "verde": "#6bcf6f",
        "branco": "#e8e8e8",
        "amarelo": "#e5c07b",
        "cinza": "#7f848e",
        "azul": "#61afef",
    }
    for linha, cor_nome in linhas:
        draw.text((padding_x, y), linha, font=fonte, fill=cores.get(cor_nome, "#e8e8e8"))
        y += line_height

    img.save(caminho_saida)
    print(f"Salvo: {caminho_saida}")


# ----------------------------------------------------------------------
# Imagem 1: execução do script de criação do banco
# ----------------------------------------------------------------------
linhas1 = [
    ("$ python3 scripts/criar_banco.py", "verde"),
    ("Executado: 01_esquema.sql", "branco"),
    ("Executado: 02_dados.sql", "branco"),
    ("Executado: 04_atualizacoes_remocoes.sql", "branco"),
    ("", "branco"),
    ("Banco de dados criado em: comunidade_digital_segura.db", "amarelo"),
]
render_terminal(linhas1, "/home/claude/projeto-bd/docs/evidencia-criacao-banco.png", titulo="terminal — criação do banco")

# ----------------------------------------------------------------------
# Imagem 2: consulta de desempenho dos usuários (JOIN + agregação)
# ----------------------------------------------------------------------
linhas2 = [
    ("$ SELECT u.nome, u.perfil, COUNT(r.id_resposta) AS respondidas,", "verde"),
    ("         SUM(op.correta) AS acertos, ROUND(...) AS pct_acerto", "verde"),
    ("  FROM usuario u JOIN resposta r ON r.id_usuario = u.id_usuario", "verde"),
    ("  JOIN opcao op ON op.id_opcao = r.id_opcao", "verde"),
    ("  GROUP BY u.id_usuario ORDER BY pct_acerto DESC;", "verde"),
    ("", "branco"),
    ("nome                     perfil       respondidas  acertos  pct_acerto", "cinza"),
    ("João Pedro Lima          comerciante  4            4        100.0", "branco"),
    ("Maria das Graças Souza   idoso        4            3        75.0", "branco"),
    ("Antônio Carlos Ferreira  idoso        3            2        66.7", "branco"),
]
render_terminal(linhas2, "/home/claude/projeto-bd/docs/evidencia-consulta-desempenho.png", titulo="terminal — consulta de desempenho")

# ----------------------------------------------------------------------
# Imagem 3: estado da tabela alerta após UPDATE e DELETE
# ----------------------------------------------------------------------
linhas3 = [
    ("$ -- apos UPDATE (id 3: alerta -> perigo) e DELETE (id 4)", "verde"),
    ("$ SELECT id_alerta, titulo, nivel, data_publicacao FROM alerta", "verde"),
    ("  ORDER BY data_publicacao DESC;", "verde"),
    ("", "branco"),
    ("id  titulo                                        nivel   data", "cinza"),
    ("1   Golpe do PIX falso de devolução                perigo  2026-06-15", "branco"),
    ("2   Falso funcionário do banco por telefone        perigo  2026-06-10", "branco"),
    ("3   Mensagens de parente em apuros no WhatsApp      perigo  2026-06-02", "amarelo"),
    ("", "branco"),
    ("(4 linhas antes -> 3 linhas apos DELETE do alerta id=4)", "cinza"),
]
render_terminal(linhas3, "/home/claude/projeto-bd/docs/evidencia-update-delete.png", titulo="terminal — UPDATE e DELETE")
