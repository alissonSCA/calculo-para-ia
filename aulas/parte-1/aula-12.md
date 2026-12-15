---
title: "Aula 12 — Limites laterais e revisão do primeiro terço"
parent: "Parte 1: Funções e modelos"
grand_parent: Aulas
nav_order: 12
---

# Aula 12 — Limites laterais e revisão do primeiro terço
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-12.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Nesta revisão, vamos olhar para uma função chegando a uma entrada por dois lados e retomar as ferramentas usadas para ler modelos: domínio, gráficos, composições, ativações e erro de previsão. Faça as contas no caderno; papel e calculadora comum opcional bastam. Os dados dos exemplos são ilustrativos.

## 1. Chegar pela esquerda ou pela direita

Para estudar uma função perto de $$c$$, escolha entradas **permitidas no domínio**, diferentes de $$c$$, cada vez mais próximas dele. Se as entradas são menores que $$c$$, chegamos pela esquerda e escrevemos $$\lim_{x\to c^-}f(x)$$. Se são maiores, chegamos pela direita: $$\lim_{x\to c^+}f(x)$$. O sinal pequeno junto de $$c$$ indica **o lado das entradas**; não diz se a saída é positiva ou negativa.

É preciso haver entradas do domínio arbitrariamente próximas de $$c$$ no lado considerado. Em $$D=\{0,1,2,3,4\}$$, não há entradas cada vez mais próximas de $$1$$: os cinco pontos não formam uma curva para estudar laterais ali. Já no domínio $$[0,4]$$ há entradas próximas de $$1$$ dos dois lados, como $$0,99$$ e $$1,01$$, e também outras ainda mais próximas. Numa borda como $$0$$ de $$[0,4]$$, não há entradas do domínio à esquerda: não declaramos uma lateral esquerda com base em pontos fora do domínio.

**Quando existem entradas permitidas arbitrariamente próximas dos dois lados**, o limite bilateral $$\lim_{x\to c}f(x)=L$$ existe se as duas laterais existem e chegam à **mesma altura $$L$$**. Se chegam a alturas diferentes, não há limite bilateral real. O valor $$f(c)$$ é outra pergunta: ele pode coincidir com a altura de chegada, ser diferente ou não estar definido.

{: .exemplo }
> Compare duas regras com domínio real em zero. A ReLU vale $$0$$ para $$z\leq0$$ e vale $$z$$ para $$z>0$$. À esquerda, saídas como ReLU$$(-0,01)=0$$ ficam em $$0$$; à direita, ReLU$$(0,01)=0,01$$ aproxima-se de $$0$$ quando a entrada chega a zero. Logo, as duas laterais são $$0$$, o limite bilateral é $$0$$ e, separadamente, ReLU$$(0)=0$$. Agora tome $$s(x)=0$$ para $$x<0$$ e $$s(x)=1$$ para $$x\geq0$$. Pela esquerda, as saídas chegam a $$0$$; pela direita, chegam a $$1$$. As laterais discordam: o limite bilateral **não existe**, embora $$s(0)=1$$. No desenho de $$s$$, use círculo vazio em $$(0,0)$$ e ponto cheio em $$(0,1)$$.

{: .atencao }
> Poucas linhas de uma tabela sugerem uma tendência, mas não garantem o que acontece em todas as entradas mais próximas. Confira a regra e o domínio de cada trecho. Um ponto cheio indica o valor no ponto, não substitui a comparação das alturas dos lados.

## 2. Retomada: entrada, saída e domínio

Uma função atribui uma saída a cada entrada permitida. No gráfico $$(x,f(x))$$, a entrada vai no eixo horizontal e a saída no vertical. A mesma expressão pode descrever funções com domínios diferentes: $$\hat y(x)=2x+10$$ para $$x\in\{0,1,2,3,4\}$$ produz cinco pontos; para $$x\in[0,4]$$, aceita também valores entre eles. Na loja ilustrativa, $$x$$ mede centenas de reais em anúncios, $$y$$ mede pedidos **observados** e $$\hat y$$ é uma **previsão**. Uma conta com entrada fora do domínio não acrescenta um ponto ao modelo.

Uma reta $$ax+b$$ muda a saída em $$a$$ unidades quando a entrada aumenta uma unidade; $$b$$ é a saída em zero **se zero é permitido**. A regra quadrática $$A(x-h)^2+k$$, com $$A\ne0$$, tem vértice $$(h,k)$$: $$h$$ é uma entrada, $$k$$ é a altura. Se o domínio não inclui $$h$$, esse ponto não pode ser declarado extremo atingido. Potências como $$2^0=1$$ e $$2^3=8$$ multiplicam a saída por $$2$$ a cada passo unitário; $$\log_2 8=3$$ pergunta qual expoente produz $$8$$. O logaritmo natural $$\ln u$$ só recebe $$u>0$$.

Em $$g(f(x))$$, calcule **primeiro $$f$$**, depois $$g$$. É necessário que $$x$$ pertença ao domínio de $$f$$ e que $$f(x)$$ pertença ao de $$g$$. Por exemplo, se $$f(x)=x-2$$ para todo real e $$g(u)=\ln u$$ para $$u>0$$, então $$g(f(x))=\ln(x-2)$$ aceita somente $$x>2$$. Trocar a ordem produz outra regra.

