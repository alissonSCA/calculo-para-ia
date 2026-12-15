# Cálculo para IA

Site da disciplina: https://alissonSCA.github.io/calculo-para-ia/

## Como adicionar materiais

- **Aulas:** ficam em `aulas/parte-N/aula-NN.md`, geradas a partir da apostila. Para editar, mude o Markdown. Para uma aula nova, copie uma existente e ajuste `title` e `nav_order` no topo. Fórmulas em LaTeX entre `$$...$$` (vale dentro do texto e em linha separada).
- **Caixas:** use `{: .exemplo }`, `{: .atencao }` ou `{: .pratique }` na linha antes de um bloco `> ...`.
- **Apostila em PDF:** `materiais/apostila/aula-NN.pdf`.
- **Slides e listas (PDF):** coloque em `materiais/slides/` ou `materiais/listas/` e adicione o link em `materiais/index.md`.
- **Notebooks:** coloque em `materiais/notebooks/`. O link "Abrir no Colab" segue o modelo de `materiais/index.md`.
- **Cronograma e avisos:** edite `cronograma.md` e `index.md`.

Dá para fazer tudo pela própria interface do GitHub ("Add file" → "Upload files" ou o lápis de edição). O site atualiza sozinho em 1 ou 2 minutos após cada commit.

## Rodar localmente (opcional)

```bash
bundle install
bundle exec jekyll serve
```
