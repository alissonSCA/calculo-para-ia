---
title: "Aula 24 — Derivada de funções de ativação"
parent: "Parte 2: Limites e derivadas"
grand_parent: Aulas
nav_order: 24
---

# Aula 24 — Derivada de funções de ativação
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-24.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Uma função de ativação recebe uma entrada e produz uma saída. Sua **derivada** responde a outra pergunta: quanto a saída muda *perto* de uma entrada escolhida? Chamaremos essa entrada de $$z$$. A altura $$f(z)$$ e a inclinação local $$f'(z)$$ podem ter valores diferentes. Nesta aula, vamos comparar essas duas informações na ReLU, na sigmoid e na tanh, sem precisar programar.

## 1. ReLU: trecho plano, trecho inclinado

A ReLU é $$R(z)=\max(0,z)$$, para qualquer número real $$z$$. Ela devolve $$0$$ quando $$z$$ é negativo ou zero e devolve $$z$$ quando $$z$$ é positivo. No lado negativo, o gráfico é horizontal; no positivo, acompanha a reta de inclinação $$1$$. Assim, **fora de zero**:

$$
R'(z)=0\quad\text{se }z<0;\qquad R'(z)=1\quad\text{se }z>0.
$$

Em $$z=0$$, a saída está definida: $$R(0)=0$$. Os dois trechos chegam à mesma altura, de modo que **a ReLU é contínua em zero**. Mas à esquerda a inclinação é $$0$$ e à direita é $$1$$: o gráfico tem uma esquina. Portanto, **$$R'(0)$$ não existe**. Ter uma saída e ser contínua não obriga uma função a ter derivada no ponto.

{: .exemplo }
> Em $$z=-2$$, $$R(-2)=0$$ e $$R'(-2)=0$$: perto de $$-2$$, a saída permanece igual a zero. Em $$z=3$$, $$R(3)=3$$ e $$R'(3)=1$$: uma pequena variação da entrada produz aproximadamente a mesma variação na saída. Em $$z=0$$, escrevemos $$R(0)=0$$, mas **não** escrevemos $$R'(0)=0$$.

## 2. Sigmoid: altura entre zero e um

A sigmoid, ou sigmoide, é definida para todo $$z$$ real por $$\sigma(z)=1/(1+e^{-z})$$. Sua saída está sempre **entre $$0$$ e $$1$$**, sem atingir esses extremos em uma entrada real finita. A derivada também existe em todo número real. Para calculá-la, usaremos diretamente a regra:

$$
\sigma'(z)=\sigma(z)[1-\sigma(z)].
$$

Primeiro encontramos a **saída** $$\sigma(z)$$; depois usamos essa saída para encontrar a **inclinação**. Em $$z=0$$, temos $$e^0=1$$, logo $$\sigma(0)=1/(1+1)=1/2$$ e $$\sigma'(0)=(1/2)(1-1/2)=1/4$$. O gráfico passa pela altura $$1/2$$ com inclinação $$1/4$$.

{: .exemplo }
> Calcule a saída e a inclinação da sigmoid em $$z=-\ln 2$$. Como $$-(-\ln 2)=\ln 2$$ e $$e^{\ln 2}=2$$, temos $$\sigma(-\ln 2)=1/(1+2)=1/3$$. Aplicando a regra, $$\sigma'(-\ln 2)=(1/3)(1-1/3)=2/9$$. A altura é $$1/3$$; a inclinação nesse ponto é $$2/9$$.

Quando $$z$$ vai para valores muito negativos, a saída da sigmoid fica próxima de $$0$$; quando vai para valores muito positivos, fica próxima de $$1$$. Em ambos os extremos, o produto $$\sigma(z)[1-\sigma(z)]$$ fica próximo de zero: a curva varia pouco localmente. Chamamos essas regiões de **saturação**. Para toda entrada real finita, porém, $$0<\sigma(z)<1$$, então $$\sigma'(z)>0$$: aproximação de zero não significa inclinação exatamente zero.

## 3. Tanh e comparação de inclinações

A função $$T(z)=\tanh(z)$$ tem saída entre $$-1$$ e $$1$$ para toda entrada real. Enunciamos sua regra de derivação sem demonstrá-la:

