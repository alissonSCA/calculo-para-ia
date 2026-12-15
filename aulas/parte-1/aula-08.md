---
title: "Aula 08 — Ativações: ReLU, sigmoide e tanh"
parent: "Parte 1: Funções e modelos"
grand_parent: Aulas
nav_order: 8
---

# Aula 08 — Ativações: ReLU, sigmoide e tanh
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-08.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Em um modelo de IA, uma função pode transformar um número antes da próxima etapa. Chamaremos a entrada de $$z$$, um número real sem unidade. Você vai calcular três **ativações**, comparar suas saídas e esboçar seus gráficos, sem programação nem derivadas.

## 1. ReLU: zero ou a própria entrada

A **ReLU** escolhe o maior entre zero e a entrada: ReLU$$(z)=\max(0,z)$$. Se $$z\leq0$$, devolve $$0$$; se $$z>0$$, devolve $$z$$. No encontro dos trechos, **ReLU(0) = 0**. Por exemplo, ReLU$$(-3)=0$$ e ReLU$$(4)=4$$.

O **domínio** (entradas permitidas) é $$\mathbb{R}$$, todos os reais. A **imagem** (saídas possíveis) é $$[0,\infty)$$: inclui zero e não tem teto. Marque $$(-3,0)$$, $$(0,0)$$ e $$(4,4)$$; à esquerda da origem, o gráfico segue o eixo horizontal; à direita, a reta de altura igual à entrada. Os trechos se encontram em $$(0,0)$$ sem salto, mas mudam de direção.

## 2. Sigmoide e tanh: saídas em faixas limitadas

Recorde: $$e\approx2,718$$, $$e^0=1$$, $$e^z>0$$ e $$e^{-z}=1/e^z$$. O número $$\ln 2$$ satisfaz $$e^{\ln 2}=2$$; assim, $$e^{-\ln 2}=1/2$$ e $$\ln 2\approx0,693$$.

A **sigmoide** é $$\sigma(z)=1/(1+e^{-z})$$, com domínio $$\mathbb{R}$$. Como $$e^{-z}>0$$, o denominador supera $$1$$: a imagem é **$$(0,1)$$**, sem incluir os extremos. No zero, $$\sigma(0)=1/(1+1)=1/2$$. O gráfico cresce entre as alturas zero e um.

{: .exemplo }
> Calcule $$\sigma(-\ln 2)$$ e $$\sigma(\ln 2)$$. Na primeira entrada, $$-z=\ln 2$$ e $$e^{-z}=2$$. Portanto, $$\sigma(-\ln 2)=1/(1+2)=1/3$$. Na segunda, $$e^{-z}=e^{-\ln 2}=1/2$$; logo, $$\sigma(\ln 2)=1/(1+1/2)=1/(3/2)=2/3$$. Assim, ao passar de $$-\ln 2$$ para zero e depois para $$\ln 2$$, as saídas são $$1/3$$, $$1/2$$ e $$2/3$$, nessa ordem.

A **tanh** (tangente hiperbólica) é $$\tanh(z)=(e^z-e^{-z})/(e^z+e^{-z})$$, com domínio $$\mathbb{R}$$. A diferença entre dois positivos tem módulo menor que sua soma: a imagem é **$$(-1,1)$$**, sem os extremos. A saída pode ser negativa; em zero, $$\tanh(0)=(1-1)/(1+1)=0$$.

{: .exemplo }
> Calcule a tanh para $$z=\ln 2$$ e $$z=-\ln 2$$. Para $$\ln 2$$, temos $$e^z=2$$ e $$e^{-z}=1/2$$: numerador $$2-1/2=3/2$$ e denominador $$2+1/2=5/2$$. Logo, $$\tanh(\ln 2)=(3/2)/(5/2)=3/5$$. Para $$-\ln 2$$, os termos se trocam: numerador $$1/2-2=-3/2$$, denominador $$1/2+2=5/2$$ e $$\tanh(-\ln 2)=(-3/2)/(5/2)=-3/5$$. O sinal da saída mudou junto com o da entrada.

## 3. Compare as mesmas entradas

