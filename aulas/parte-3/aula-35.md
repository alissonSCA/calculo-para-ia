---
title: "Aula 35 — Síntese de superfícies e gradientes"
parent: "Parte 3: Várias variáveis e otimização"
grand_parent: Aulas
nav_order: 35
---

# Aula 35 — Síntese de superfícies e gradientes
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-35.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Um mesmo modelo pode ser visto por quatro perguntas: **onde estamos**, **qual é o custo ali**, **como o custo varia ao mudar uma entrada por vez** e **para onde aponta sua seta de aumento local**. Nesta aula, você vai reunir essas leituras em um mapa feito no papel. A escolha de uma atualização numérica fica para a Aula 36.

## 1. Dos registros ao custo

Considere os dois registros **ilustrativos** de uma loja: $$(x_1,y_1)=(0,1)$$ e $$(x_2,y_2)=(1,3)$$. O gasto $$x$$ é medido em centenas de reais e $$y$$ em pedidos. A previsão é $$\hat y_{w,b}(x)=wx+b$$, para $$x\in\{0,1,2,3,4\}$$; os parâmetros $$w$$ e $$b$$ podem ser números reais. **Os registros ficam fixos** quando comparamos escolhas de $$(w,b)$$.

No gasto $$0$$, o modelo prevê $$b$$ pedidos; no gasto $$1$$, prevê $$w+b$$. As diferenças entre previsão e observação são $$b-1$$ e $$w+b-3$$. O custo médio dos dois erros quadráticos é

$$
J_2(w,b)=\frac{(b-1)^2+(w+b-3)^2}{2}.
$$

O par $$(w,b)$$ é uma **posição** no plano dos parâmetros. O número $$J_2(w,b)$$ é a **altura** do custo nessa posição, em pedidos². Se imaginarmos uma superfície, a posição ocupa o plano horizontal e o custo é a altura acima dela. Este não é o gráfico do gasto $$x$$ contra os pedidos previstos.

{: .exemplo }
> Na posição $$(0,0)$$, as previsões são $$0$$ e $$0$$; os erros são $$-1$$ e $$-3$$. Portanto, $$J_2(0,0)=[(-1)^2+(-3)^2]/2=(1+9)/2=5$$ pedidos². No mapa dos parâmetros, marcamos $$(0,0)$$ e anotamos **altura 5**. Na superfície, isso corresponderia ao ponto $$(0,0,5)$$: o $$5$$ não é uma terceira entrada do custo.

## 2. Nível: mesma altura, posições possivelmente diferentes

Para um custo fixado $$k$$, o **nível $$k$$** reúne as posições cuja altura é $$k$$. A equação a verificar é

$$
J_2(w,b)=k\quad\Longleftrightarrow\quad(b-1)^2+(w+b-3)^2=2k.
$$

Não é preciso conhecer o formato completo do contorno para testar uma posição: basta substituir $$w$$ e $$b$$. Como a soma de quadrados nunca é negativa, não há nível com $$k<0$$. No nível $$0$$, os dois erros precisam valer zero ao mesmo tempo: $$b-1=0$$ e $$w+b-3=0$$. Assim, $$b=1$$, $$w=2$$, e a única posição do nível zero é $$(2,1)$$. O custo zero é o menor possível **para esses dois registros**; um novo registro pode ter outro erro.

{: .atencao }
> Em outra função, como $$f(x,y)=x^2+y^2$$, alguns níveis são círculos. Não transporte essa forma para $$J_2$$: aqui as posições são $$(w,b)$$ e usamos a equação de nível do próprio custo. Um desenho esquemático pode marcar pontos sem inventar um contorno.

## 3. Parciais: uma entrada por vez

A **parcial em $$w$$** mede a inclinação local do custo quando mudamos apenas $$w$$ e mantemos $$b$$ fixo. A **parcial em $$b$$** faz o contrário. Ao derivar os quadrados, conservamos a divisão por $$2$$:

$$
J_{2,w}(w,b)=\frac{0+2(w+b-3)}{2}=w+b-3.
$$

O primeiro erro, $$b-1$$, não depende de $$w$$, por isso contribui com zero para a primeira conta. Já $$b$$ está nas duas previsões:

$$
J_{2,b}(w,b)=\frac{2(b-1)+2(w+b-3)}{2}=w+2b-4.
$$

As parciais são **taxas locais**, não novas alturas. Juntas, formam o **gradiente**, um vetor associado à posição onde foram calculadas:

$$
\nabla J_2(w,b)=\bigl(J_{2,w}(w,b),J_{2,b}(w,b)\bigr)=\bigl(w+b-3,\ w+2b-4\bigr).
$$