{: .exemplo }
> No dia ilustrativo $$(x,y)=(3,14)$$, compare modelos $$\hat y_a(x)=ax+10$$, com $$x\in\{0,1,2,3,4\}$$ e $$a\in[0,3]$$. O dia observado fica fixo: a previsão é $$3a+10$$ e o resíduo (previsão menos observado) é $$r(a)=3a-4$$. O erro quadrático deste dia é $$E(a)=(3a-4)^2$$. Para $$a=1$$, previsão $$13$$, resíduo $$-1$$ e erro $$1$$; para $$a=2$$, previsão $$16$$, resíduo $$2$$ e erro $$4$$. No gráfico $$(a,E(a))$$, **$$a$$ é a entrada**. O menor erro é $$0$$ quando $$a=4/3$$, pois aí $$3a-4=0$$; acertar esse dia não garante acertar outro registro.

## 3. Ativações e softmax: o que entra na regra?

As três ativações abaixo recebem **um escore real $$z$$**. ReLU$$(z)=\max(0,z)$$ devolve zero para entradas negativas e a própria entrada para positivas; sua saída está em $$[0,\infty)$$. A sigmoid $$\sigma(z)=1/(1+e^{-z})$$ devolve valores entre $$0$$ e $$1$$ (sem incluir as pontas), com $$\sigma(0)=1/2$$. A tanh também recebe um escore, devolve valores entre $$-1$$ e $$1$$ (sem incluir as pontas) e tem tanh$$(0)=0$$. Sigmoid e tanh se achatam perto dos extremos de suas faixas; ReLU não se achata à direita.

A **softmax** recebe um *vetor finito* de pelo menos dois escores reais, não um escore isolado. Ela calcula $$e^{z_i}$$ para cada posição e divide cada resultado pela **mesma soma** dessas exponenciais. Assim, todas as frações são positivas e somam $$1$$. Para o par $$(0,\ln 2)$$, usamos $$e^0=1$$ e $$e^{\ln 2}=2$$: o total é $$3$$ e a saída é $$(1/3,2/3)$$. Aplicar sigmoid separadamente aos dois escores daria $$(1/2,2/3)$$, que não soma $$1$$. Uma soma igual a $$1$$, por si só, não prova que o modelo acerta frequências observadas.

## Fixação — revisão formativa no caderno

Reserve cerca de 35 minutos; se necessário, termine depois. Mostre ao menos uma conta ou justificativa por item. Antes de falar em limite, verifique o domínio e compare separadamente as alturas de cada lado. Não use o valor no ponto como atalho. Todos os modelos e registros são ilustrativos.

1. Para $$p(x)=3x+2$$ com domínio $$D=\{0,1,2,3\}$$, liste os pares do gráfico e identifique eixos, variação por unidade e saída em zero. $$p(1,5)$$ é uma saída **deste modelo**? Se mudarmos o domínio para $$[0,3]$$, haverá entradas permitidas arbitrariamente próximas de $$1$$ por ambos os lados? Explique a diferença.
2. Uma regra $$Q(u)=(u-1)^2+2$$ tem domínio $$[0,3]$$. Indique o vértice, o menor valor atingido e $$Q(3)$$. Calcule também $$3^0$$, $$3^2$$ e $$\log_3 9$$. Se $$f(x)=x-1$$ para todo real e $$g(v)=\ln v$$ para $$v>0$$, escreva $$g(f(x))$$ e determine suas entradas permitidas.
3. Para um registro fixo $$(x,y)=(2,9)$$ e uma família de previsões $$\hat y_a(x)=ax+3$$, com $$x\in\{0,1,2,3\}$$ e $$a\in[0,4]$$, obtenha a previsão no registro, o resíduo previsão menos observado e o erro quadrático $$E(a)$$. Calcule $$E(2)$$ e $$E(3)$$; indique o que vai em cada eixo do gráfico $$(a,E(a))$$ e o parâmetro que zera o erro. Esse acerto vale automaticamente para outro registro?
4. Para as entradas $$z=-2$$, $$z=0$$ e $$z=2$$, calcule ReLU$$(z)$$; informe $$\sigma(0)$$ e tanh$$(0)$$. Diga quais regras recebem um escore e qual recebe um vetor. Calcule a softmax do par $$(0,0)$$ mostrando as duas exponenciais, o total e a soma das frações. Por que a conta não é a aplicação separada da sigmoid?
5. Seja $$t(x)=2$$ para $$x<0$$ e $$t(x)=2+x$$ para $$x\geq0$$, com domínio real. Usando entradas de cada lado, encontre $$\lim_{x\to0^-}t(x)$$, $$\lim_{x\to0^+}t(x)$$ e, se existir, o limite bilateral. Calcule $$t(0)$$ separadamente. As duas fórmulas dos trechos precisam ser iguais para existir o limite?
6. Compare duas situações em $$c=1$$: (a) $$h(x)=4$$ para $$x<1$$ e $$h(x)=5$$ para $$x\geq1$$, com domínio real; (b) $$k(x)=x+3$$ apenas para $$x\in\{0,1,2\}$$. Em (a), dê as duas laterais, o limite bilateral e $$h(1)$$, e marque no esboço os pontos vazio e cheio em $$x=1$$. Em (b), diga se o domínio oferece entradas arbitrariamente próximas de $$1$$ por cada lado e se é possível concluir as laterais a partir desses três pontos. Justifique sem inventar entradas para $$k$$.