$$
T'(z)=1-[T(z)]^2.
$$

Como $$T(0)=0$$, temos $$T'(0)=1-0^2=1$$. Assim como na sigmoid, a tanh se aproxima dos limites de sua faixa de saída em entradas muito distantes de zero; sua inclinação fica próxima de zero nessas regiões, mas permanece positiva para cada entrada real finita. Na ReLU, por contraste, a inclinação é exatamente zero em todo o lado negativo e exatamente um em todo o lado positivo.

| Ativação em $$z=0$$ | Saída | Inclinação |
|---|---|---|
| ReLU | $$R(0)=0$$ | $$R'(0)$$ não existe |
| Sigmoid | $$\sigma(0)=1/2$$ | $$\sigma'(0)=1/4$$ |
| Tanh | $$T(0)=0$$ | $$T'(0)=1$$ |

{: .atencao }
> A ReLU e a tanh têm a mesma saída em zero, mas suas inclinações nesse ponto não coincidem: uma não existe e a outra vale $$1$$. Não troque o valor da função pelo valor da derivada.

## 4. Onde fica a esquina após uma composição?

Considere $$F(x)=R(2x-2)$$. A ReLU recebe agora a expressão $$2x-2$$, que zera em $$x=1$$. Se $$x<1$$, essa entrada é negativa: $$F(x)=0$$ e $$F'(x)=0$$. Se $$x>1$$, ela é positiva: $$F(x)=2x-2$$ e $$F'(x)=2$$. Em $$x=1$$, $$F(1)=R(0)=0$$ e os trechos se encontram, mas as inclinações laterais são $$0$$ e $$2$$. Portanto, **$$F'(1)$$ não existe**. Não se pode usar $$R'(0)$$ na regra da cadeia, pois essa derivada não existe.

{: .pratique }
> Para localizar a esquina de uma ReLU composta, encontre primeiro onde a *entrada da ReLU* é zero; depois observe os trechos de cada lado.

A softmax também aparece em aplicações de IA, mas recebe um **vetor** de entradas. Seu diferencial exige várias derivadas tomadas em conjunto e fica fora do escopo desta aula.

## Fixação — resolva no caderno

Mostre as contas e, quando solicitado, explique em palavras a diferença entre saída e inclinação. Calculadora comum é opcional.

1. Para $$R(z)=\max(0,z)$$, calcule $$R(z)$$ e $$R'(z)$$ em $$z=-3$$, $$z=0$$ e $$z=4$$. Diga separadamente se a função é contínua e se é derivável em zero; explique pelas inclinações de cada lado.
2. Use $$\sigma(z)=1/(1+e^{-z})$$ e $$\sigma'(z)=\sigma(z)[1-\sigma(z)]$$ para calcular $$\sigma(0)$$, $$\sigma'(0)$$, $$\sigma(-\ln 2)$$ e $$\sigma'(-\ln 2)$$. Identifique quais resultados são alturas e quais são inclinações.
3. Para $$T(z)=\tanh(z)$$, use $$T'(z)=1-[T(z)]^2$$, $$T(0)=0$$ e $$T(\ln 2)=3/5$$ para obter $$T'(0)$$ e $$T'(\ln 2)$$. Compare essas inclinações com as da ReLU em $$z=0$$ e $$z=\ln 2$$.
4. Esboce em papel o gráfico de $$R(z)$$ perto de zero. Marque $$(-2,0)$$, $$(0,0)$$ e $$(2,2)$$ e indique onde o gráfico é horizontal, onde sobe e onde tem uma esquina. Por que $$R(0)=0$$ não determina $$R'(0)$$?
5. Para $$F(x)=R(2x-2)$$, calcule $$F(0)$$, $$F(1)$$, $$F(2)$$, $$F'(0)$$ e $$F'(2)$$. Encontre onde a entrada da ReLU zera e explique o que ocorre com $$F'$$ nesse ponto.
6. A sigmoid e a tanh apresentam saturação para entradas muito distantes do centro. Explique, usando suas fórmulas de derivada e as faixas de saída, por que suas inclinações se aproximam de zero sem serem exatamente zero em nenhuma entrada real finita.
