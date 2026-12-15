---
title: "Aula 22 — Derivadas de exponencial e logaritmo"
parent: "Parte 2: Limites e derivadas"
grand_parent: Aulas
nav_order: 22
---

# Aula 22 — Derivadas de exponencial e logaritmo
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-22.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Na aula anterior, usamos derivadas para medir a inclinação de uma curva e a taxa de variação de uma quantidade. Agora vamos descobrir as inclinações de duas curvas conhecidas: $$e^x$$ e $$\ln x$$. Você vai usar as regras diretamente, conferir o domínio antes de substituir valores e distinguir a altura de um ponto da inclinação da curva naquele ponto.

## 1. A exponencial: altura e inclinação

O número $$e$$ vale aproximadamente 2,718. A função $$f(x)=e^x$$ aceita **todo número real** e sua saída é sempre positiva. Sua derivada tem uma propriedade especial:

$$
(e^x)'=e^x,\qquad x\in\mathbb R.
$$

Isso diz que, em cada entrada, o valor da **inclinação** é numericamente igual à **altura** da curva. Em $$x=0$$, temos $$f(0)=e^0=1$$ e $$f'(0)=e^0=1$$. Em $$x=-1$$, tanto a altura quanto a inclinação valem $$e^{-1}=1/e$$. Como $$e^x>0$$ para todo real, a tangente sobe da esquerda para a direita em qualquer ponto da curva. A coincidência entre altura e inclinação é própria dessa exponencial; não vale para toda função.

Uma taxa pede atenção às unidades. Se $$Q(t)=5e^t$$ representa uma quantidade ilustrativa em unidades e $$t$$ é medido em horas, então $$Q(0)=5$$ **unidades**. Pela regra do múltiplo constante, $$Q'(t)=5e^t$$, e $$Q'(0)=5$$ **unidades por hora**. Mesmo com o mesmo número, uma resposta informa quanto há no instante, e a outra, quão rápido a quantidade varia nesse instante. O modelo é apenas um exemplo matemático.

{: .exemplo }
> Para $$Q(t)=5e^t$$, calcule a quantidade e a taxa em $$t=1$$. Primeiro, $$Q(1)=5e$$ unidades: essa é a altura. O fator $$5$$ permanece ao derivar, então $$Q'(t)=5e^t$$. Substituindo $$t=1$$, obtemos $$Q'(1)=5e$$ unidades por hora: essa é a taxa local. Os valores numéricos coincidem, mas os significados e as unidades são diferentes.

## 2. O logaritmo só começa à direita do zero

O logaritmo natural $$\ln x$$ é o expoente ao qual elevamos $$e$$ para obter $$x$$. Por exemplo, $$\ln 1=0$$ e $$\ln e=1$$. Como uma potência de $$e$$ nunca é zero nem negativa, o **domínio de $$\ln x$$ é $$x>0$$**. Somente nesse domínio vale a regra:

$$
(\ln x)'=1/x,\qquad x>0.
$$

Em $$x=1$$, a altura da curva é $$\ln 1=0$$, enquanto a inclinação é $$1/1=1$$. Em $$x=e$$, a altura é $$\ln e=1$$, mas a inclinação é $$1/e$$, menor que em $$1$$. Em $$x=1/2$$, a inclinação é $$1/(1/2)=2$$. Como $$1/x$$ é positivo para toda entrada permitida, a curva sobe; perto de zero, à direita, fica mais inclinada. Isso não cria um ponto em zero: $$\ln 0$$ não existe.

| Curva e entrada | Altura | Inclinação |
|---|---:|---:|
| $$e^x$$ em $$x=0$$ | $$1$$ | $$1$$ |
| $$e^x$$ em $$x=-1$$ | $$1/e$$ | $$1/e$$ |
| $$\ln x$$ em $$x=1$$ | $$0$$ | $$1$$ |
| $$\ln x$$ em $$x=e$$ | $$1$$ | $$1/e$$ |

{: .atencao }
> Antes de calcular uma derivada em um ponto, verifique se a **função original** existe ali. Substituir $$x=-1$$ em $$1/x$$ dá um número, mas esse número não é a inclinação de $$\ln x$$ em $$-1$$: não existe $$\ln(-1)$$ no domínio real.

## 3. Somar parcelas e manter fatores fixos

Derivamos uma soma parcela a parcela. Um número fixo que multiplica uma função continua multiplicando sua derivada; a derivada de uma constante isolada é zero. Por exemplo, a parcela $$2e^x$$ vira $$2e^x$$ e a parcela $$3\ln x$$ vira $$3/x$$. Se as duas aparecerem na mesma função, o domínio comum será $$x>0$$, por causa do logaritmo.

{: .exemplo }
> Considere $$p(x)=2e^x+3\ln x-4$$. Qual é sua altura e sua inclinação em $$x=1$$? O domínio é $$x>0$$, então $$1$$ é permitido. Derivando cada parcela, $$p'(x)=2e^x+3/x$$, para $$x>0$$; a constante $$-4$$ desaparece **da derivada**. A altura é $$p(1)=2e+3\ln 1-4=2e-4$$. A inclinação é $$p'(1)=2e+3>0$$: a tangente sobe em $$1$$. A constante ainda afeta a altura, embora não afete a inclinação.

Se a base for outro número, podemos usar, como regra fornecida, $$(a^x)'=(\ln a)a^x$$, com $$a>0$$, $$a\ne1$$ e $$x$$ real. Assim, $$(2^x)'=(\ln 2)2^x$$; não se deve copiar a regra especial de $$e^x$$ e esquecer o fator $$\ln 2$$. Para $$a>1$$, esse fator é positivo; para $$0<a<1$$, é negativo. Aqui trabalhamos com a variável sozinha no expoente; exponenciais com uma expressão dentro do expoente serão estudadas na Aula 23.

## Fixação — resolva no caderno

Reserve cerca de 25 minutos. Indique os domínios quando houver logaritmo e distinga valores da função de valores da derivada. Calculadora comum é opcional; mantenha respostas com $$e$$ e $$\ln 2$$ quando aparecerem.

1. Seja $$f(x)=e^x$$. Encontre $$f'(x)$$ e calcule $$f(-1)$$, $$f'(-1)$$, $$f(0)$$ e $$f'(0)$$. Em cada par, identifique altura e inclinação; o gráfico sobe ou desce nesses pontos?
2. Seja $$g(x)=\ln x$$. Informe o domínio e a derivada. Calcule $$g(1)$$, $$g'(1)$$, $$g(e)$$ e $$g'(e)$$. Compare as inclinações em $$1$$ e em $$e$$ sem usar aproximações decimais.
3. Para $$r(x)=e^x+2\ln x+7$$, determine o domínio e $$r'(x)$$. Calcule $$r(1)$$ e $$r'(1)$$; explique o papel da constante $$7$$ em cada resultado.
4. Considere $$h(x)=e^x-2\ln x+5$$. Para cada entrada $$-1$$, $$0$$ e $$1$$, diga se $$h$$ e sua derivada estão definidas. Derive $$h$$ no domínio permitido e calcule a inclinação em $$1$$. Por que uma substituição formal em sua expressão derivada não fornece a inclinação em $$-1$$?
5. No modelo $$N(t)=3e^t$$, $$N$$ é medido em unidades e $$t$$ em horas. Calcule $$N(0)$$ e $$N'(0)$$, escreva as unidades e explique a diferença entre quantidade e taxa. Depois, use a regra fornecida para encontrar $$(2^x)'$$ e sua inclinação em $$x=0$$.
