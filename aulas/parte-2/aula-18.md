---
title: "Aula 18 — Síntese de limites e taxa média de variação"
parent: "Parte 2: Limites e derivadas"
grand_parent: Aulas
nav_order: 18
---

# Aula 18 — Síntese de limites e taxa média de variação
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-18.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Na primeira metade, vamos reunir as perguntas que um gráfico responde sobre limites, continuidade e assíntotas. Na segunda, escolheremos **duas entradas** para medir quanto a saída mudou entre elas. Faça os esboços no caderno, com eixos identificados; calculadora comum é opcional.

## 1. Ponto, chegada e continuidade

O **valor no ponto** $$f(c)$$ é a saída atribuída à entrada $$c$$, se ela pertence ao domínio. O **limite em $$c$$** descreve a altura de chegada quando usamos entradas permitidas cada vez mais próximas de $$c$$, mas diferentes de $$c$$. No desenho, um ponto cheio pode indicar o valor; um círculo vazio pode marcar uma altura à qual o traço chega sem assumi-la naquele ponto.

Considere $$u(x)=x+1$$ para $$x\ne1$$, mas $$u(1)=7$$, com domínio $$\mathbb R$$. Perto de $$1$$, os dois lados do traço chegam à altura $$2$$, embora o ponto cheio seja $$(1,7)$$; há um círculo vazio em $$(1,2)$$. Assim, o limite bilateral é $$2$$ e o valor $$u(1)$$ é $$7$$. Para haver **continuidade** num ponto com aproximação pelos dois lados, precisamos de valor definido, limite bilateral real e finito (laterais iguais) e igualdade entre esse limite e o valor. Aqui a última condição falha.

Uma troca de fórmula não indica, por si só, um salto. Para $$s(x)=0$$ se $$x<0$$ e $$s(x)=1$$ se $$x\geq0$$, a chegada pela esquerda é $$0$$ e pela direita é $$1$$: não há limite bilateral real em zero. Já para $$R(x)=0$$ se $$x\leq0$$ e $$R(x)=x$$ se $$x>0$$, as duas chegadas e $$R(0)$$ valem $$0$$; a função é contínua em zero. Em uma borda do domínio, como $$0$$ em $$[0,2]$$, compare o valor com a chegada pelo **lado disponível**: não existe lado esquerdo nesse domínio.

## 2. Perto de um número ou longe no eixo

Para $$v(x)=1/x$$, com domínio $$\mathbb R\setminus\{0\}$$, as saídas crescem sem limite positivo ao chegar a zero pela direita e diminuem sem limite negativo ao chegar pela esquerda. A reta $$x=0$$ é uma **assíntota vertical**: pelo menos de um lado, as alturas se afastam sem limite quando a entrada se aproxima de um número. Não existe limite bilateral real e finito em zero.

Quando $$x$$ se afasta para a direita ou para a esquerda sem limite, $$1/x$$ se aproxima de $$0$$. A reta $$y=0$$ é uma **assíntota horizontal** nos dois sentidos. A vertical fala de entradas **perto** de um número; a horizontal, de entradas **muito distantes**. Uma assíntota horizontal não impede que o gráfico a cruze em algum lugar.

{: .pratique }
> Antes de decidir se há continuidade, anote domínio, valor no ponto e chegadas pelos lados disponíveis. Para assíntotas, diga se a entrada se aproxima de um número ou se se afasta sem limite.

## 3. Duas entradas e uma taxa média

Agora escolhemos duas entradas $$x_1$$ e $$x_2$$ do domínio, com $$x_1\ne x_2$$. Chamamos $$\Delta x=x_2-x_1$$ de variação da entrada e $$\Delta y=f(x_2)-f(x_1)$$ de variação da saída. A **taxa média de variação** é

$$
\frac{\Delta y}{\Delta x}=\frac{f(x_2)-f(x_1)}{x_2-x_1},\qquad x_1\ne x_2.
$$

Subtraia **na mesma ordem** no numerador e no denominador. Se as entradas forem iguais, o denominador será zero e o quociente não estará definido. No gráfico, marque $$(x_1,f(x_1))$$ e $$(x_2,f(x_2))$$ e trace a **reta secante** que passa pelos dois pontos. Sua inclinação é a taxa média: subida vertical dividida pelo deslocamento horizontal. A unidade é a da saída **por** unidade da entrada. Com $$x_2>x_1$$, taxa positiva indica saída maior no segundo extremo; negativa, saída menor. O sinal descreve o intervalo escolhido, não todos os intervalos da função.

