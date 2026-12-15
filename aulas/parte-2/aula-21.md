---
title: "Aula 21 — Derivar constantes, potências e somas"
parent: "Parte 2: Limites e derivadas"
grand_parent: Aulas
nav_order: 21
---

# Aula 21 — Derivar constantes, potências e somas
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-21.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Na aula anterior, as secantes de $$f(x)=x^{2}$$ perto de $$x=2$$ indicaram uma tangente de inclinação $$4$$. Como encontrar a inclinação em outras entradas sem refazer uma tabela inteira? Nesta aula, você vai usar três regras para construir a **função derivada** e interpretar seus valores. Faça as contas no papel; não é preciso programar.

## 1. Altura e inclinação respondem a perguntas diferentes

Para uma função $$f$$, o valor $$f(x)$$ é a **altura** do ponto do gráfico na entrada $$x$$. Já $$f'(x)$$ é a **inclinação da tangente** naquela entrada, quando a derivada existe. A função derivada associa uma inclinação a cada entrada em que ela está definida. No caso de $$f(x)=x^{2}$$, com domínio real, a regra é $$f'(x)=2x$$. Assim, $$f(2)=4$$ informa a altura do ponto $$(2,4)$$, enquanto $$f'(2)=2\cdot2=4$$ informa a inclinação naquele ponto. A coincidência dos números não torna altura e inclinação a mesma coisa.

Considere agora a reta horizontal $$g(x)=7$$. Ao mudar a entrada, a altura permanece $$7$$, logo a inclinação é zero. Isso vale para qualquer número fixo $$c$$:

$$
(c)'=0.
$$

A letra $$c$$ representa uma **constante**, não a entrada variável. Por exemplo, $$(7)'=0$$: somar $$7$$ a uma função muda as alturas, mas não acrescenta inclinação.

## 2. Potências

Para $$n$$ **inteiro maior ou igual a 1**, a regra da potência é:

$$
(x^{n})'=n x^{n-1}, \qquad n\geq1.
$$

Multiplique pelo expoente e diminua esse expoente em uma unidade: $$(x^{3})'=3x^{2}$$ e $$(x^{4})'=4x^{3}$$. Para $$n=1$$, $$(x)'=1x^{0}=1$$, também na entrada $$x=0$$. Se aparecer $$x^{0}=1$$, use a regra da **constante**: $$(x^{0})'=0$$. Não aplique aqui a regra da potência a expoentes negativos nem a expressões como $$2^{x}$$.

Compare $$x^{2}$$ e $$x^{2}+7$$ na mesma entrada: a segunda altura é sete unidades maior. Para juntar as contribuições das duas parcelas à inclinação, precisamos da regra a seguir.

### Linearidade: somas e multiplicadores

$$
(au+bv)'=au'+bv'.
$$

Se $$u$$ e $$v$$ são deriváveis e $$a$$ e $$b$$ são números fixos, a **linearidade** permite derivar uma soma termo a termo e manter seus multiplicadores. Uma subtração é uma soma com coeficiente negativo. Em polinômios, trate cada parcela separadamente; por exemplo, $$(-2x)'=-2(x)'=-2$$. Essas regras valem nas entradas interiores dos domínios em que as funções envolvidas são deriváveis.

{: .exemplo }
> Seja $$p(x)=3x^{2}-2x+5$$, com domínio $$\mathbb{R}$$. Derivamos cada parcela: $$(3x^{2})'=3(2x)=6x$$, $$(-2x)'=-2(1)=-2$$ e $$(5)'=0$$. Portanto, $$p'(x)=6x-2$$ para todo $$x$$ real. Na entrada $$1$$, $$p(1)=3-2+5=6$$ é a altura; $$p'(1)=6\cdot1-2=4$$ é a inclinação da tangente no ponto $$(1,6)$$.

## 3. O sinal da derivada em uma entrada

Uma inclinação positiva indica subida **local** quando a entrada aumenta; uma negativa indica descida local; uma inclinação zero corresponde a uma tangente horizontal. Para $$q(t)=-t^{2}+4t+1$$ no domínio real, a linearidade fornece $$q'(t)=-2t+4$$. Em $$t=1$$, a inclinação é $$q'(1)=2>0$$; em $$t=3$$, é $$q'(3)=-2<0$$; em $$t=2$$, é $$q'(2)=0$$. Esses valores descrevem as tangentes nessas entradas, não o comportamento do gráfico inteiro. Só saber que uma derivada vale zero **não prova**, por si só, um máximo ou mínimo.

