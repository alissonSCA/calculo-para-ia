---
title: "Aula 04 — Quadráticas e leitura do vértice"
parent: "Parte 1: Funções e modelos"
grand_parent: Aulas
nav_order: 4
---

# Aula 04 — Quadráticas e leitura do vértice
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-04.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Uma reta sobe ou desce sempre no mesmo sentido; uma curva quadrática pode descer e depois subir, ou fazer o caminho inverso. Nesta aula, vamos localizar seu ponto de retorno, ler alturas no gráfico e decidir o menor ou o maior valor **entre as entradas permitidas**. Faça os esboços no caderno, com eixos e escala identificados.

## 1. Do quadrado ao ponto de retorno

Considere $$q(x)=x^2$$ no domínio $$[-2,2]$$. Ele contém todos os números reais entre $$-2$$ e $$2$$, inclusive as pontas. Elevar ao quadrado significa multiplicar o número por ele mesmo: $$(-2)^2=(-2)\cdot(-2)=4$$.

| Entrada $$x$$ | $$-2$$ | $$-1$$ | $$0$$ | $$1$$ | $$2$$ |
|---|---|---|---|---|---|
| Saída $$q(x)$$ | $$4$$ | $$1$$ | $$0$$ | $$1$$ | $$4$$ |

Marque os pares $$(x,q(x))$$ com $$x$$ no eixo horizontal e $$q(x)$$ no vertical. Entre os pontos da tabela também há entradas permitidas: desenhe uma curva suave que desce até $$(0,0)$$ e volta a subir, limitada a $$[-2,2]$$. Essa curva tem **concavidade voltada para cima**. O ponto $$(0,0)$$ é o **vértice**, o ponto de retorno. A saída ali é o **mínimo**, isto é, o menor valor atingido: $$0$$. As entradas $$-1$$ e $$1$$ têm a mesma altura, pois estão à mesma distância de zero.

## 2. Ler a forma de vértice

Uma função quadrática pode ser apresentada na forma

$$
f(x)=A(x-h)^2+k,\qquad A\ne0.
$$

O parêntese zera em $$x=h$$; nessa entrada, a altura seria $$k$$. Portanto, o vértice da curva associada à expressão é **$$(h,k)$$**: primeiro vem a entrada, depois a saída. Confira sempre o domínio antes de colocar esse ponto no gráfico. Em $$(x-2)^2$$, temos $$h=2$$; em $$(x+1)^2=(x-(-1))^2$$, temos $$h=-1$$. Perguntar “qual entrada zera o parêntese?” evita trocar o sinal por engano.

Como um quadrado não é negativo, **se $$A>0$$**, as alturas são pelo menos $$k$$; a concavidade é para cima. **Se $$A<0$$**, as alturas são no máximo $$k$$; a concavidade é para baixo. Em ambos os casos, $$k$$ só é mínimo ou máximo **atingido pela função dada** quando $$h$$ pertence ao domínio. O tamanho de $$\vert A\vert $$ altera as alturas longe do vértice. Entradas $$h-d$$ e $$h+d$$, quando permitidas, dão a mesma altura.

{: .exemplo }
> Seja $$f(x)=(x-2)^2+1$$ em $$[0,4]$$. O parêntese zera em $$2$$, que é permitido; logo, o vértice é $$(2,1)$$. Como $$A=1>0$$, a concavidade é para cima e o mínimo é **$$1$$, atingido em $$x=2$$**. Por substituição, $$f(0)=5$$, $$f(1)=2$$, $$f(2)=1$$, $$f(3)=2$$ e $$f(4)=5$$. Marque $$(0,5),(1,2),(2,1),(3,2),(4,5)$$ e ligue-os por uma curva apenas de $$x=0$$ a $$x=4$$. Confira: $$f(3)=(3-2)^2+1=2$$, a altura de $$(3,2)$$.

O sinal de $$A$$ também distingue as curvas voltadas para baixo. Por exemplo, em $$g(x)=-2(x+1)^2+5$$, para $$x\in[-3,1]$$, o parêntese zera em $$-1$$. O vértice $$(-1,5)$$ pertence ao domínio; portanto, **$$5$$ é o máximo**, atingido em $$x=-1$$. Em torno dele, $$g(-2)=3$$ e $$g(0)=3$$; nas pontas, $$g(-3)=-3$$ e $$g(1)=-3$$. Mesmo com $$A$$ negativo, algumas saídas são positivas. Desenhe somente o arco permitido, com $$x$$ na horizontal e $$g(x)$$ na vertical.

