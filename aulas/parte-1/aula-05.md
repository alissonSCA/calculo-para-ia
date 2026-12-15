---
title: "Aula 05 — Funções exponenciais e crescimento"
parent: "Parte 1: Funções e modelos"
grand_parent: Aulas
nav_order: 5
---

# Aula 05 — Funções exponenciais e crescimento
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-05.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Na Aula 02, uma regra linear acrescentava a mesma quantidade a cada passo. Agora vamos observar uma regra que **multiplica pelo mesmo fator** a cada passo. Tabelas, domínios e pontos no plano, já trabalhados nas aulas anteriores, ajudam a distinguir essas duas situações. Lápis e papel quadriculado bastam para acompanhar a aula.

## 1. Dobrar a cada rodada

Imagine uma distribuição **hipotética** de cópias de uma mensagem: há uma cópia no início e, em cada uma das três rodadas seguintes, cada cópia dá origem a duas. Chamando de $$n$$ o número de rodadas completas, definimos o modelo

$$
C(n)=2^n,\qquad n\in\{0,1,2,3\}.
$$

Em $$2^n$$, o **2 é a base** (o fator repetido) e $$n$$ é o **expoente**. Lemos $$2^3$$ como “dois elevado a três”: $$2^3=2\cdot2\cdot2=8$$, e não $$2\cdot3=6$$. Antes de qualquer rodada, $$2^0=1$$: o total inicial é uma cópia.

| Rodada $$n$$ | $$0$$ | $$1$$ | $$2$$ | $$3$$ |
|---|---|---|---|---|
| Cópias $$C(n)$$ | $$1$$ | $$2$$ | $$4$$ | $$8$$ |
| Aumento desde a rodada anterior | — | $$1$$ | $$2$$ | $$4$$ |

De uma rodada para a próxima, o **fator** é sempre 2: $$1\cdot2=2$$, $$2\cdot2=4$$, $$4\cdot2=8$$. Já os **aumentos por soma** são 1, 2 e 4. Fator constante não significa aumento aditivo constante.

{: .exemplo }
> Quantas cópias o modelo indica após três rodadas? Substituímos $$n=3$$: $$C(3)=2^3=2\cdot2\cdot2=8$$. De $$n=2$$ a $$n=3$$, o total passa de $$C(2)=4$$ a $$C(3)=8$$: multiplicamos por 2, mas acrescentamos $$8-4=4$$ cópias. No plano, o modelo tem exatamente os pontos $$(0,1)$$, $$(1,2)$$, $$(2,4)$$ e $$(3,8)$$.

Desenhe esses pontos com **rodadas** no eixo horizontal e **cópias** no vertical, indicando a escala. Como o domínio é $$\{0,1,2,3\}$$, o gráfico *deste modelo* só contém quatro pontos isolados. Ligar os pontos sugeriria entradas como meia rodada, que não foram definidas aqui. Os valores são ilustrativos; a regra não afirma que a duplicação continuará depois da terceira rodada.

## 2. Voltar no expoente; mudar o domínio

Se avançar uma unidade no expoente multiplica por 2, **recuar uma unidade divide por 2**. A partir de $$2^0=1$$, obtemos $$2^{-1}=1/2$$ e $$2^{-2}=1/4$$. Para um inteiro positivo $$m$$,

$$
2^{-m}=\frac{1}{2^m}.
$$

O sinal de menos no expoente indica o inverso, não uma saída negativa: $$2^{-2}=1/4$$, e não $$-4$$. Com base positiva $$a$$, também temos $$a^0=1$$ e $$a^{-m}=1/a^m$$.

Agora considere **outra função**, $$f(x)=2^x$$, definida para todo número real $$x$$; escrevemos domínio $$\mathbb{R}$$. Sua expressão é a mesma do modelo de rodadas, mas seu domínio é diferente. Nela podemos usar $$x=-2$$, $$x=1/2$$ e outros números reais. Para alguns inteiros:

| Entrada $$x$$ | $$-2$$ | $$-1$$ | $$0$$ | $$1$$ | $$2$$ |
|---|---|---|---|---|---|
| Saída $$f(x)=2^x$$ | $$1/4$$ | $$1/2$$ | $$1$$ | $$2$$ | $$4$$ |

No papel, marque esses pares com $$x$$ no eixo horizontal e $$f(x)$$ no vertical. Como **esta** função tem domínio real, seu gráfico é uma curva contínua crescente que passa pelos pontos; todas as alturas são positivas. O valor $$f(-1)=1/2$$ pertence à função real, mas uma “rodada $$-1$$” não pertence ao modelo $$C$$.

{: .atencao }
> Poder calcular $$2^x$$ para outro número não amplia automaticamente o domínio de um modelo. Antes de traçar um gráfico, confira quais entradas a situação permite.

