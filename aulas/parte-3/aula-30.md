---
title: "Aula 30 — Derivadas parciais: uma variável por vez"
parent: "Parte 3: Várias variáveis e otimização"
grand_parent: Aulas
nav_order: 30
---

# Aula 30 — Derivadas parciais: uma variável por vez
{: .no_toc }

[Baixar em PDF](../../materiais/apostila/aula-30.pdf){: .btn .btn-outline .mr-2 }

<details markdown="block">
  <summary>Nesta aula</summary>
  {: .text-delta }
1. TOC
{:toc}
</details>

Na aula anterior, um par $$(x,y)$$ indicava uma posição e $$f(x,y)$$ indicava uma altura. Agora queremos saber como essa altura muda perto de um par: podemos alterar só $$x$$ ou só $$y$$. Cada escolha percorre uma linha diferente sobre a superfície. Você vai calcular as duas taxas, distingui-las da altura e conferir se os passos usados pertencem ao domínio. Faça as contas no papel; calculadora comum é opcional.

## 1. Duas maneiras de sair do mesmo ponto

Considere a regra ilustrativa $$f(x,y)=x^2+2y^2$$, definida para todos os pares reais. No ponto $$(1,1)$$, a **altura** é $$f(1,1)=1^2+2\cdot1^2=3$$. Se sairmos desse ponto mudando somente a primeira entrada, ficamos na linha $$y=1$$ e usamos $$f(x,1)=x^2+2$$. Se mudarmos somente a segunda, ficamos na linha $$x=1$$ e usamos $$f(1,y)=1+2y^2$$. Essas duas funções de uma entrada não têm necessariamente a mesma inclinação.

Ao derivar em relação a $$x$$, **mantenha $$y$$ fixo**: o termo $$2y^2$$ é constante nessa conta. Chamamos a taxa obtida de **derivada parcial em $$x$$** e escrevemos ∂f/∂x. Pelas regras de derivação já estudadas, ∂f/∂x $$=2x$$. Ao derivar em relação a $$y$$, **mantenha $$x$$ fixo**: agora $$x^2$$ é constante e ∂f/∂y $$=4y$$. As duas expressões valem em todos os pares do domínio de $$f$$.

{: .exemplo }
> No par $$(1,1)$$, a altura é $$f(1,1)=3$$. Para a parcial em $$x$$, fixe $$y=1$$: $$f(x,1)=x^2+2$$ tem derivada $$2x$$, que vale **2** em $$x=1$$. Para a parcial em $$y$$, fixe $$x=1$$: $$f(1,y)=1+2y^2$$ tem derivada $$4y$$, que vale **4** em $$y=1$$. Assim, as taxas no par são ∂f/∂x $$=2$$ e ∂f/∂y $$=4$$; nenhuma delas é a altura 3.

Esses números descrevem a mudança da altura para um pequeno passo em **uma entrada por vez**. Por exemplo, com $$y=1$$, perto de $$x=1$$, um aumento pequeno em $$x$$ produz uma taxa próxima de 2 por unidade de $$x$$. Com $$x=1$$, a taxa correspondente a $$y$$ é próxima de 4 por unidade de $$y$$. Não estamos medindo aqui um movimento que altera as duas entradas ao mesmo tempo.

## 2. Conferindo as taxas com passos pequenos

Uma **taxa média** usa a diferença de alturas dividida pelo tamanho de um passo $$h$$ não nulo. Em um par $$(a,b)$$, os dois caminhos possíveis dão, respectivamente, $$[f(a+h,b)−f(a,b)]/h$$ e $$[f(a,b+h)−f(a,b)]/h$$. No primeiro, $$b$$ fica fixo; no segundo, $$a$$ fica fixo. A derivada parcial é o número ao qual a taxa média se aproxima quando $$h$$ tende a zero por ambos os lados, se esse número existir. Nunca substituímos $$h=0$$ no denominador.

Para conferir no par $$(1,1)$$, com $$y=1$$ fixo, calculamos $$f(1+h,1)=(1+h)^2+2=3+2h+h^2$$. Como a altura inicial é 3, a taxa para $$h\neq0$$ é $$[f(1+h,1)−3]/h=2+h$$. Com $$x=1$$ fixo, temos $$f(1,1+h)=1+2(1+h)^2=3+4h+2h^2$$ e a outra taxa é $$[f(1,1+h)−3]/h=4+2h$$.

| Passo $$h$$ | Só $$x$$ varia: $$2+h$$ | Só $$y$$ varia: $$4+2h$$ |
|---|---|---|
| $$0{,}1$$ | $$2{,}1$$ | $$4{,}2$$ |
| $$−0{,}1$$ | $$1{,}9$$ | $$3{,}8$$ |

