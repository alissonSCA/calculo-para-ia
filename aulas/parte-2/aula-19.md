---
title: "Aula 19 — Derivada: inclinação e taxa instantânea"
parent: "Parte 2: Limites e derivadas"
grand_parent: Aulas
nav_order: 19
---

# Aula 19 — Derivada: inclinação e taxa instantânea
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-19.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Na aula anterior, a taxa média comparou duas entradas diferentes. Agora vamos manter uma entrada fixa e aproximar a outra dela. Assim, podemos perguntar pela inclinação **em um ponto** e pela taxa de variação **em um instante**. Faça as contas no papel; não é necessário programar.

## 1. De duas entradas à derivada em uma entrada

Escolha uma entrada $$c$$ no **interior do domínio** de $$f$$: há entradas permitidas próximas de $$c$$ tanto à esquerda quanto à direita. O primeiro ponto do gráfico é $$(c,f(c))$$; o segundo é $$(c+h,f(c+h))$$. O número $$h$$ mede quanto a entrada mudou. A inclinação da reta que passa pelos dois pontos, chamada **secante**, é

$$
Q(h)=\frac{f(c+h)-f(c)}{h},\qquad h\ne0.
$$

Só usamos $$h$$ para o qual $$c+h$$ pertence ao domínio. Se $$h=0$$, o denominador é zero: **não existe $$Q(0)$$**. Aproximamos $$h$$ de zero sem colocá-lo na fração. Quando os quocientes para $$h<0$$ e para $$h>0$$ se aproximam do **mesmo número finito**, esse número é a derivada de $$f$$ em $$c$$:

$$
f'(c)=\lim_{h\to0}\frac{f(c+h)-f(c)}{h}.
$$

Lemos $$f'(c)$$ como “derivada de $$f$$ em $$c$$”. No desenho, ela é a inclinação da **tangente** ao gráfico nesse ponto: as inclinações das secantes se aproximam dessa inclinação. Uma pequena tabela pode sugerir o valor, mas alguns quocientes isolados não garantem o limite; precisamos considerar a tendência nos dois lados.

## 2. Uma curva e uma reta

{: .exemplo }
> Para $$f(x)=x^2$$, com domínio $$\mathbb{R}$$, calcule $$f'(2)$$ pela definição. Temos $$f(2)=4$$. Se $$h\ne0$$, então $$f(2+h)=(2+h)^2=4+4h+h^2$$. Subtraindo $$f(2)$$ e dividindo por $$h$$, obtemos $$[(2+h)^2-4]/h=(4h+h^2)/h=4+h$$. O cancelamento vale porque $$h\ne0$$. Se $$h$$ se aproxima de zero pela esquerda, $$4+h$$ se aproxima de $$4$$; pela direita, também. Logo, **$$f'(2)=4$$**. O ponto $$(2,4)$$ tem altura $$4$$ e tangente de inclinação $$4$$: são duas informações diferentes, apesar da coincidência dos números.

Para conferir alguns sinais, $$h=-0{,}1$$ dá o quociente $$3{,}9$$ e $$h=0{,}1$$ dá $$4{,}1$$. Marque $$(2,4)$$ e dois pontos vizinhos da parábola no caderno; trace as secantes. Ao aproximar o segundo ponto, suas inclinações se aproximam de $$4$$. A expressão $$4+h$$, válida para **todos os $$h\ne0$$ permitidos**, justifica essa tendência; a conta não substitui $$h$$ por zero na fração original.

{: .exemplo }
> Considere $$g(x)=2x+10$$ no domínio **contínuo** $$[0,4]$$ e o ponto interior $$c=2$$. Como $$g(2)=14$$ e $$g(2+h)=14+2h$$, para $$h\ne0$$ com $$2+h\in[0,4]$$ temos $$[g(2+h)-g(2)]/h=[(14+2h)-14]/h=2$$. Dos dois lados a inclinação é $$2$$; portanto **$$g'(2)=2$$**. Todas as secantes nessa reta já têm a mesma inclinação.