{: .exemplo }
> Uma distância acumulada ilustrativa $$D(t)$$, em quilômetros, tem $$t$$ em horas no intervalo $$[0,3]$$ e registros $$D(0)=0$$, $$D(1)=6$$, $$D(2)=10$$ e $$D(3)=15$$. De $$t=1$$ a $$t=3$$, temos $$\Delta t=3-1=2$$ h e $$\Delta D=15-6=9$$ km. A taxa média é $$9/2=4{,}5$$ km/h, positiva. Em eixos $$t$$ (h) e $$D$$ (km), a secante liga $$(1,6)$$ a $$(3,15)$$: sobe $$9$$ km para um avanço de $$2$$ h. Os registros não informam como a distância mudou entre esses horários nem a velocidade em um instante.

## 4. O sinal depende dos extremos

Retomemos a loja ilustrativa. Em um dia **fixo**, o gasto observado foi $$x=3$$ centenas de reais e houve $$y=14$$ pedidos. A previsão do modelo é $$\hat y_a(3)=3a+10$$ pedidos, com $$a\in[0,3]$$ medido em pedidos previstos por centena de reais. O erro quadrático desse dia é $$E(a)=(3a-4)^2$$, medido em pedidos². Variar $$a$$ não muda o dia observado.

{: .exemplo }
> Entre $$a_1=1$$ e $$a_2=2$$, $$E(1)=(3-4)^2=1$$ e $$E(2)=(6-4)^2=4$$. Logo, $$\Delta E=4-1=3$$, $$\Delta a=2-1=1$$ e a taxa média é $$3$$ pedidos² por unidade de $$a$$ (pedidos² por pedido previsto por centena de reais). Ela é positiva **nesse intervalo**. Já entre $$0$$ e $$1$$, $$E(0)=16$$ e $$E(1)=1$$: a taxa é $$(1-16)/(1-0)=-15$$ na mesma unidade, negativa. As duas secantes têm inclinações diferentes; nenhum dos sinais vale automaticamente para todos os outros pares.

{: .atencao }
> A taxa média usa dois extremos distintos e descreve o intervalo inteiro. A pergunta sobre taxa **em um instante** fica para a Aula 19.

## Fixação — resolva no caderno

Reserve cerca de 30 minutos para os cinco itens. Mostre suas contas e rotule eixos e unidades quando fizer desenhos. Os modelos e dados são ilustrativos.

1. Seja $$h(x)=x+2$$ se $$x\ne0$$ e $$h(0)=5$$, com domínio $$\mathbb R$$. Desenhe círculo vazio e ponto cheio; indique as duas alturas de chegada, o limite bilateral e o valor no ponto. Há continuidade em zero? Que valor somente em zero a tornaria contínua?
2. Para $$j(x)=-1$$ se $$x<0$$ e $$j(x)=x+2$$ se $$x\geq0$$, com domínio $$\mathbb R$$, esboce os trechos perto de zero. Compare $$j(0)$$ e as chegadas pela esquerda e direita. Há limite bilateral real e continuidade? Mudar apenas $$j(0)$$ eliminaria a diferença entre os lados?
3. Para $$q(x)=1+1/x$$, com $$x\ne0$$, calcule $$q(-10)$$, $$q(-0{,}1)$$, $$q(0{,}1)$$ e $$q(10)$$. Esboce os dois ramos e indique as assíntotas vertical e horizontal. Descreva as chegadas a zero pelos dois lados e o comportamento quando a entrada se afasta sem limite em cada direção.
4. Use apenas os registros $$D(0)=0$$, $$D(1)=6$$, $$D(2)=10$$ e $$D(3)=15$$, com $$t$$ em horas e $$D$$ em quilômetros. Calcule $$\Delta t$$, $$\Delta D$$ e a taxa média nos intervalos de $$1$$ a $$2$$ e de $$1$$ a $$3$$ horas. Diga o sinal e a unidade; desenhe a secante entre $$(1,6)$$ e $$(3,15)$$. Os registros revelam a velocidade exatamente em $$t=2$$?
5. Na mesma loja, use $$E(a)=(3a-4)^2$$, $$a\in[0,3]$$. Calcule $$E(0)$$, $$E(1)$$, $$E(2)$$ e $$E(3)$$ e a taxa média nos intervalos $$[0,1]$$, $$[1,2]$$ e $$[2,3]$$. Indique sinal e unidade em cada intervalo, compare as inclinações das duas primeiras secantes e explique por que o par $$a_1=a_2=2$$ não dá uma taxa média.
