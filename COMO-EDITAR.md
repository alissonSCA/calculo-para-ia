# Como editar o site (professor)

Site da disciplina: https://alissonSCA.github.io/calculo-para-ia/

## Como adicionar materiais

Tudo é organizado pelo `cronograma.md`: uma tabela por unidade, uma linha por aula.

- **Apostila:** `materiais/apostila/aula-NN.pdf`, já linkada em cada aula.
- **Outros materiais:** envie o arquivo para `materiais/slides/`, `materiais/listas/`, `materiais/notebooks/` ou `materiais/interativos/` (páginas HTML) e acrescente o link na coluna "Materiais" da aula, separado por um espaço. Ex.: `[Slides](materiais/slides/aula-05.pdf)`.
- **Datas:** troque "A definir" pela data na coluna "Data".
- **Avisos:** edite `index.md`.

Dá para fazer tudo pela própria interface do GitHub ("Add file" → "Upload files" ou o lápis de edição). O site atualiza sozinho em 1 ou 2 minutos após cada commit.

## Rodar localmente (opcional)

```bash
bundle install
bundle exec jekyll serve
```