Se $$x$$ mede centenas de reais gastos em anúncios e $$g(x)$$ mede pedidos previstos, a unidade de $$g'(2)$$ é **pedidos previstos por centena de reais de gasto**. Isso descreve a taxa do modelo, não pedidos observados. Se a *mesma expressão* $$2x+10$$ definir uma função apenas no domínio $$\{0,1,2,3,4\}$$, não há entradas distintas de $$2$$ arbitrariamente próximas dele. Nesse domínio discreto, a derivada em $$2$$ **não é definida pelo critério de limite bilateral adotado aqui**. A expressão algébrica sozinha não muda o domínio.

{: .atencao }
> Em um ponto interior, para existir derivada, precisamos de quocientes de ambos os lados tendendo ao mesmo número finito. Valor da função, continuidade e derivada respondem a perguntas diferentes.

## 3. Altura, taxa e uma esquina

Imagine o modelo ilustrativo $$D(t)=t^2$$ para a distância acumulada $$D$$, em quilômetros, no tempo $$t\in[0,3]$$, em horas. Em $$t=2$$, a **altura** no gráfico é $$D(2)=4$$ km. Entre $$2$$ e $$2+h$$ horas, a taxa média é $$[(2+h)^2-4]/h=4+h$$ km/h para $$h\ne0$$ permitido. As taxas médias tendem a $$4$$ km/h dos dois lados, então $$D'(2)=4$$ km/h é a **taxa instantânea** do modelo às $$2$$ horas. Os números coincidem neste caso, mas $$4$$ km é distância e $$4$$ km/h é taxa. Conhecer apenas distâncias em horários separados, sem a regra entre eles, não determina a taxa instantânea.

Continuidade não basta para haver derivada. Considere a função ReLU: $$R(x)=0$$ se $$x\leq0$$ e $$R(x)=x$$ se $$x>0$$. Os dois trechos chegam à mesma altura $$R(0)=0$$, portanto $$R$$ é contínua em zero. Mas o quociente $$[R(h)-R(0)]/h$$ vale $$0$$ quando $$h<0$$ e $$1$$ quando $$h>0$$. Como as inclinações laterais são diferentes, **$$R'(0)$$ não existe**. Desenhe os dois trechos: eles se encontram, mas formam uma esquina.

## Fixação — resolva no caderno

Reserve cerca de 30 minutos. Em cada cálculo de derivada, indique o domínio, use $$h\ne0$$ e compare as tendências dos dois lados. Calculadora comum é opcional.

1. Para $$f(x)=x^2$$ em $$\mathbb{R}$$, calcule $$[f(2+h)-f(2)]/h$$ para $$h=-1$$, $$-0{,}1$$, $$0{,}1$$ e $$1$$. Simplifique o quociente para qualquer $$h\ne0$$ e obtenha $$f'(2)$$. Por que $$h=0$$ não entra na fração?
2. Para $$g(x)=2x+10$$ em $$[0,4]$$, calcule $$g'(2)$$ pela definição e interprete sua unidade se a entrada mede centenas de reais e a saída, pedidos previstos. O que muda se o domínio for somente $$\{0,1,2,3,4\}$$?
3. No modelo ilustrativo $$D(t)=t^2$$ km, com $$t\in[0,3]$$ horas, calcule a taxa média entre $$2$$ e $$2{,}1$$ horas. Depois encontre $$D'(2)$$ pela aproximação bilateral e compare sua unidade com a de $$D(2)$$.
4. Para $$R(x)=0$$ se $$x\leq0$$ e $$R(x)=x$$ se $$x>0$$, encontre os quocientes $$[R(h)-R(0)]/h$$ para $$h<0$$ e $$h>0$$. Explique por que $$R$$ é contínua em zero, mas não derivável ali.
5. Para $$p(x)=x^2$$ em $$\mathbb{R}$$ e $$c=1$$, obtenha $$[p(1+h)-p(1)]/h$$ para $$h\ne0$$. Qual é a inclinação da tangente em $$(1,1)$$? Duas taxas médias próximas, sem conhecer a regra de $$p$$ entre elas, garantiriam essa conclusão?