## 3. A base muda o sentido do gráfico

Uma **função exponencial** tem a forma $$g(x)=a^x$$, com domínio real e base $$a>0$$, $$a\ne1$$. A saída é positiva, $$g(0)=1$$ e, ao avançar uma unidade na entrada, a saída é multiplicada por $$a$$: $$g(x+1)=a\cdot g(x)$$.

- Se $$a>1$$, a função **cresce** da esquerda para a direita; $$2^x$$ é um exemplo.
- Se $$0<a<1$$, a função **decresce** da esquerda para a direita; $$(1/2)^x$$ é um exemplo.

{: .exemplo }
> Para $$h(x)=(1/2)^x$$ em $$\mathbb{R}$$, calcule de $$x=-1$$ a $$x=2$$. Temos $$h(-1)=1/(1/2)=2$$, $$h(0)=1$$, $$h(1)=1/2$$ e $$h(2)=(1/2)\cdot(1/2)=1/4$$. Assim, as alturas $$2$$, $$1$$, $$1/2$$, $$1/4$$ diminuem quando caminhamos para a direita. Marque $$(-1,2)$$, $$(0,1)$$, $$(1,1/2)$$ e $$(2,1/4)$$; por ser uma função real, desenhe uma curva decrescente passando por eles.

A base 1 produziria $$1^x=1$$, constante, e por isso foi excluída dos dois casos. A base zero não permite a regra de expoentes negativos ($$0^{-1}$$ exigiria divisão por zero). Bases negativas não fazem parte da definição de $$a^x$$ para todo $$x$$ real adotada aqui.

## 4. Soma fixa ou fator fixo?

Compare dois modelos ilustrativos, definidos **somente** nos dias $$t\in\{0,1,2,3\}$$: $$L(t)=10+5t$$ e $$M(t)=10\cdot2^t$$. Ambos começam em 10 unidades.

| Dia $$t$$ | $$0$$ | $$1$$ | $$2$$ | $$3$$ |
|---|---|---|---|---|
| $$L(t)=10+5t$$ | $$10$$ | $$15$$ | $$20$$ | $$25$$ |
| $$M(t)=10\cdot2^t$$ | $$10$$ | $$20$$ | $$40$$ | $$80$$ |

Em $$L$$, somamos 5 unidades a cada dia. Em $$M$$, multiplicamos por 2 a cada dia, e os aumentos são 10, 20 e 40. Por exemplo, $$M(2)=10\cdot2^2=10\cdot4=40$$: o 10 multiplica a potência. Esses modelos não descrevem dados observados nem fazem previsões além dos quatro dias escolhidos.

Na próxima aula, vamos inverter a pergunta: conhecida uma saída exponencial, **qual expoente a produziu?** Essa pergunta nos levará ao logaritmo.

## Fixação — resolva no caderno

Mostre as contas; nos esboços, nomeie os eixos, marque a escala e respeite o domínio. Calculadora comum é opcional. Os contextos são hipotéticos.

1. Para $$f(x)=2^x$$ em $$\mathbb{R}$$, monte uma tabela para $$x=-2,-1,0,1,3$$. Explique por que $$2^{-2}$$ não é $$-4$$ e diga se $$x=-2$$ é permitido.
2. Um modelo começa com 3 lotes de uma mensagem e duplica os lotes a cada rodada completa: $$B(n)=3\cdot2^n$$, com $$n\in\{0,1,2,3\}$$. Faça a tabela, marque os pontos em eixos com escala e explique se uma curva contínua representa o gráfico *desse modelo*. Qual é o fator por rodada? Quanto se acrescenta da rodada 2 à 3? O modelo garante duplicação para sempre?
3. Para $$t\in\{0,1,2,3\}$$, compare $$L(t)=10+5t$$ e $$M(t)=10\cdot2^t$$. Refaça as duas linhas da tabela, calcule os três aumentos sucessivos de cada modelo e identifique qual mantém uma soma fixa e qual mantém um fator fixo. Calcule $$M(2)$$ por substituição.
4. Para $$h(x)=(1/2)^x$$ em $$\mathbb{R}$$, calcule $$h(-1)$$, $$h(0)$$, $$h(1)$$ e $$h(2)$$. Esboce a curva real com eixos e escala. Ela cresce ou decresce? Compare $$h(1)$$ com $$f(1)=2^1$$.
5. Entre as bases $$3$$, $$1/3$$, $$1$$, $$0$$ e $$-2$$, quais satisfazem $$a>0$$ e $$a\ne1$$ para $$a^x$$ em todo $$\mathbb{R}$$? Para cada base aceita, indique o sentido do gráfico e o valor em $$x=0$$. Explique o problema em tentar calcular $$0^{-1}$$.