Passos positivos e negativos cada vez menores aproximam as taxas de **2** na primeira linha de posições e de **4** na segunda. Uma taxa média calculada com um passo específico ainda não é a derivada; é a aproximação que ajuda a enxergar o resultado.

{: .atencao }
> As parciais **bilaterais** desta aula exigem que seja possível dar passos positivos e negativos arbitrariamente pequenos na direção escolhida, sempre dentro do domínio, e que as taxas se aproximem de um mesmo número. Uma fórmula algébrica pode fornecer um número mesmo onde esses passos não são permitidos; esse número não define, por si só, uma parcial bilateral da função restrita.

## 3. Quando as entradas são parâmetros

Troque os nomes das entradas: $$q(w,b)=(w−1)^2+(b−2)^2$$, com domínio em todos os pares reais. Aqui $$w$$ e $$b$$ são **dois parâmetros variáveis**; $$q$$ é um custo ou altura didática, não um erro obtido de pedidos observados. Para calcular ∂q/∂w, mantenha $$b$$ fixo: $$(b−2)^2$$ vira constante, enquanto a derivada de $$(w−1)^2=w^2−2w+1$$ é $$2w−2=2(w−1)$$. Para ∂q/∂b, mantenha $$w$$ fixo: $$(w−1)^2$$ vira constante e a derivada de $$(b−2)^2=b^2−4b+4$$ é $$2b−4=2(b−2)$$.

{: .exemplo }
> No par $$(2,1)$$, a altura é $$q(2,1)=(2−1)^2+(1−2)^2=2$$. Com $$b=1$$ fixo, ∂q/∂w $$=2(w−1)$$ vale **2** em $$w=2$$. Com $$w=2$$ fixo, ∂q/∂b $$=2(b−2)$$ vale **−2** em $$b=1$$. Perto desse par, aumentar um pouco $$w$$, sem mudar $$b$$, aumenta a altura; aumentar um pouco $$b$$, sem mudar $$w$$, diminui a altura. A altura 2 e a taxa −2 são grandezas diferentes.

O domínio faz parte da pergunta. Imagine **outra função** $$g(w,b)$$ com a mesma expressão de $$q$$, mas definida somente no retângulo $$[0,2]\times[0,3]$$. No par $$(0,2)$$, variar $$w$$ para valores negativos sai do retângulo: não há parcial **bilateral** em $$w$$ nesse ponto, ainda que a expressão $$2(w−1)$$ possa ser avaliada em $$w=0$$. Já pequenos passos positivos e negativos em $$b$$ são permitidos ali; em $$(1,2)$$, as duas direções permitem passos de ambos os sinais.

Uma letra fixa nem sempre desaparece do resultado. Para $$r(x,y)=xy$$ em todos os pares reais, ao variar $$x$$ o número $$y$$ é um coeficiente fixo, então ∂r/∂x $$=y$$. Ao variar $$y$$, o coeficiente fixo é $$x$$, então ∂r/∂y $$=x$$. A letra que aparece na resposta determina a inclinação **naquele par**; ela não foi derivada nessa conta.

## Fixação — resolva no caderno

Reserve cerca de 25 minutos. Indique qual entrada fica fixa, mostre as contas e separe a altura das taxas. Considere derivadas bilaterais apenas nas direções que permitem passos pequenos dos dois sinais dentro do domínio.

1. Para $$f(x,y)=x^2+2y^2$$ em todos os pares reais, calcule ∂f/∂x e ∂f/∂y. Qual parcela vira constante em cada conta? Calcule separadamente as duas taxas em $$(1,1)$$ e a altura $$f(1,1)$$.
2. Para $$f$$, em $$(1,1)$$, calcule a taxa ao variar só $$x$$: $$[f(1+h,1)−f(1,1)]/h$$. Calcule também a taxa ao variar só $$y$$: $$[f(1,1+h)−f(1,1)]/h$$, com $$h\neq0$$. Avalie ambas para $$h=0{,}1$$ e $$h=−0{,}1$$. De que números elas se aproximam quando $$h$$ tende a zero?
3. Calcule $$f(0,1)$$, ∂f/∂x e ∂f/∂y no par $$(0,1)$$. Qual entrada você manteve fixa em cada parcial? Uma taxa zero obriga a altura a ser zero?
4. Para $$q(w,b)=(w−1)^2+(b−2)^2$$ em todos os pares reais, expanda os quadrados. Calcule ∂q/∂w e ∂q/∂b. Encontre $$q(2,1)$$ e as duas taxas nesse par; interprete seus sinais para pequenos aumentos de uma entrada por vez.
5. Seja $$g(w,b)=(w−1)^2+(b−2)^2$$ **somente** no retângulo $$[0,2]\times[0,3]$$. Em $$(1,2)$$, as duas parciais bilaterais podem ser calculadas? Calcule-as. Em $$(0,2)$$, qual direção deixa de admitir passos bilaterais? Explique usando o domínio.