Quando o gradiente não é zero, sua seta aponta a direção de maior **aumento local** do custo entre pequenos deslocamentos de igual comprimento; a seta oposta indica diminuição local. Não confunda uma seta com uma ordem para dar um salto do tamanho de suas componentes: estamos descrevendo a vizinhança do ponto.

{: .exemplo }
> A posição $$(4,2)$$ dá erros $$2-1=1$$ e $$4+2-3=3$$, então $$J_2(4,2)=(1^2+3^2)/2=5$$ pedidos²: é outra posição do **mesmo nível 5** de $$(0,0)$$. Mas suas parciais são $$J_{2,w}(4,2)=4+2-3=3$$ e $$J_{2,b}(4,2)=4+2\cdot2-4=4$$; sua seta é $$\nabla J_2(4,2)=(3,4)$$, partindo de $$(4,2)$$. Na origem, as parciais são $$-3$$ e $$-4$$, com seta $$(-3,-4)$$ partindo de $$(0,0)$$. Alturas iguais não obrigam setas iguais.

## 4. Um mapa no caderno

Trace $$w$$ na horizontal e $$b$$ na vertical, com origem e escala de uma unidade por quadrinho. Marque $$(0,0)$$ e $$(4,2)$$, cada qual com rótulo **5**; marque $$(2,1)$$ com rótulo **0**. Esses rótulos são alturas, não coordenadas adicionais. Se quiser, marque também $$(1,1)$$: ali $$J_2(1,1)=[0^2+(-1)^2]/2=0{,}5$$.

Faça uma seta pequena saindo de $$(0,0)$$ para o lado de $$w$$ negativo e $$b$$ negativo, rotulada $$\nabla J_2(0,0)=(-3,-4)$$. Faça outra saindo de $$(4,2)$$ para os lados positivos, rotulada $$\nabla J_2(4,2)=(3,4)$$. Use o sinal para indicar o sentido; **não** precisa desenhar setas com três e quatro quadrinhos. Em cada ponto, a direção oposta à seta de aumento indica diminuição **perto daquele ponto**. Não trace uma curva circular por suposição.

| Posição $$(w,b)$$ | Altura $$J_2$$ (pedidos²) | Parciais $$J_{2,w}$$ e $$J_{2,b}$$ | Vetor $$\nabla J_2$$ |
|---|---:|---:|---:|
| $$(0,0)$$ | $$5$$ | $$-3$$ e $$-4$$ | $$(-3,-4)$$ |
| $$(2,1)$$ | $$0$$ | $$0$$ e $$0$$ | $$(0,0)$$ |
| $$(4,2)$$ | $$5$$ | $$3$$ e $$4$$ | $$(3,4)$$ |

Em $$(2,1)$$, o gradiente nulo não aponta uma direção preferida de aumento de primeira ordem. **Não é o vetor zero, sozinho, que demonstra o mínimo**: neste caso, a justificativa é que o custo é uma soma de quadrados dividida por $$2$$, logo nunca é negativo, e vale zero nesse par.

## Fixação — resolva no caderno

Reserve cerca de 30 minutos. Use os dois registros fixos $$(0,1)$$ e $$(1,3)$$ e a fórmula de $$J_2$$ acima. Mostre as substituições; calculadora comum é opcional. **Sem usar uma regra de atualização**, responda:

1. Para $$(0,0)$$, $$(1,1)$$, $$(2,1)$$ e $$(4,2)$$, monte uma tabela de dois erros, altura $$J_2$$ e nível de cada posição. Quais posições distintas têm altura igual?
2. Escreva a equação do nível $$k$$ sem a fração. Teste, substituindo, se $$(4,2)$$ e $$(1,1)$$ estão no nível $$5$$. Por que não existe nível $$-1$$?
3. Escreva $$J_{2,w}$$ e $$J_{2,b}$$, indicando qual parâmetro fica fixo em cada caso. Por que o erro do registro com $$x=0$$ não afeta $$J_{2,w}$$? Separe, em $$(0,0)$$, a altura, as duas parciais e o vetor gradiente.
4. **Diagrama no papel:** faça os eixos $$w$$ e $$b$$, marque os quatro pares do item 1 e anote a altura ao lado de cada um. Sem traçar um contorno completo, destaque as posições no nível $$5$$; desenhe as setas de gradiente com origem em $$(0,0)$$ e $$(4,2)$$. O que significam as setas opostas perto de cada ponto?
5. Uma pessoa diz: “A altura em $$(0,0)$$ é $$-3$$ e o gradiente zero em $$(2,1)$$ prova sozinho um mínimo para qualquer conjunto de registros.” Corrija a frase. Explique por que há mínimo **para os dois registros fixos** e o que não podemos afirmar sobre registros novos.
