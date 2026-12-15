---
title: "Aula 1: Funções e Cálculo em IA"
parent: Aulas
nav_order: 1
---

# Aula 1: Funções e por que o Cálculo importa em IA
{: .no_toc }

<details open markdown="block">
  <summary>Nesta página</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

**Materiais:** [Slides (PDF)](../materiais/slides/aula-01.pdf) · [Lista 1](../materiais/listas/lista-01.pdf) · [Notebook](../materiais/notebooks/aula-01.ipynb)

---

## Um modelo é uma função

Um modelo de aprendizado de máquina pode ser visto como uma função $f_\theta$ que recebe uma entrada $x$ e devolve uma previsão $\hat{y} = f_\theta(x)$. Os números $\theta$ são os **parâmetros** que queremos aprender.

{: .exemplo }
> A regressão linear simples usa $f_\theta(x) = w x + b$, com $\theta = (w, b)$.

## Medindo o erro

Para saber se o modelo é bom, usamos uma **função de perda**. Um exemplo clássico é o erro quadrático médio:

$$
L(\theta) = \frac{1}{n} \sum_{i=1}^{n} \big( f_\theta(x_i) - y_i \big)^2 .
$$

{: .definicao }
> Treinar um modelo é encontrar os parâmetros $\theta$ que tornam $L(\theta)$ o menor possível.

## Onde entra o Cálculo

Para minimizar $L$, precisamos saber em que direção mudar $\theta$. A derivada (e, com várias variáveis, o gradiente) diz exatamente isso. Esse é o fio condutor do curso.

## Exercícios

1. Escreva a função de perda para a regressão linear com os pontos $(1, 2)$, $(2, 3)$ e $(3, 5)$.
2. Calcule $L(\theta)$ para $w = 1$ e $b = 1$.
