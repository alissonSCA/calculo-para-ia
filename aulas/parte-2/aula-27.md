---
title: "Aula 27 — Guia de estudo: limites e derivadas"
parent: "Parte 2: Limites e derivadas"
grand_parent: Aulas
nav_order: 27
---

# Aula 27 — Guia de estudo: limites e derivadas
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-27.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Esta aula é um momento de avaliação individual. Use este guia para **estudar antes da prova**: ele reúne perguntas que ajudam a escolher a conta certa, dois exemplos resolvidos e cinco exercícios novos para praticar no caderno. Os modelos numéricos aqui são ilustrativos; não representam medições reais.

## 1. Primeiro, identifique a pergunta

**Valor** $$f(c)$$ é a saída na entrada $$c$$. **Limite** é a saída à qual a função se aproxima quando a entrada chega perto de $$c$$; o valor no próprio ponto pode ser diferente. Se houver entradas permitidas dos dois lados, compare as aproximações pela esquerda e pela direita. O limite bilateral real existe quando as duas chegam ao mesmo número real. Para haver **continuidade** em $$c$$, além disso, $$f(c)$$ precisa estar definido e ser igual a esse limite. Na borda de um domínio, use o lado que pertence ao domínio.

Uma assíntota **vertical** $$x=c$$ descreve saídas que crescem ou diminuem sem limite quando a entrada se aproxima de $$c$$ por ao menos um lado permitido. Uma assíntota **horizontal** $$y=L$$ descreve a saída se aproximando de $$L$$ quando a entrada vai para muito longe, para a direita ou para a esquerda. Perto de um número e longe de todos os números são perguntas diferentes.

{: .exemplo }
> Defina $$g(x)=x+5$$ se $$x<-2$$, $$g(-2)=7$$ e $$g(x)=1-x$$ se $$x>-2$$. Pela esquerda, $$x+5$$ se aproxima de $$3$$; pela direita, $$1-x$$ também se aproxima de $$3$$. Assim, o limite em $$-2$$ é $$3$$, mas $$g(-2)=7$$: a função **não** é contínua ali. Se trocássemos somente o valor no ponto por $$3$$, ela se tornaria contínua. Não usamos $$7$$ para calcular as aproximações laterais.

{: .atencao }
> Se as laterais chegarem a números diferentes, mudar somente o valor da função no ponto não conserta a continuidade. E uma saída que cresce sem limite não é um limite real finito.

## 2. Taxa média e taxa em um instante

Entre duas entradas distintas $$x_1$$ e $$x_2$$, a **taxa média** é $$[f(x_2)-f(x_1)]/(x_2-x_1)$$. Mantenha a mesma ordem das entradas em cima e embaixo. A **derivada** $$f'(c)$$, quando existe, informa a taxa instantânea em $$c$$: é uma inclinação, não a altura $$f(c)$$. Se $$f$$ mede distância em quilômetros e $$x$$ mede tempo em horas, a taxa tem unidade km/h. Em um intervalo fechado, calcule derivadas bilaterais apenas nos pontos interiores.

{: .exemplo }
> Um trajeto ilustrativo tem distância $$S(t)=3t^2+2$$ km, com $$0\leq t\leq4$$ horas. Temos $$S(1)=5$$ km e $$S(3)=29$$ km. A média entre $$1$$ e $$3$$ horas é $$(29-5)/(3-1)=12$$ km/h. Pela regra da potência, $$S'(t)=6t$$ km/h no interior; em $$t=3$$, a taxa instantânea é $$S'(3)=18$$ km/h. Já $$S(3)=29$$ km é distância, não velocidade: números e unidades respondem a perguntas diferentes.

## 3. Como escolher a regra de derivação