Os valores abaixo vêm das fórmulas; não são observações de uma rede de IA. Em cada linha, mantenha a **mesma entrada** ao comparar as três colunas.

| Entrada $$z$$ | ReLU | Sigmoide $$\sigma$$ | Tanh |
|---|---:|---:|---:|
| $$-\ln 2$$ | $$0$$ | $$1/3$$ | $$-3/5$$ |
| $$0$$ | $$0$$ | $$1/2$$ | $$0$$ |
| $$\ln 2$$ | $$\ln 2$$ | $$2/3$$ | $$3/5$$ |

Para entradas muito positivas, a sigmoide se aproxima de $$1$$ e a tanh também se aproxima de $$1$$, mas nenhuma atinge esse valor com entrada real finita. Para entradas muito negativas, elas se aproximam de $$0$$ e $$-1$$, respectivamente, sem atingir esses extremos. Esse **achatamento perto das extremidades** chama-se *saturação*: mudanças grandes na entrada podem produzir mudanças pequenas na saída. A ReLU, ao contrário, cresce sem limite para entradas positivas; para todas as negativas, permanece em zero.

{: .atencao }
> Estar entre zero e um **não garante que uma saída seja uma probabilidade**. Por exemplo, $$\sigma(\ln 2)=2/3$$ é o valor de uma função. Para interpretá-lo como estimativa de probabilidade, precisaríamos especificar o evento e avaliar o modelo com dados. A conta, sozinha, não é uma observação do mundo.

## 4. Experimento no papel

Antes de conferir a tabela, **preveja**: qual função dá zero para toda entrada negativa? Qual dá saídas negativas? Qual fica sempre entre zero e um? Registre suas respostas no caderno.

Desenhe três planos pequenos, cada um com eixo horizontal $$z$$ e eixo vertical “saída”. Marque $$-0,693$$, $$0$$ e $$0,693$$ no horizontal e os pontos da tabela no plano correspondente. Esboce a ReLU horizontal à esquerda e inclinada à direita. Trace sigmoide e tanh como curvas crescentes que se achatam perto das extremidades de suas faixas; a tanh passa pela origem. Compare cada previsão com os pontos e anote uma observação para cada função. Três pontos ajudam a conferir alturas, mas não provam, sozinhos, a forma completa de uma curva.

Se tiver calculadora gráfica, você pode comparar os esboços com $$\max(0,x)$$, $$1/(1+e^{-x})$$ e $$(e^x-e^{-x})/(e^x+e^{-x})$$, usando $$x$$ no lugar de $$z$$. **Papel e tabela bastam** para toda a atividade.

## Fixação — resolva no caderno

Mostre substituições e explique com palavras as comparações. Calculadora comum ou gráfica é opcional; não é necessário escrever código.

1. Preencha uma tabela de ReLU para $$z=-3,0,1,4$$. Qual regra você usa no zero? Indique domínio, imagem e os dois trechos do gráfico. Há salto em zero?
2. Usando $$e^{\ln 2}=2$$ e $$e^{-\ln 2}=1/2$$, calcule $$\sigma(-\ln 2)$$, $$\sigma(0)$$, $$\sigma(\ln 2)$$ e os três valores correspondentes de tanh. Mostre as contas do numerador e do denominador da tanh.
3. Refaça os três esboços para $$z=-\ln 2,0,\ln 2$$. Registre uma previsão antes de desenhar e uma observação após conferir os pontos. Quais curvas se achatam perto de um limite superior? Qual delas continua crescendo sem teto?
4. Seja $$h(x)=(\ln 2)x$$ para $$x\in[-1,1]$$. Calcule $$h(-1)$$, $$h(0)$$ e $$h(1)$$; depois encontre ReLU$$(h(x))$$ e $$\sigma(h(x))$$ nessas entradas. Qual é o domínio das duas composições? Explique a ordem das contas.
5. Um modelo hipotético recebe $$z=\ln 2$$ e devolve $$\sigma(z)$$. Calcule a saída. Alguém afirma: “Esse número é, por si só, a probabilidade observada de um evento não especificado.” A conclusão procede? Para $$z=-\ln 2$$, qual das três ativações produz uma saída negativa?
