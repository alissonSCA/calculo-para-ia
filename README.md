# Cálculo para IA

Site da disciplina: https://alissonSCA.github.io/calculo-para-ia/

## Como adicionar materiais

- **Nova aula:** copie `aulas/aula-01.md` para `aulas/aula-02.md`, mude o `title` e o `nav_order` no topo e escreva o conteúdo em Markdown. Fórmulas com `$...$` ou `$$...$$` (LaTeX).
- **Slides e listas (PDF):** coloque em `materiais/slides/` ou `materiais/listas/` e adicione o link em `materiais/index.md`.
- **Notebooks:** coloque em `materiais/notebooks/`. O link "Abrir no Colab" segue o modelo de `materiais/index.md`.
- **Cronograma e avisos:** edite `cronograma.md` e `index.md`.

Dá para fazer tudo pela própria interface do GitHub ("Add file" → "Upload files" ou o lápis de edição). O site atualiza sozinho em 1 ou 2 minutos após cada commit.

## Rodar localmente (opcional)

```bash
bundle install
bundle exec jekyll serve
```