Para somas, derive cada parcela: $$(x^n)'=nx^{n-1}$$ para potência inteira positiva, $$(e^x)'=e^x$$ e $$(\ln x)'=1/x$$ somente para $$x>0$$; uma constante tem derivada zero. Se **dois fatores** variam, use $$(uv)'=u'v+uv'$$. Se há uma **divisão**, use $$(u/v)'=(u'v-uv')/v^2$$ onde $$v\ne0$$. Se uma expressão está **dentro** de outra, multiplique também pela derivada da parte interna: por exemplo, $$[e^{4x-3}]'=4e^{4x-3}$$ e $$[\ln(3x+2)]'=3/(3x+2)$$, com $$3x+2>0$$.

Na ativação ReLU, $$R(z)=\max(0,z)$$: a saída vale zero para $$z\leq0$$ e vale $$z$$ para $$z>0$$. Em zero, as alturas se encontram, então há continuidade; as inclinações dos trechos, $$0$$ e $$1$$, não se encontram, então $$R'(0)$$ não existe. Na sigmoid $$\sigma(z)=1/(1+e^{-z})$$, a derivada existe em todo real e pode ser calculada por $$\sigma'(z)=\sigma(z)[1-\sigma(z)]$$. Não confunda saída com inclinação.

{: .pratique }
> Antes de derivar, circule o que varia, anote onde a expressão existe e dê nome à regra: soma, produto, quociente ou cadeia. Depois substitua a entrada pedida.

## 4. Extremos em um intervalo

Para procurar o menor e o maior valor de uma função em um intervalo fechado, procure no **interior** pontos onde a derivada zera ou não existe. Confira se a função desce ou sobe ao redor desses pontos e compare suas saídas com as saídas das **duas bordas**. Derivada negativa indica descida; positiva indica subida. Só zerar a derivada não decide sozinho se o ponto é mínimo ou máximo. Nas bordas, basta calcular o valor da função: não é necessário atribuir derivada bilateral a elas.

## Fixação — resolva no caderno

Reserve cerca de 35 minutos. Mostre as contas e explique em uma frase cada decisão sobre continuidade, inclinação ou extremo. Calculadora comum é opcional. Todos os números abaixo são ilustrativos.

1. Defina $$h(x)=2x+6$$ para $$x<1$$, $$h(1)=5$$ e $$h(x)=x+7$$ para $$x>1$$. Encontre as duas aproximações laterais em $$1$$, o limite bilateral e $$h(1)$$. Há continuidade? Se apenas $$h(1)$$ pudesse mudar, qual valor a tornaria contínua?
2. Para $$q(x)=2/(x-4)$$, com $$x\ne4$$, descreva os sinais e o comportamento das saídas quando $$x$$ se aproxima de $$4$$ pela esquerda e pela direita e quando $$x$$ vai para $$-\infty$$ e $$+\infty$$. Dê as equações das assíntotas vertical e horizontal.
3. Uma distância ilustrativa é $$D(t)=2t^2+1$$ km para $$0\leq t\leq5$$ h. Calcule $$D(1)$$ e $$D(4)$$, a taxa média entre $$1$$ e $$4$$ h e a taxa instantânea $$D'(4)$$. Indique as unidades e diga qual resultado é uma distância.
4. Derive $$A(x)=(x+2)e^x$$, $$B(x)=(x-1)/(x+2)$$ e $$C(x)=\ln(4x+5)$$; escreva o domínio de $$B$$ e de $$C$$ e identifique a regra principal de cada derivação. Para a ReLU, compare continuidade e derivabilidade em zero. Para a sigmoid, calcule $$\sigma(0)$$ e $$\sigma'(0)$$ e identifique qual é a saída e qual é a inclinação.
5. O custo ilustrativo $$E(a)=(a-4)^2+3$$ depende de um único parâmetro $$a\in[1,6]$$. Calcule $$E'(a)$$ apenas no interior, encontre onde ela zera e indique se o custo desce ou sobe de cada lado. Compare $$E(1)$$, $$E(4)$$ e $$E(6)$$ para determinar o mínimo e o máximo no intervalo, com a entrada em que ocorrem.

{: .pratique }
> Ao conferir sua tentativa, pergunte: usei o ponto ou a aproximação? Mantive a unidade da taxa? Respeitei o domínio? Comparei também as bordas? Essas quatro perguntas detectam muitos erros antes de entregar a resposta.
