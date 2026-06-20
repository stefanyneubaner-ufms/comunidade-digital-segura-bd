import graphviz

dot = graphviz.Digraph('DER', format='png')
dot.attr(rankdir='TB', bgcolor='white', fontname='Helvetica', splines='spline', nodesep='0.5', ranksep='0.7')
dot.attr('node', shape='plaintext', fontname='Helvetica')
dot.attr('edge', fontname='Helvetica', fontsize='10', color='#5F5E5A', arrowsize='0.7')

def entidade(nome, pk, campos, cor_header='#0C447C', cor_fundo='#E6F1FB'):
    linhas = ''.join(
        f'<TR><TD ALIGN="LEFT" CELLPADDING="4"><FONT POINT-SIZE="10">{c}</FONT></TD></TR>'
        for c in campos
    )
    label = f'''<
    <TABLE BORDER="1" CELLBORDER="0" CELLSPACING="0" COLOR="{cor_header}" BGCOLOR="white">
      <TR><TD BGCOLOR="{cor_header}" ALIGN="CENTER" CELLPADDING="6"><FONT COLOR="white" POINT-SIZE="11"><B>{nome}</B></FONT></TD></TR>
      <TR><TD BGCOLOR="{cor_fundo}" ALIGN="LEFT" CELLPADDING="4"><FONT POINT-SIZE="10"><B>PK {pk}</B></FONT></TD></TR>
      {linhas}
    </TABLE>
    >'''
    dot.node(nome, label=label)

entidade('ADMINISTRADOR', 'id_administrador', ['nome', 'email', 'senha_hash', 'criado_em'])
entidade('ALERTA', 'id_alerta', ['titulo', 'texto', 'nivel', 'data_publicacao', 'FK id_administrador'], cor_header='#993C1D', cor_fundo='#FAECE7')
entidade('GUIA', 'id_guia', ['titulo', 'resumo', 'icone', 'FK id_administrador'], cor_header='#0F6E56', cor_fundo='#E1F5EE')
entidade('PASSO', 'id_passo', ['FK id_guia', 'ordem', 'descricao'], cor_header='#0F6E56', cor_fundo='#E1F5EE')
entidade('QUIZ', 'id_quiz', ['titulo', 'FK id_administrador'], cor_header='#534AB7', cor_fundo='#EEEDFE')
entidade('PERGUNTA', 'id_pergunta', ['FK id_quiz', 'enunciado', 'explicacao', 'ordem'], cor_header='#534AB7', cor_fundo='#EEEDFE')
entidade('OPCAO', 'id_opcao', ['FK id_pergunta', 'texto', 'correta', 'ordem'], cor_header='#534AB7', cor_fundo='#EEEDFE')
entidade('USUARIO', 'id_usuario', ['nome', 'perfil', 'criado_em'], cor_header='#993556', cor_fundo='#FBEAF0')
entidade('RESPOSTA', 'id_resposta', ['FK id_usuario', 'FK id_pergunta', 'FK id_opcao', 'respondido_em'], cor_header='#993556', cor_fundo='#FBEAF0')

dot.edge('ADMINISTRADOR', 'ALERTA', label='publica  1:N')
dot.edge('ADMINISTRADOR', 'GUIA', label='publica  1:N')
dot.edge('ADMINISTRADOR', 'QUIZ', label='publica  1:N')
dot.edge('GUIA', 'PASSO', label='contém  1:N')
dot.edge('QUIZ', 'PERGUNTA', label='contém  1:N')
dot.edge('PERGUNTA', 'OPCAO', label='contém  1:N')
dot.edge('USUARIO', 'RESPOSTA', label='registra  1:N')
dot.edge('PERGUNTA', 'RESPOSTA', label='recebe  1:N')
dot.edge('OPCAO', 'RESPOSTA', label='escolhida em  1:N')

dot.render('/home/claude/projeto-bd/docs/der', cleanup=True)
print("Diagrama gerado.")
