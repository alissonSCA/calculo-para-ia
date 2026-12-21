# Como editar o site (professor)

Site da disciplina: https://alissonSCA.github.io/calculo-para-ia/

O site é um livro feito com o [Quarto](https://quarto.org/). Os textos ficam na pasta `livro/`, e o site gerado fica na raiz do repositório, que é a pasta publicada pelo GitHub Pages.

## Onde fica cada coisa

- `livro/aula-NN.qmd`: um capítulo por aula. No topo ficam os botões de materiais (apostila em PDF, slides, videoaula e apêndices) e, quando houver videoaula, o vídeo embutido. Depois vem o texto da apostila.
- `livro/index.qmd`: a página de apresentação.
- `livro/referencias.qmd`: a bibliografia.
- `livro/_quarto.yml`: a ordem dos capítulos e as três unidades.
- `livro/estilo.scss`: cores e aparência.
- `materiais/`: PDFs das apostilas, slides, gráficos interativos e notebooks. Os capítulos apontam para esses arquivos.

## Como adicionar materiais

- **Arquivo novo:** envie para `materiais/slides/`, `materiais/listas/`, `materiais/notebooks/` ou `materiais/interativos/` e acrescente um botão no bloco `::: {.materiais}` do capítulo da aula, seguindo o modelo dos botões que já estão lá.
- **Videoaula:** acrescente o botão `.mat-video` com o link do Drive e, se quiser o vídeo embutido, o bloco `::: {.video-wrap}` com o endereço terminado em `/preview` (veja a Aula 2).
- **Vídeos sugeridos nos slides:** todo vídeo que um slide indica (os slides "Apêndice N") também entra no capítulo da aula como `Apêndice 1`, `Apêndice 2`, na mesma ordem dos slides. Só o número, sem o título do vídeo.
- **Slide ou vídeo de mais de uma aula:** o link do slide, o vídeo e os apêndices ficam só na última dessas aulas. As aulas anteriores do grupo não ganham slide próprio: ficam só com a apostila. Exemplo: o slide das Aulas 30, 31 e 32 (`materiais/slides/aula-30-32.html`) está só no capítulo da Aula 32.
- **Texto da aula:** edite o `.qmd` direto. Fórmulas entre `$...$`; destaques com `::: {.callout-tip title="Exemplo resolvido"}`, `.callout-warning` (Atenção) e `.callout-note` (Pratique).

## Como o site é atualizado

Ao fazer commit de qualquer mudança em `livro/` na `main`, a ação "Gerar o livro" (em `.github/workflows/livro.yml`) roda o Quarto e faz o commit do site gerado na raiz. O site atualiza 1 ou 2 minutos depois. Dá para fazer tudo pela própria interface do GitHub.

Para gerar no seu computador, instale o Quarto e rode, na raiz do repositório:

```bash
bash livro/publicar.sh
```

Para só ver o livro enquanto edita: `cd livro && quarto preview`.
