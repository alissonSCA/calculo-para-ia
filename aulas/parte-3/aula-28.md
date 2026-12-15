---
title: "Aula 28 — Extremos no intervalo e funções de duas entradas"
parent: "Parte 3: Várias variáveis e otimização"
grand_parent: Aulas
nav_order: 28
---

# Aula 28 — Extremos no intervalo e funções de duas entradas
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-28.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Nesta aula, encerramos o estudo de extremos de funções de uma entrada e abrimos uma nova pergunta: o que acontece quando uma regra precisa de **dois números** para produzir uma saída? Faça as substituições no papel; não é necessário desenhar superfícies.

## 1. Depois da prova: como revisar uma solução

Ao rever uma avaliação, compare sua própria resolução com o enunciado e com o gabarito disponibilizado para aquela prova. Pergunte, em cada questão: **qual era o domínio?** O resultado pedido era um valor da função, uma tendência ao se aproximar de um ponto, uma taxa média ou uma taxa instantânea? Ao derivar uma composição, você incluiu o fator da expressão interna? Ao buscar extremos em um intervalo fechado, examinou também as bordas? Essas perguntas ajudam a localizar um passo a refazer, sem presumir quais dificuldades qualquer pessoa teve. As respostas e a pontuação de itens específicos devem ser conferidas no material da própria avaliação.

## 2. Fechamento: menor e maior erro em $$[0,3]$$

Retomemos um registro **ilustrativo** de uma loja: em um dia, o gasto $$x=3$$ (centenas de reais) veio acompanhado de $$y=14$$ pedidos observados. A previsão $$\hat y_a(x)=ax+10$$ depende do parâmetro ajustável $$a$$. Para esse dia fixo, a previsão é $$\hat y_a(3)=3a+10$$. A diferença entre previsão e observação é $$3a+10-14=3a-4$$. Seu quadrado define

$$
E(a)=(3a-4)^2,\qquad a\in[0,3].
$$

A **entrada** de $$E$$ é $$a$$; $$x=3$$ e $$y=14$$ são dados fixos, não entradas que variam nesta conta. A saída $$E(a)$$ mede erro quadrático, em pedidos². Como encontrar o menor e o maior valor **no intervalo inteiro**?

{: .exemplo }
> No interior $$0<a<3$$, a regra da cadeia dá $$E'(a)=2(3a-4)\cdot3=6(3a-4)$$. O candidato estacionário é $$a=4/3$$, pois aí $$E'(a)=0$$. Antes dele, $$3a-4<0$$ e $$E$$ diminui; depois dele, $$3a-4>0$$ e $$E$$ aumenta. Calculamos também as bordas: $$E(0)=(-4)^2=16$$, $$E(4/3)=0^2=0$$ e $$E(3)=5^2=25$$. Portanto, o **mínimo é 0 pedido² em $$a=4/3$$** e o **máximo é 25 pedidos² em $$a=3$$**. O zero da derivada era um candidato interior, não uma licença para ignorar $$a=0$$ e $$a=3$$.

| Entrada permitida $$a$$ | $$0$$ (borda) | $$4/3$$ (interior) | $$3$$ (borda) |
|---|---:|---:|---:|
| Erro $$E(a)$$ (pedidos²) | $$16$$ | $$0$$ | $$25$$ |

O erro nulo significa que a previsão coincide com os pedidos observados **nesse dia**; não promete acerto em outros registros. Nas bordas, basta substituir na função: uma derivada dos dois lados não é necessária para comparar os valores do intervalo fechado.

{: .atencao }
> Para procurar extremos em $$[u,v]$$, separe os candidatos do interior e as duas bordas. Verifique onde a função cresce ou decresce e compare os valores permitidos antes de concluir.

## 3. Nova entrada: um par ordenado

Até aqui, $$E$$ recebia **um número**, $$a$$. Uma função de duas entradas recebe **um par ordenado** $$(w,b)$$: a primeira posição substitui $$w$$, a segunda substitui $$b$$, e a saída é um número. A ordem pode mudar o resultado. Escolhemos as letras $$w$$ e $$b$$ para dois **parâmetros**; no exemplo da loja, $$x$$ indicava gasto e $$y$$ indicava pedidos observados. Nem $$w$$ nem $$b$$ são aquele $$y$$ observado. Escrever genericamente $$f(x,y)$$ é apenas nomear dois lugares de entrada; não transforma a segunda posição em um dado observado.