## 3. A borda também conta

Agora tome $$p(x)=(x-3)^2+1$$ apenas em $$[0,2]$$. A expressão tem vértice em $$(3,1)$$, mas **$$3$$ não é entrada permitida**: esse ponto não faz parte do gráfico da função dada. Calcule as alturas no intervalo: $$p(0)=10$$, $$p(1)=5$$ e $$p(2)=2$$. Todo $$x$$ permitido fica à esquerda de $$3$$; quando $$x$$ cresce de $$0$$ até $$2$$, a distância até $$3$$ diminui. Assim, o trecho da curva desce de $$(0,10)$$ a $$(2,2)$$. O **máximo é $$10$$ em $$x=0$$** e o **mínimo é $$2$$ em $$x=2$$**, não $$1$$.

{: .atencao }
> Em um intervalo fechado que exclui $$h$$, calcule as saídas nas duas bordas e compare-as. O vértice da expressão pode estar fora do gráfico. Se alguma borda não estiver incluída no domínio, sua altura pode não ser atingida; nossos intervalos aqui incluem as pontas.

## 4. Uma curva de erro quadrático

Considere um registro ilustrativo de uma loja: gasto $$x=1$$ **centena de reais** e $$y=12$$ pedidos observados. Mantemos esse registro fixo e experimentamos a previsão $$\hat y_a(x)=ax+10$$, escolhendo o **parâmetro $$a$$** em $$[0,3]$$. A saída prevista para esse registro depende de $$a$$; o gasto observado não muda. Definimos o erro quadrático como o quadrado da diferença entre previsão e observação.

{: .exemplo }
> No dado fixo $$(x,y)=(1,12)$$, a previsão é $$\hat y_a(1)=a+10$$. Assim, $$E(a)=(\hat y_a(1)-12)^2=(a+10-12)^2=(a-2)^2$$, com $$a\in[0,3]$$. O parêntese zera em $$a=2$$, que pertence ao domínio: o vértice no plano $$(a,E)$$ é $$(2,0)$$ e o mínimo é **erro $$0$$ no parâmetro $$a=2$$**. Para esboçar, marque $$(0,4),(1,1),(2,0),(3,1)$$, com $$a$$ no eixo horizontal e $$E(a)$$ no vertical; ligue os pontos somente no intervalo permitido.

O valor de $$E(a)$$ mede o erro quadrático **desse único registro**. Acertar os $$12$$ pedidos com $$a=2$$ aqui não assegura acerto para outro gasto e outra observação. Observe também que, no gráfico do erro, a entrada é $$a$$, não $$x=1$$: o primeiro varia, o segundo permanece fixo.

## Fixação — resolva no caderno

Mostre as substituições e, nos esboços, nomeie os eixos, indique a escala e desenhe somente as entradas do domínio. Use papel quadriculado se tiver.

1. Para $$q(x)=x^2$$, $$x\in[-2,2]$$, complete uma tabela com $$x=-2,-1,0,1,2$$. Marque os pares, desenhe o trecho da curva e indique vértice, concavidade e mínimo. Confira $$q(-2)$$ por substituição.
2. Para $$f(x)=2(x+2)^2-3$$, $$x\in[-4,0]$$, indique $$A,h,k$$, o vértice e o extremo permitido. Calcule as saídas em $$-4,-3,-2,-1,0$$ e faça o esboço. Qual entrada zera $$x+2$$?
3. Para $$g(t)=-(t-1)^2+4$$, $$t\in[-1,3]$$, encontre $$g(-1),g(0),g(1),g(2),g(3)$$. Indique o vértice, a concavidade e o máximo; desenhe o gráfico com $$t$$ no eixo horizontal e confira $$g(2)$$ por substituição.
4. Para $$p(x)=(x-3)^2+1$$, $$x\in[0,2]$$, calcule as saídas em $$0,1,2$$ e desenhe o trecho permitido. O ponto $$(3,1)$$ pertence a esse gráfico? Dê o mínimo e o máximo no domínio, com as entradas em que ocorrem.
5. No registro ilustrativo fixo $$(x,y)=(1,12)$$, use $$\hat y_a(x)=ax+10$$ e $$a\in[0,3]$$. Escreva $$E(a)=(\hat y_a(1)-12)^2$$, calcule $$E(0),E(1),E(2),E(3)$$ e desenhe o gráfico $$(a,E)$$. Qual é o parâmetro que minimiza o erro? Um erro zero aqui garante erro zero em outros registros? Explique.
