---
title: "Aula 25 — Extremos e sinal da derivada"
parent: "Parte 2: Limites e derivadas"
grand_parent: Aulas
nav_order: 25
---

# Aula 25 — Extremos e sinal da derivada
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-25.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Como reconhecer o ponto mais baixo ou mais alto de uma curva? A derivada indica se a altura está diminuindo ou aumentando quando avançamos para a direita. Nesta aula, você vai procurar candidatos a extremos, verificar o sinal da derivada e comparar valores nas bordas de um intervalo. Faça as contas no papel; calculadora comum é opcional.

## 1. O que é um extremo?

Na curva $$q(x)=x^2$$, os valores descem até $$q(0)=0$$ e depois sobem. Como $$x^2\geq0$$ para toda entrada real, $$0$$ é o **mínimo no domínio inteiro**, atingido em $$x=0$$. A **entrada** onde ocorre o mínimo é $$0$$; o **valor** mínimo também é $$0$$ neste caso, mas são ideias diferentes.

Um **mínimo local** em $$c$$ é uma altura $$f(c)$$ que não supera as alturas de entradas permitidas suficientemente próximas de $$c$$. Num **máximo local**, $$f(c)$$ não fica abaixo das alturas próximas. Para chamar um extremo de **mínimo ou máximo no domínio inteiro**, precisamos compará-lo com todas as entradas permitidas. Um extremo local pode não ser o maior ou o menor valor do domínio inteiro.

No **interior** de um intervalo, marque como *candidatos* os pontos $$c$$ para os quais $$f(c)$$ está definido e **$$f'(c)=0$$ ou $$f'(c)$$ não existe**. Uma tangente horizontal e uma esquina merecem atenção, mas não garantem extremo. Se $$f(c)$$ não existe, não há altura para classificar. Nas **bordas** de um intervalo fechado, calcule diretamente os valores da função: elas também podem conter os extremos no intervalo.

## 2. Leia os sinais antes e depois

Quando $$f'$$ é negativa num trecho, a altura diminui ao avançar para a direita; quando é positiva, a altura aumenta. Ao atravessar um candidato interior, uma mudança de **negativo para positivo** ($$-\to+$$) indica **mínimo local**; de **positivo para negativo** ($$+\to-$$), **máximo local**. Confira se o sinal vale em cada trecho inteiro, e não apenas em um número escolhido. Se não houver mudança de direção, investigue: pode não haver extremo.

| Sinal à esquerda | Sinal à direita | Leitura da curva |
|---|---|---|
| $$-$$ | $$+$$ | Desce e depois sobe: mínimo local |
| $$+$$ | $$-$$ | Sobe e depois desce: máximo local |
| $$+$$ | $$+$$ | Continua subindo: sem extremo por essa troca |

{: .exemplo }
> Considere $$g(x)=-(x-1)^2+4$$ em $$[-1,3]$$. No interior, $$g'(x)=-2(x-1)$$; o candidato é $$x=1$$. Para $$-1<x<1$$, temos $$x-1<0$$ e $$g'(x)>0$$: a curva sobe. Para $$1<x<3$$, temos $$g'(x)<0$$: ela desce. Logo, $$g(1)=4$$ é máximo local. Para decidir no intervalo todo, compare $$g(-1)=0$$, $$g(1)=4$$ e $$g(3)=0$$. Como a curva sobe em todo o primeiro trecho e desce em todo o segundo, o **máximo em $$[-1,3]$$** é $$4$$ em $$x=1$$; o **mínimo** é $$0$$ em ambas as bordas, $$x=-1$$ e $$x=3$$.

O zero da derivada, sozinho, não resolve a questão. Para $$h(x)=x^3$$ em $$\mathbb{R}$$, vale $$h'(x)=3x^2$$ e $$h'(0)=0$$. Mas $$3x^2>0$$ tanto para $$x<0$$ quanto para $$x>0$$: a curva continua subindo dos dois lados. Por exemplo, $$h(−0,1)=−0,001<h(0)=0<h(0,1)=0,001$$. Isso também acontece para entradas tão próximas de zero quanto quisermos. Portanto $$x=0$$ **não é mínimo nem máximo local**, apesar da derivada nula.

## 3. Uma esquina também pode ser mínimo

A ReLU é $$R(x)=\max(0,x)$$: vale $$0$$ para $$x\leq0$$ e vale $$x$$ para $$x>0$$. Em $$x=0$$, a função está definida, $$R(0)=0$$, mas a derivada bilateral **não existe**: a inclinação é $$0$$ à esquerda e $$1$$ à direita. Essa esquina é um candidato interior se o domínio contém entradas dos dois lados de zero.

Como $$R(x)\geq0=R(0)$$ para todo real, $$0$$ é um **valor mínimo no domínio inteiro**. Ele também ocorre em todas as entradas negativas; não é exclusivo da esquina. Aqui não usamos a regra “derivada negativa vira positiva”, pois a derivada à esquerda é zero: a comparação das **alturas** mostra o mínimo. Derivada inexistente não significa função inexistente.