Considere outra regra, também ilustrativa:

$$
f(w,b)=(w-1)^2+(b-2)^2,\qquad (w,b)\in\mathbb{R}^2.
$$

O domínio $$\mathbb{R}^2$$ é o conjunto de **todos os pares ordenados de números reais**. O par inteiro é uma entrada, mas não é um único número real. Cada entrada permitida produz uma saída real não negativa. Os números $$1$$ e $$2$$ na fórmula são referências escolhidas para esta regra, não observações da loja. Aqui, $$f$$ não é o erro $$E$$ do dia anterior.

{: .exemplo }
> Para o par $$(0,2)$$, substituímos $$w=0$$ e $$b=2$$: $$f(0,2)=(0-1)^2+(2-2)^2=1+0=1$$. Invertendo a ordem, $$f(2,0)=(2-1)^2+(0-2)^2=1+4=5$$. Ambos os pares pertencem a $$\mathbb{R}^2$$, mas suas saídas diferem. Para $$(1,2)$$, os dois quadrados são zero: $$f(1,2)=0$$.

## 4. Uma tabela para ler os pares

Em cada célula, use $$w$$ da **linha** e $$b$$ da **coluna**. Por exemplo, a linha $$w=1$$ com a coluna $$b=3$$ representa o par $$(1,3)$$ e dá $$f(1,3)=(1-1)^2+(3-2)^2=1$$.

| $$w$$ (linha) / $$b$$ (coluna) | $$0$$ | $$2$$ | $$3$$ |
|---|---:|---:|---:|
| $$0$$ | $$f(0,0)=5$$ | $$f(0,2)=1$$ | $$f(0,3)=2$$ |
| $$1$$ | $$f(1,0)=4$$ | $$f(1,2)=0$$ | $$f(1,3)=1$$ |
| $$2$$ | $$f(2,0)=5$$ | $$f(2,2)=1$$ | $$f(2,3)=2$$ |

A tabela mostra apenas alguns pares de um domínio infinito. As colunas são valores do parâmetro $$b$$, **não** contagens de pedidos observados. Uma fórmula igual poderia definir outra função com domínio menor: se $$g(w,b)=(w-1)^2+(b-2)^2$$ apenas para $$(w,b)\in[0,2]\times[0,3]$$, então $$g(2,3)$$ está definida, mas $$g(3,2)$$ não está, porque $$3$$ não pertence ao primeiro intervalo. Para aceitar um par, confira **as duas posições**. Na Aula 29 veremos como representar saídas de duas entradas como alturas; aqui nos concentramos em domínio, substituição e tabela.

## Fixação — resolva no caderno

Reserve tempo para explicitar as substituições. Nas questões de extremos, confira interior e bordas; nas de duas entradas, indique qual número ocupa cada posição. Calculadora comum é opcional.

1. Para $$E(a)=(3a-4)^2$$ em $$[0,3]$$, encontre $$E'(a)$$ no interior, seu zero e o sinal da derivada de cada lado. Compare os valores em $$a=0$$, no candidato interior e em $$a=3$$. Onde ocorrem o mínimo e o máximo? Quais dados da loja ficam fixos?
2. O custo ilustrativo $$C(t)=(t-1)^2+1$$ tem domínio $$[0,2]$$. Determine $$C'(t)$$ no interior, estude seus sinais e compare os valores do candidato e das bordas para localizar o mínimo. Por que o zero da derivada, isoladamente, não encerra a análise?
3. Para $$f(w,b)=(w-1)^2+(b-2)^2$$ em $$\mathbb{R}^2$$, calcule $$f(0,2)$$, $$f(2,0)$$ e $$f(1,2)$$. Em $$f(2,0)$$, que número ocupa o lugar de $$w$$? A saída é um par ou um número?
4. Com a mesma função $$f$$, monte uma tabela com linhas $$w=0,1$$ e colunas $$b=1,3$$. Anote o par e a saída em cada célula. Alguma coluna representa pedidos observados? Justifique.
5. Defina $$g(w,b)=(w-1)^2+(b-2)^2$$ com domínio $$[0,2]\times[0,3]$$. Decida quais dos pares $$(2,3)$$, $$(3,2)$$ e $$(1,-1)$$ pertencem ao domínio. Calcule $$g$$ apenas nos pares permitidos e explique o papel de cada intervalo.