{: .atencao }
> A letra da entrada pode mudar de nome. Em $$q(t)$$ derivamos em relação a $$t$$; em $$E(a)$$, em relação a $$a$$. O que importa é identificar qual quantidade varia e quais números permanecem fixos.

## 4. Um erro que depende de um parâmetro

Considere um dado ilustrativo mantido fixo e o erro $$E(a)=(a-2)^{2}$$, com **parâmetro** $$a\in[0,3]$$. A saída $$E(a)$$ é o valor do erro, não sua inclinação. Para usar somente as regras desta aula, expanda o quadrado antes de derivar:

$$
E(a)=(a-2)^{2}=a^{2}-4a+4.
$$

{: .exemplo }
> No **interior** do domínio, isto é, para $$0<a<3$$, derivamos termo a termo: $$E'(a)=2a-4$$. Na entrada $$a=1$$, o erro vale $$E(1)=(1-2)^{2}=1$$; a taxa local de variação é $$E'(1)=2-4=-2$$. Assim, perto de $$1$$, aumentar um pouco o parâmetro faz o erro cair localmente. Em $$a=2$$, $$E'(2)=0$$: a tangente é horizontal. Neste caso, o mínimo em $$2$$ também pode ser reconhecido porque um quadrado nunca é negativo e $$2\in[0,3]$$; não decorre apenas da inclinação zero.

Nas pontas $$a=0$$ e $$a=3$$, não há entradas permitidas próximas **dos dois lados**. Por isso, com a definição bilateral das aulas anteriores, não atribuímos derivada a essa função restrita nessas pontas. A expressão $$2a-4$$ descreve $$E'(a)$$ apenas para $$0<a<3$$; se estendêssemos o mesmo polinômio a todos os reais, a derivada da extensão valeria também em $$0$$ e $$3$$. Derivar diretamente o quadrado de um parêntese por uma regra nova fica para a Aula 23.

## Fixação — resolva no caderno

Reserve cerca de 25 minutos. Mostre as parcelas derivadas e, ao avaliar uma função, distinga **altura** de **inclinação**. Calculadora comum é opcional.

1. Para $$f(x)=6$$ e $$g(x)=x^{4}$$, ambas no domínio $$\mathbb{R}$$, encontre $$f'(x)$$, $$g'(x)$$, $$g(1)$$ e $$g'(1)$$. O que dizem os dois últimos números?
2. Para $$p(x)=3x^{2}-2x+5$$, no domínio $$\mathbb{R}$$, derive termo a termo e calcule $$p(0)$$, $$p'(0)$$, $$p(1)$$ e $$p'(1)$$. Identifique as alturas e as inclinações.
3. Para $$q(t)=-t^{2}+4t+1$$, no domínio $$\mathbb{R}$$, obtenha $$q'(t)$$ e as inclinações em $$t=1$$, $$t=2$$ e $$t=3$$. Qual tangente é horizontal? O que os sinais indicam localmente? O zero da derivada, sozinho, prova um máximo?
4. Considere o erro ilustrativo $$E(a)=(a-2)^{2}$$, com $$a\in[0,3]$$ e dado fixo. Expanda o quadrado, derive para $$0<a<3$$ e calcule $$E(1)$$, $$E'(1)$$ e $$E'(2)$$. Explique por que não chamamos o valor da fórmula em $$a=0$$ de derivada bilateral da função restrita.
5. Para $$s(x)=x^{2}+2x+3$$, no domínio $$\mathbb{R}$$, encontre $$s'(x)$$, $$s(1)$$ e $$s'(1)$$. Explique, em uma frase para cada número, o que representam os dois valores na entrada $$1$$.

{: .pratique }
> Ao conferir suas contas, procure constantes que deveriam contribuir com zero e sinais de menos que deveriam permanecer como coeficientes negativos. Nas funções com domínio fechado, peça derivada bilateral apenas no interior.