{: .atencao }
> A busca de candidatos é uma etapa, não uma lista pronta de respostas. Em intervalo fechado, inclua as duas bordas na comparação final mesmo quando a derivada só é examinada no interior. Um zero calculado fora do domínio não é candidato da função dada.

## 4. Um erro de previsão em intervalo fechado

Retome um registro **ilustrativo** da loja: gasto $$x=3$$ centenas de reais e $$y=14$$ pedidos observados. A previsão é $$ŷₐ(x)=ax+10$$, para $$x\in\{0,1,2,3,4\}$$ e $$a\in[0,3]$$. Mantemos esse registro fixo e variamos **somente $$a$$**. Nesse dia, a previsão vale $$ŷₐ(3)=3a+10$$ pedidos. Seu erro quadrático, medido em pedidos ao quadrado, é

$$
E(a)=[ŷₐ(3)−14]^2=(3a−4)^2, \qquad a\in[0,3].
$$

{: .exemplo }
> No interior $$0<a<3$$, a regra da cadeia dá $$E'(a)=2(3a−4)\cdot3=6(3a−4)$$. O candidato satisfaz $$3a−4=0$$, isto é, $$a=4/3$$. Antes dele, $$E'(a)<0$$; depois, $$E'(a)>0$$. O erro desce e sobe: há mínimo em $$4/3$$. Compare também as bordas: $$E(0)=(−4)^2=16$$, $$E(4/3)=0^2=0$$ e $$E(3)=5^2=25$$. Como esses sinais valem nos trechos inteiros, o **mínimo em $$[0,3]$$** é $$0$$ em $$a=4/3$$ e o **máximo** é $$25$$ em $$a=3$$.

O ajuste $$a=4/3$$ prevê exatamente $$14$$ pedidos **para esse único registro fixo**. Não garante acerto para outros dias ou gastos. Note também que $$a$$ é a entrada de $$E$$; o gasto $$x=3$$ não varia nesta conta. Não é preciso atribuir uma derivada bilateral às bordas $$a=0$$ e $$a=3$$ para comparar seus valores.

Se um candidato da expressão cair fora do domínio, descarte-o. Por exemplo, para $$p(x)=(x-3)^2+1$$ somente em $$[0,2]$$, a expressão $$p'(x)=2(x-3)$$ zeraria em $$3$$, que **não pertence** ao intervalo. Em todo o interior permitido $$p'(x)<0$$, então a função desce de $$p(0)=10$$ até $$p(2)=2$$: o máximo é $$10$$ na borda $$0$$ e o mínimo é $$2$$ na borda $$2$$. A altura $$1$$ em $$x=3$$ não pertence a esta função restrita.

## Fixação — resolva no caderno

Reserve cerca de 30 minutos. Em cada item, indique o domínio, os candidatos interiores, os sinais da derivada nos trechos pertinentes e os valores que precisam ser comparados. Justifique suas conclusões; não basta informar uma entrada.

1. Para $$q(x)=x^2$$ em $$[-2,2]$$, encontre o candidato interior, os sinais de $$q'$$ de cada lado e os valores $$q(-2)$$, $$q(0)$$ e $$q(2)$$. Informe os extremos no intervalo e onde ocorrem.
2. Para $$g(x)=-(x-1)^2+4$$ em $$[-1,3]$$, calcule $$g'$$ no interior e verifique seus sinais antes e depois de $$1$$. Compare $$g(-1)$$, $$g(1)$$ e $$g(3)$$ para identificar os extremos no intervalo.
3. Para $$h(x)=x^3$$ em $$\mathbb{R}$$, encontre o zero de $$h'$$ e compare seu sinal dos dois lados. Calcule $$h(−0,1)$$, $$h(0)$$ e $$h(0,1)$$. O zero encontrado é extremo local? Explique.
4. Para $$R(x)=\max(0,x)$$ em $$[-2,2]$$, calcule $$R(-2)$$, $$R(0)$$ e $$R(2)$$. Onde a derivada não existe no interior? Indique o mínimo e o máximo no intervalo, incluindo **todas** as entradas em que o mínimo ocorre.
5. Para o registro ilustrativo $$x=3$$, $$y=14$$ e $$ŷₐ(x)=ax+10$$, com $$a\in[0,3]$$, escreva $$E(a)=[ŷₐ(3)−14]^2$$. Derive no interior, examine o sinal de $$E'$$ e compare $$E(0)$$, $$E(4/3)$$ e $$E(3)$$. Quais são os extremos **nesse intervalo**? Esse ajuste garante acerto em outros dias?
6. Para $$p(x)=(x-3)^2+1$$ em $$[0,2]$$, calcule $$p'$$ no interior. O zero da expressão derivada é permitido? Use o sinal e os valores nas bordas para determinar máximo e mínimo no intervalo.

{: .pratique }
> Antes de terminar, confira se você distinguiu **entrada** de **valor do extremo**, incluiu as bordas e rejeitou qualquer candidato fora do domínio.
